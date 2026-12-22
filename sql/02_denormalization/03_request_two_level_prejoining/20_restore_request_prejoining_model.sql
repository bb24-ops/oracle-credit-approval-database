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

-- Uklanjamo samo pet trigera i paket ovog primera; ostali primeri ostaju.
BEGIN
    FOR triger IN (
        SELECT trigger_name FROM user_triggers
         WHERE trigger_name IN (
             'TBI_ZAHTEV_IME_PREZIME','TBU_ZAHTEV_RACUN_IME','TBU_ZAHTEV_IME_PREZIME',
             'TAU_RACUN_ZAHTEV_IME','TAU_KLIJENT_ZAHTEV_IME'
         )
    ) LOOP
        EXECUTE IMMEDIATE 'DROP TRIGGER ' || triger.trigger_name;
    END LOOP;
    FOR paket IN (
        SELECT object_name FROM user_objects
         WHERE object_name='PKG_ZAHTEV_IME_PREZIME' AND object_type='PACKAGE'
    ) LOOP
        EXECUTE IMMEDIATE 'DROP PACKAGE ' || paket.object_name;
    END LOOP;
    FOR kolona IN (
        SELECT column_name FROM user_tab_columns
         WHERE table_name='ZAHTEVZAKREDIT'
           AND column_name IN ('IMEKLIJENTA','PREZIMEKLIJENTA')
    ) LOOP
        EXECUTE IMMEDIATE 'ALTER TABLE ZahtevZaKredit DROP COLUMN ' || kolona.column_name;
    END LOOP;
END;
/

PROMPT === Zahtevi i ostale tabele su sacuvani ===

SELECT COUNT(*) AS broj_sacuvanih_zahteva FROM ZahtevZaKredit;

COLUMN ime FORMAT A20
COLUMN prezime FORMAT A25
SELECT z.brojZahteva,k.ime,k.prezime
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
JOIN Klijent k ON k.JMBG=r.JMBG
ORDER BY z.brojZahteva FETCH FIRST 20 ROWS ONLY;
