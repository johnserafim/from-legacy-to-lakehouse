-- Lakehouse (Lakeflow Declarative Pipelines, SQL)

-- Valid rows; violations are dropped and counted in the event log
CREATE OR REFRESH STREAMING TABLE eventos (
  CONSTRAINT cpf_valido EXPECT (cpf IS NOT NULL AND length(cpf) = 11) ON VIOLATION DROP ROW,
  CONSTRAINT valor_positivo EXPECT (valor > 0) ON VIOLATION DROP ROW
)
AS SELECT * FROM STREAM bronze.eventos;

-- Quarantine: rows that break any rule, kept for analysis
CREATE OR REFRESH STREAMING TABLE eventos_quarentena
AS SELECT * FROM STREAM bronze.eventos
WHERE NOT coalesce(cpf IS NOT NULL AND length(cpf) = 11 AND valor > 0, false);
