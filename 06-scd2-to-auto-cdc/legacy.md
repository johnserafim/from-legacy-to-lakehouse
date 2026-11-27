# Legacy SCD type 2

```
lookup dim_func (mat)

if salary changed:
  UPDATE current version
     SET dt_fim = today, atual = 'N'
  INSERT new version
     dt_ini = today, atual = 'S'

-- DataStage: SCD stage · PowerCenter: SCD wizard
-- out-of-order events: two "current" versions
```
