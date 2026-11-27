-- Lakehouse (Databricks SQL, Delta Lake)
CREATE TABLE folha (
  mat     INT,
  empresa INT,
  dt_ref  DATE,
  valor   DECIMAL(12,2))
CLUSTER BY (dt_ref, mat);

-- Query pattern changed? Change the keys and recluster
ALTER TABLE folha CLUSTER BY (empresa, mat);
OPTIMIZE folha;

-- Or let Databricks choose the keys:
-- ALTER TABLE folha CLUSTER BY AUTO;
