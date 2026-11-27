-- Lakehouse (Databricks SQL, Delta Lake): one atomic operation

-- 1) Source must have one row per key
CREATE OR REPLACE TEMP VIEW stg_dedup AS
SELECT * FROM stg
QUALIFY ROW_NUMBER() OVER (PARTITION BY mat ORDER BY dt_atualizacao DESC) = 1;

-- 2) Upsert
MERGE INTO folha f
USING stg_dedup s
  ON f.mat = s.mat
WHEN MATCHED AND f.salario <> s.salario THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *;

-- 3) Reconcile: rows updated / inserted by the last MERGE
SELECT version, operationMetrics.numTargetRowsUpdated,
       operationMetrics.numTargetRowsInserted
  FROM (DESCRIBE HISTORY folha)
 WHERE operation = 'MERGE'
 ORDER BY version DESC
 LIMIT 1;
