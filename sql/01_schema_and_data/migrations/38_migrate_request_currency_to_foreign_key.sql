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

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM user_tab_columns WHERE table_name='VALUTA' AND column_name='IDVALUTE';
    IF l_broj<>1 THEN
        RAISE_APPLICATION_ERROR(-20910,'Prvo pripremi sifarnik Valuta sa idValute (nova 24 ili migracija 28).');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM user_tab_columns WHERE table_name='ZAHTEVZAKREDIT' AND column_name='VALUTA';
    IF l_broj<>1 THEN
        RAISE_APPLICATION_ERROR(-20910,'Ne postoji stara kolona valuta. Proveri da li je izmena vec primenjena.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM user_tab_columns WHERE table_name='ZAHTEVZAKREDIT' AND column_name='IDVALUTE';
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20910,'Zahtev vec ima idValute. Skripta 38 se pokrece jednom.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM ZahtevZaKredit z
     WHERE z.valuta IS NULL OR NOT EXISTS (SELECT 1 FROM Valuta v WHERE v.oznakaValute=z.valuta);
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20910,'Neka valuta zahteva je prazna ili nedostaje u sifarniku. Prvo ispravi te podatke.');
    END IF;
END;
/

ALTER TABLE ZahtevZaKredit ADD (idValute NUMBER(10));

-- Prenosimo oznaku u odgovarajuci ID; ostali podaci zahteva se ne menjaju.
UPDATE ZahtevZaKredit z SET idValute=(
    SELECT v.idValute FROM Valuta v WHERE v.oznakaValute=z.valuta
);
COMMIT;

ALTER TABLE ZahtevZaKredit MODIFY (idValute NOT NULL);
ALTER TABLE ZahtevZaKredit ADD CONSTRAINT fk_zahtev_valuta
    FOREIGN KEY (idValute) REFERENCES Valuta (idValute);
ALTER TABLE ZahtevZaKredit DROP COLUMN valuta;

-- Posle promene strukture ponovo kompajliramo postojece projektne trigere.
BEGIN
    FOR triger IN (SELECT trigger_name FROM user_triggers) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || triger.trigger_name || ' COMPILE';
    END LOOP;
END;
/

SELECT name,line,text FROM user_errors
WHERE type='TRIGGER' AND attribute='ERROR' 
ORDER BY name,sequence;

SELECT COUNT(*) AS broj_sacuvanih_zahteva FROM ZahtevZaKredit;

COLUMN nazivValute FORMAT A25
SELECT z.brojZahteva,z.idValute,v.oznakaValute,v.nazivValute
FROM ZahtevZaKredit z JOIN Valuta v ON v.idValute=z.idValute
ORDER BY z.brojZahteva 
FETCH FIRST 20 ROWS ONLY;
