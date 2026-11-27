# Legacy lookup (DataStage / PowerCenter)

```
Lookup with cache
  reference: SINDICATOS
  key:       matricula

-- 3 rows per key (branches and validity periods), no ORDER BY
-- DataStage: returns the first row read
-- PowerCenter: "Use Any Value"
-- the chosen row can change between loads
```
