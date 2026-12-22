SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM user_tables WHERE table_name='VRSTAKREDITA';
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20002,'VrstaKredita vec postoji. Ovu izmenu pokrecemo jednom.');
    END IF;
    EXECUTE IMMEDIATE
        'SELECT COUNT(*) FROM ZahtevZaKredit WHERE vrstaKredita IS NULL
         OR UPPER(TRIM(vrstaKredita)) NOT IN (''GOTOVINSKI'',''GOTOVINSKI KREDIT'')'
        INTO l_broj;
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20003,'Postoje druge ili prazne vrste kredita. Prvo dopuni mapiranje.');
    END IF;
END;
/

CREATE TABLE VrstaKredita (
    idVrsteKredita NUMBER(10),
    nazivVrsteKredita VARCHAR2(80 CHAR) NOT NULL,
    CONSTRAINT pk_vrsta_kredita PRIMARY KEY (idVrsteKredita),
    CONSTRAINT uq_vrsta_kredita_naziv UNIQUE (nazivVrsteKredita)
);

INSERT INTO VrstaKredita (idVrsteKredita,nazivVrsteKredita)
VALUES (1,'Gotovinski kredit');

ALTER TABLE ZahtevZaKredit ADD (idVrsteKredita NUMBER(10));

-- Svi dosadasnji zahtevi su za gotovinski kredit, koji dobija sifru 1.
UPDATE ZahtevZaKredit SET idVrsteKredita=1;
COMMIT;

ALTER TABLE ZahtevZaKredit MODIFY (idVrsteKredita NOT NULL);
ALTER TABLE ZahtevZaKredit ADD CONSTRAINT fk_zahtev_vrsta_kredita
    FOREIGN KEY (idVrsteKredita) REFERENCES VrstaKredita (idVrsteKredita);

ALTER TABLE ZahtevZaKredit DROP COLUMN vrstaKredita;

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
SELECT idVrsteKredita,nazivVrsteKredita FROM VrstaKredita;

COLUMN nazivVrsteKredita FORMAT A25
SELECT z.brojZahteva,z.idVrsteKredita,v.nazivVrsteKredita,z.trazeniIznos,z.rokMeseci
FROM ZahtevZaKredit z JOIN VrstaKredita v ON v.idVrsteKredita=z.idVrsteKredita
ORDER BY z.brojZahteva
FETCH FIRST 20 ROWS ONLY;
