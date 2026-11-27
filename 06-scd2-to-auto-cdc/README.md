# 06 · Hand-made SCD type 2 → `AUTO CDC`

**Series post #6** · Legacy: SCD stage (DataStage) / SCD wizard (PowerCenter) · Lakehouse: Lakeflow `AUTO CDC ... STORED AS SCD TYPE 2`

## The legacy pattern
Look up the current version; if a tracked column changed, close it (`dt_fim`, `atual = 'N'`) and insert a new version. Events arriving **out of order** can leave **two "current" versions** of the same key.

## The Lakehouse pattern
Declare keys, the ordering column and which columns keep history. `AUTO CDC` applies the changes in the order of `SEQUENCE BY`, even when events arrive late, and maintains `__START_AT` / `__END_AT`.

## Watch out
- `SEQUENCE BY` must be a reliable event order (event timestamp or sequence number), not the load time.
- `TRACK HISTORY ON` limits which columns create new versions; other columns are updated in place.

Files: [`legacy.md`](legacy.md) · [`lakehouse.sql`](lakehouse.sql)
