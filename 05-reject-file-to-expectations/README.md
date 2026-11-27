# 05 · Reject file → expectations (quality as a metric)

**Series post #5** · Legacy: reject link (DataStage) / `.bad` file (PowerCenter) · Lakehouse: Lakeflow Declarative Pipelines expectations

## The legacy pattern
Invalid rows go to a reject file in a folder that nobody opens. The job finishes green and the bad records disappear silently.

## The Lakehouse pattern
Declare the rule as an **expectation**. Dropped rows are counted in the pipeline event log, so data quality becomes a number you can monitor and alert on. A quarantine table keeps the invalid rows for analysis.

## Watch out
- `ON VIOLATION DROP ROW` removes the row from the target: pair it with a quarantine table if someone needs to fix the source.
- `ON VIOLATION FAIL UPDATE` stops the pipeline; use it only for rules that must never break.

Files: [`legacy.md`](legacy.md) · [`lakehouse.sql`](lakehouse.sql)
