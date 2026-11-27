-- Legacy (Oracle PL/SQL): the state lives in a control table
SELECT ultima_carga INTO v_dt FROM ctl_carga WHERE processo = 'eventos';

INSERT INTO eventos
SELECT * FROM origem WHERE dt_alt > v_dt;

-- If the job fails here, the next run loads the same rows again.

UPDATE ctl_carga SET ultima_carga = SYSDATE WHERE processo = 'eventos';
COMMIT;
