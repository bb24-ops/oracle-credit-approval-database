SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM user_tables WHERE table_name='ODLUKA';
    IF l_broj=0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Prvo kreiraj tabele odluke skriptom 08.');
    END IF;

    -- Uklanja se samo denormalizacija naziva statusa; prvi primer ostaje sacuvan.
    FOR triger IN (
        SELECT trigger_name FROM user_triggers
         WHERE trigger_name IN ('TBI_ODLUKA_STATUS','TBU_ODLUKA_IDSTATUSA',
                                'TBU_ODLUKA_NAZIVSTATUSA','TAU_STATUS_NAZIV')
    ) LOOP
        EXECUTE IMMEDIATE 'DROP TRIGGER ' || triger.trigger_name;
    END LOOP;

    SELECT COUNT(*) INTO l_broj FROM user_objects
     WHERE object_name='PKG_ODLUKA_STATUS' AND object_type='PACKAGE';
    IF l_broj=1 THEN
        EXECUTE IMMEDIATE 'DROP PACKAGE pkg_odluka_status';
    END IF;

    SELECT COUNT(*) INTO l_broj FROM user_tab_columns
     WHERE table_name='ODLUKA' AND column_name='NAZIVSTATUSA';
    IF l_broj=1 THEN
        EXECUTE IMMEDIATE 'ALTER TABLE Odluka DROP COLUMN nazivStatusa';
    END IF;
    DBMS_OUTPUT.PUT_LINE('Vracen je pocetni model odluke. Sada pokreni 09, pa 10.');
END;
/

COLUMN nazivStatusa FORMAT A40
SELECT o.brojOdluke,o.idStatusa,s.nazivStatusa
FROM Odluka o JOIN KonacniStatus s ON s.idStatusa=o.idStatusa
ORDER BY o.brojOdluke
FETCH FIRST 20 ROWS ONLY;
