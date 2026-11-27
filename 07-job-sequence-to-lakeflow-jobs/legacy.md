# Legacy job sequence

```
seq_carga_folha

 [extrai_func]
       | OK
 [extrai_sind]
       | OK
 [transforma]
       | OK        | Failure
 [carga_dw]    [email]

-- everything in a line
-- failed in the middle: restart from where?
```
