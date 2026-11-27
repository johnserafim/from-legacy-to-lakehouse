# Legacy reject handling

```
rule:    IsValid(cpf)
output   -> EVENTOS
rejects  -> eventos.rej   (DataStage reject link)
         -> eventos.bad   (PowerCenter session reject file)

-- a file in a folder nobody opens
```
