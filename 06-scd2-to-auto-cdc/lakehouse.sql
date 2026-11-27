-- Lakehouse (Lakeflow Declarative Pipelines, SQL)
CREATE OR REFRESH STREAMING TABLE dim_func;

CREATE FLOW scd2 AS AUTO CDC INTO dim_func
FROM stream(bronze.func)
KEYS (matricula)
APPLY AS DELETE WHEN op = 'DELETE'
SEQUENCE BY dt_evento
COLUMNS * EXCEPT (op)
STORED AS SCD TYPE 2
TRACK HISTORY ON salario, cargo;
