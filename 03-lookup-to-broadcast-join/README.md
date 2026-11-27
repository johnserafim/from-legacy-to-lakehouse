# 03 · Unstable lookup → unique key + broadcast join

**Series post #3** · Legacy: Lookup stage (DataStage) / Lookup transformation (PowerCenter) · Lakehouse: PySpark

## The legacy pattern
A cached lookup against a reference table that has **more than one row per key** (several branches, several validity periods). DataStage returns the first row it finds; PowerCenter with "Use Any Value" returns any of them. The result can **change from one load to the next**.

## The Lakehouse pattern
Make the reference **unique by key** with an explicit rule (current record, latest validity date, tie-breaker), then join. Small reference tables can be broadcast to every executor.

## Watch out
- A plain join with a non-unique reference **multiplies rows** instead of picking one. Check uniqueness before joining.
- Broadcast only small tables; Spark already broadcasts automatically below `spark.sql.autoBroadcastJoinThreshold`.

Files: [`legacy.md`](legacy.md) · [`lakehouse.py`](lakehouse.py)
