SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 220
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

PROMPT === Povratak zahteva na stanje pre oba alternativna primera ===

-- Uklanjamo samo trigere za kopirano ime/prezime i za precicu JMBG.
BEGIN
    FOR triger IN (
        SELECT trigger_name FROM user_triggers
         WHERE trigger_name IN (
             'TBI_ZAHTEV_IME_PREZIME','TBU_ZAHTEV_RACUN_IME','TBU_ZAHTEV_IME_PREZIME',
             'TAU_RACUN_ZAHTEV_IME','TAU_KLIJENT_ZAHTEV_IME',
             'TBI_ZAHTEV_JMBG','TBU_ZAHTEV_JMBG','TBU_ZAHTEV_RACUN_JMBG','TAU_RACUN_ZAHTEV_JMBG'
         )
    ) LOOP
        EXECUTE IMMEDIATE 'DROP TRIGGER ' || triger.trigger_name;
    END LOOP;

    FOR paket IN (
        SELECT object_name FROM user_objects
         WHERE object_name IN ('PKG_ZAHTEV_IME_PREZIME','PKG_ZAHTEV_JMBG')
           AND object_type='PACKAGE'
    ) LOOP
        EXECUTE IMMEDIATE 'DROP PACKAGE ' || paket.object_name;
    END LOOP;

    FOR veza IN (
        SELECT constraint_name FROM user_constraints
         WHERE table_name='ZAHTEVZAKREDIT' AND constraint_name='FK_ZAHTEV_KLIJENT_PRECICA'
    ) LOOP
        EXECUTE IMMEDIATE 'ALTER TABLE ZahtevZaKredit DROP CONSTRAINT ' || veza.constraint_name;
    END LOOP;

    FOR kolona IN (
        SELECT column_name FROM user_tab_columns
         WHERE table_name='ZAHTEVZAKREDIT'
           AND column_name IN ('IMEKLIJENTA','PREZIMEKLIJENTA','JMBG')
    ) LOOP
        EXECUTE IMMEDIATE 'ALTER TABLE ZahtevZaKredit DROP COLUMN ' || kolona.column_name;
    END LOOP;
END;
/

PROMPT === Zahtevi i ostali primeri su sacuvani. Nastavi skriptom 22. ===

SELECT COUNT(*) AS broj_sacuvanih_zahteva FROM ZahtevZaKredit;

PROMPT === Pre precice: JMBG klijenta dobijamo preko racuna ===

SELECT z.brojZahteva,z.brojRacuna,r.JMBG
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
ORDER BY z.brojZahteva FETCH FIRST 20 ROWS ONLY;
