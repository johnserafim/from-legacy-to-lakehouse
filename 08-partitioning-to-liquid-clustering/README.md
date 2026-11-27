# 08 · Oracle range partitioning → Liquid Clustering

**Series post #8** · Legacy: `PARTITION BY RANGE ... INTERVAL` · Lakehouse: Delta Lake `CLUSTER BY`

## The legacy pattern
Large tables are born partitioned by month, and the partition key becomes a contract: queries filtering by other columns read everything, and changing the key means rebuilding the table.

## The Lakehouse pattern
Liquid Clustering organizes the data by one or more columns and the clustering keys **can change** without rewriting the table definition. `CLUSTER BY AUTO` lets Databricks choose keys from the query patterns.

## Watch out
- New keys apply to data written or optimized after the change: run `OPTIMIZE` to recluster.
- Liquid Clustering replaces partitioning and Z-ORDER on the same table; they are not combined.

Files: [`legacy.sql`](legacy.sql) · [`lakehouse.sql`](lakehouse.sql)
