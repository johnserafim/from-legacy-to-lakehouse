-- Legacy (Oracle PL/SQL): keep the latest record per employee, row by row
DECLARE
  CURSOR c IS
    SELECT mat, salario, dt_atualizacao, id_registro
      FROM stg_funcionarios
     ORDER BY mat, dt_atualizacao DESC, id_registro DESC;
  v_ultima_mat stg_funcionarios.mat%TYPE := NULL;
BEGIN
  FOR r IN c LOOP
    IF v_ultima_mat IS NULL OR r.mat <> v_ultima_mat THEN
      INSERT INTO funcionarios_dedup (mat, salario, dt_atualizacao)
      VALUES (r.mat, r.salario, r.dt_atualizacao);
      v_ultima_mat := r.mat;
    END IF;
  END LOOP;
  COMMIT;
END;
/
