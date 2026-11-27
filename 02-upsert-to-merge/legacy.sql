-- Legacy (Oracle): two passes, two transactions in practice
UPDATE folha f
   SET salario = (SELECT s.salario FROM stg s WHERE s.mat = f.mat)
 WHERE EXISTS (SELECT 1 FROM stg s WHERE s.mat = f.mat);

-- If the job stops here, the table is half loaded.

INSERT INTO folha
SELECT * FROM stg s
 WHERE NOT EXISTS (SELECT 1 FROM folha f WHERE f.mat = s.mat);
