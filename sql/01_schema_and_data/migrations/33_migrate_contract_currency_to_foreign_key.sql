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
        RAISE_APPLICATION_ERROR(-20720,'Prvo pripremi sifarnik Valuta sa idValute (nova 24 ili migracija 28).');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM user_tab_columns WHERE table_name='UGOVOROKREDITU' AND column_name='VALUTA';
    IF l_broj<>1 THEN
        RAISE_APPLICATION_ERROR(-20720,'Ne postoji stara kolona valuta. Proveri da li je izmena vec primenjena.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM user_tab_columns WHERE table_name='UGOVOROKREDITU' AND column_name='IDVALUTE';
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20720,'Ugovor vec ima idValute. Skripta 33 se pokrece jednom.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM UgovorOKreditu u
     WHERE NOT EXISTS (SELECT 1 FROM Valuta v WHERE v.oznakaValute=u.valuta);
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20720,'Neke valute ugovora nedostaju u sifarniku. Prvo ih dodaj.');
    END IF;
END;
/

ALTER TABLE UgovorOKreditu ADD (idValute NUMBER(10));

-- Svaki ugovor dobija ID prema svojoj postojecoj oznaci valute.
UPDATE UgovorOKreditu u SET idValute=(
    SELECT v.idValute FROM Valuta v WHERE v.oznakaValute=u.valuta
);
COMMIT;

ALTER TABLE UgovorOKreditu MODIFY (idValute NOT NULL);
ALTER TABLE UgovorOKreditu ADD CONSTRAINT fk_ugovor_valuta
    FOREIGN KEY (idValute) REFERENCES Valuta (idValute);
ALTER TABLE UgovorOKreditu DROP COLUMN valuta;

-- Radi i ako su trigeri iz skripte 30 vec kreirani.
BEGIN
    FOR triger IN (SELECT trigger_name FROM user_triggers) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || triger.trigger_name || ' COMPILE';
    END LOOP;
END;
/

SELECT name,line,text FROM user_errors
WHERE type='TRIGGER' AND attribute='ERROR' ORDER BY name,sequence;

SELECT COUNT(*) AS broj_sacuvanih_ugovora FROM UgovorOKreditu;

COLUMN nazivValute FORMAT A25
SELECT u.brojUgovora,u.idValute,v.oznakaValute,v.nazivValute
FROM UgovorOKreditu u JOIN Valuta v ON v.idValute=u.idValute
ORDER BY u.brojUgovora 
FETCH FIRST 20 ROWS ONLY;
