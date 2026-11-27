# 04 · Control table for incremental loads → Auto Loader

**Series post #4** · Legacy: control table / `$$LAST_LOAD` variable · Lakehouse: Auto Loader + checkpoint

## The legacy pattern
Read the last load date from a control table, load what changed after it, and only **at the end** update the date. If the job fails after the insert and before the update, the next run loads the **same records again**. A record that arrives late with an old date is **never read**.

## The Lakehouse pattern
For files landing in cloud storage, Auto Loader discovers new files and the **checkpoint** records each file already processed. A failed run resumes where it stopped; a late file is still a new file, so it is read.

## Watch out
- Deleting the checkpoint makes Auto Loader **process everything again**.
- Auto Loader is for **files**. Database sources need another approach (CDC, Lakeflow Connect).

Files: [`legacy.sql`](legacy.sql) · [`lakehouse.py`](lakehouse.py)
