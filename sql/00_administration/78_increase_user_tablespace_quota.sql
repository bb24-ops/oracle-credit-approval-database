SET DEFINE OFF
SET LINESIZE 180
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'SYSTEM' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Pokreni ovu skriptu kao SYSTEM u FREEPDB1.');
    END IF;
END;
/

PROMPT === Veci testni skup zahteva vecu kvotu korisnika BP3_NOVI ===

ALTER USER BP3_NOVI QUOTA 500M ON USERS;

SELECT username,tablespace_name,
       ROUND(bytes/1024/1024,2) AS zauzeto_mb,
       ROUND(max_bytes/1024/1024,2) AS dozvoljeno_mb
  FROM dba_ts_quotas
 WHERE username='BP3_NOVI' AND tablespace_name='USERS';
