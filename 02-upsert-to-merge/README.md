# 02 · Two-pass upsert → `MERGE INTO`

**Series post #2** · Legacy: UPDATE + INSERT (PL/SQL, DataStage, PowerCenter) · Lakehouse: Delta Lake `MERGE`

## The legacy pattern
First an `UPDATE` for keys that already exist, then an `INSERT` for the new ones. If the job fails between the two steps, the table is **half loaded**: salaries updated, new employees missing.

## The Lakehouse pattern
`MERGE INTO` on a Delta table does both in **one transaction**: either everything is applied or nothing is.

## Watch out
- `MERGE` **fails** if two source rows match the same target row. Deduplicate the source first (see [01](../01-cursor-dedup-to-row-number)).
- After each run, `DESCRIBE HISTORY` shows `numTargetRowsUpdated` / `numTargetRowsInserted` in `operationMetrics`: compare them with the source count to reconcile the load.

Files: [`legacy.sql`](legacy.sql) · [`lakehouse.sql`](lakehouse.sql)
