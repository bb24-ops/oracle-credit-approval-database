SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 180
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV', 'CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi konekciju BP3 Novi projekat / FREEPDB1.');
    END IF;

    SELECT COUNT(*) INTO l_broj 
    FROM user_tables 
    WHERE table_name = 'ZAPOSLENJE';
    IF l_broj = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Prvo napravi pocetne tabele.');
    END IF;

    -- Uklanjamo samo tri trigera prvog primera, ako postoje.
    FOR triger IN (
        SELECT trigger_name FROM user_triggers
         WHERE trigger_name IN (
             'TBI_ZAPOSLENJE_NAZIV', 'TBU_ZAPOSLENJE_NAZIV', 'TAU_POSLODAVAC_NAZIV'
         )
    ) LOOP
        EXECUTE IMMEDIATE 'DROP TRIGGER ' || triger.trigger_name;
    END LOOP;

    SELECT COUNT(*) INTO l_broj 
    FROM user_objects
    WHERE object_name = 'PKG_ZAPOSLENJE' AND object_type = 'PACKAGE';
    IF l_broj = 1 THEN
        EXECUTE IMMEDIATE 'DROP PACKAGE pkg_zaposlenje';
    END IF;

    -- Brise se redundantna kolona; redovi zaposlenja i izvorni nazivi ostaju.
    SELECT COUNT(*) INTO l_broj 
    FROM user_tab_columns
    WHERE table_name = 'ZAPOSLENJE' AND column_name = 'NAZIVPOSLODAVCA';
    IF l_broj = 1 THEN
        EXECUTE IMMEDIATE 'ALTER TABLE Zaposlenje DROP COLUMN nazivPoslodavca';
    END IF;

    DBMS_OUTPUT.PUT_LINE('Vracen je pocetni model.');
END;
/

PROMPT === Pocetni model: naziv ponovo citamo preko JOIN-a ===

COLUMN naziv FORMAT A30

SELECT z.JMBG, z.mbPoslodavca, z.pozicija, p.naziv
FROM Zaposlenje z
JOIN Poslodavac p ON p.mbPoslodavca = z.mbPoslodavca
ORDER BY z.JMBG, z.mbPoslodavca
