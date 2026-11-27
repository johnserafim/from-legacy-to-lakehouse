# 07 · Job sequence → Lakeflow Jobs

**Series post #7** · Legacy: DataStage sequence / PowerCenter workflow · Lakehouse: Lakeflow Jobs (task graph)

## The legacy pattern
A sequence that exists only to call other jobs, usually in a straight line. Independent extractions wait for each other, and when something fails in the middle, someone has to decide by hand where to restart.

## The Lakehouse pattern
A job is a **graph of tasks** with explicit dependencies. Independent tasks run in parallel, an alert task runs only on failure, and **repair run** re-executes only the tasks that failed (and their dependents).

## Watch out
- Repair reruns tasks, so each task must be **idempotent** (safe to run twice): see [02](../02-upsert-to-merge) and [04](../04-control-table-to-auto-loader).
- Retries (`max_retries`) cover transient failures; they don't fix bad data.

Files: [`legacy.md`](legacy.md) · [`lakehouse.yml`](lakehouse.yml)
