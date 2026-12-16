SET SERVEROUTPUT ON
SET DEFINE OFF
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

SELECT USER AS korisnik,
       SYS_CONTEXT('USERENV', 'CON_NAME') AS servis
  FROM dual;

DECLARE
BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV', 'CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi novu konekciju BP3_NOVI / FREEPDB1.');
    END IF;
    DBMS_OUTPUT.PUT_LINE('Nova konekcija je ispravna. Spremni smo za ispravljeni model.');
END;
/

SELECT COUNT(*) AS broj_tabela 
FROM user_tables;

SELECT privilege 
FROM user_sys_privs 
ORDER BY privilege;

