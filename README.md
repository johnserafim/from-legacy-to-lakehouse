# From Legacy to Lakehouse

Classic patterns from legacy ETL (**IBM DataStage, Informatica PowerCenter, Oracle PL/SQL**) and how they look on **Databricks** (PySpark, Delta Lake, Lakeflow).

Each folder has the legacy version, the Lakehouse version and the caveats that matter in production. The examples come from my weekly LinkedIn series **#DoLegadoAoLakehouse** (in Portuguese): a technical post on Thursdays and a narrated video on Wednesdays.

| # | Legacy pattern | Lakehouse pattern | Folder |
|---|---|---|---|
| 01 | Cursor deduplication | `ROW_NUMBER()` window | [01-cursor-dedup-to-row-number](01-cursor-dedup-to-row-number) |
| 02 | Two-pass upsert (UPDATE + INSERT) | `MERGE INTO` (Delta Lake) | [02-upsert-to-merge](02-upsert-to-merge) |
| 03 | Unstable lookup | Unique key + broadcast join | [03-lookup-to-broadcast-join](03-lookup-to-broadcast-join) |
| 04 | Control table for incremental loads | Auto Loader + checkpoint | [04-control-table-to-auto-loader](04-control-table-to-auto-loader) |
| 05 | Reject file (.rej / .bad) | Expectations + quarantine | [05-reject-file-to-expectations](05-reject-file-to-expectations) |
| 06 | Hand-made SCD type 2 | `AUTO CDC` SCD type 2 | [06-scd2-to-auto-cdc](06-scd2-to-auto-cdc) |
| 07 | Job sequence | Lakeflow Jobs task graph | [07-job-sequence-to-lakeflow-jobs](07-job-sequence-to-lakeflow-jobs) |
| 08 | Oracle range partitioning | Liquid Clustering | [08-partitioning-to-liquid-clustering](08-partitioning-to-liquid-clustering) |
| 09 | Parameter file | Job parameters | [09-parameter-file-to-job-parameters](09-parameter-file-to-job-parameters) |

## How to use
- The examples are short and focused on the pattern, with simplified table names (`folha` = payroll, `mat`/`matricula` = employee id, `cpf` = Brazilian taxpayer id).
- PySpark and SQL files run on Databricks; pipeline examples (05, 06) go inside a Lakeflow Declarative Pipeline; job examples (07, 09) are Databricks Asset Bundle definitions.
- Not production code: adapt names, paths and rules to your environment.

## About
Data engineer with 13+ years in ETL (DataStage, PowerCenter, PL/SQL), now working with Databricks. Follow the series on [LinkedIn](https://www.linkedin.com/in/johnserafim).
