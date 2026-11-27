# 09 · Parameter file → job parameters

**Series post #9** · Legacy: PowerCenter parameter file / DataStage Parameter Set + value file · Lakehouse: Lakeflow Jobs parameters

## The legacy pattern
Load date, company and connection live in a text file on the ETL server. To reprocess a day, someone edits the file and hopes the job reads the right version.

## The Lakehouse pattern
Parameters are part of the **job definition**, with defaults, dynamic values such as the run date, and an override per run ("Run now with different parameters"). Every run records which values it used.

## Watch out
- Keep secrets (passwords, tokens) out of parameters: use secret scopes.
- Prefer dynamic values (`{{job.start_time.iso_date}}`) over editing defaults by hand.

Files: [`legacy.md`](legacy.md) · [`lakehouse.yml`](lakehouse.yml) · [`notebook.py`](notebook.py)
