# 01 · Cursor deduplication → `ROW_NUMBER()`

**Series post #1** · Legacy: PL/SQL cursor · Lakehouse: PySpark window function

## The legacy pattern
A PL/SQL cursor walks the staging table ordered by key and date, keeps the first row of each key and skips the rest. It works, but it is row-by-row, slow on large volumes, and the "which row wins" rule is hidden inside procedural code.

## The Lakehouse pattern
A window function ranks the rows of each key and keeps rank 1. The rule ("latest update wins, ties broken by id") is explicit and runs in parallel.

## Watch out
- Always add a **tie-breaker** column to `orderBy`. Without it, two rows with the same timestamp can swap places between runs.
- `dropDuplicates()` keeps an *arbitrary* row per key. Use it only when any row is acceptable.

Files: [`legacy.sql`](legacy.sql) · [`lakehouse.py`](lakehouse.py)
