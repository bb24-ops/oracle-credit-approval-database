SET SERVEROUTPUT ON
SET DEFINE OFF
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DECLARE
    l_lozinka VARCHAR2(128) := q'~OVDE_UNESI_SVOJU_LOZINKU~';
    l_broj PLS_INTEGER;
BEGIN
    IF USER NOT IN ('SYSTEM', 'SYS') THEN
        RAISE_APPLICATION_ERROR(-20001, 'Ovu skriptu pokreni kao SYSTEM na FREEPDB1.');
    END IF;
    IF SYS_CONTEXT('USERENV', 'CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20002, 'Pogresan servis. SYSTEM konekcija mora koristiti FREEPDB1.');
    END IF;
    IF l_lozinka IS NULL OR l_lozinka = 'OVDE_UNESI_' || 'SVOJU_LOZINKU' THEN
        RAISE_APPLICATION_ERROR(-20003, 'Prvo zameni oznaceni tekst svojom lozinkom u promenljivoj l_lozinka.');
    END IF;
END;
/

SELECT username, account_status, default_tablespace
FROM dba_users 
WHERE username = 'BP3_NOVI';

SELECT privilege FROM dba_sys_privs
WHERE grantee = 'BP3_NOVI' 
ORDER BY privilege;

SELECT COUNT(*) AS broj_tabela_nove_seme 
FROM dba_tables
WHERE owner = 'BP3_NOVI';

