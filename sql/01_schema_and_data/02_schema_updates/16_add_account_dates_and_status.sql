SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK


BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
/

ALTER TABLE TekuciRacun ADD (
    datumOtvaranja DATE,
    datumZatvaranja DATE,
    statusRacuna VARCHAR2(12 CHAR)
);

-- Datumi su izmisljen primer, jer u dosadasnjim podacima nisu bili evidentirani.
UPDATE TekuciRacun SET
    datumOtvaranja=DATE '2022-01-01'+MOD(TO_NUMBER(SUBSTR(brojRacuna,-3)),1000),
    datumZatvaranja=NULL,
    statusRacuna='AKTIVAN';

COMMIT;

ALTER TABLE TekuciRacun MODIFY (
    datumOtvaranja DEFAULT SYSDATE NOT NULL,
    statusRacuna DEFAULT 'AKTIVAN' NOT NULL
);

ALTER TABLE TekuciRacun ADD CONSTRAINT ck_racun_datumi CHECK (datumZatvaranja IS NULL OR datumZatvaranja>=datumOtvaranja);
ALTER TABLE TekuciRacun ADD CONSTRAINT ck_racun_status CHECK (statusRacuna IN ('AKTIVAN','BLOKIRAN','ZATVOREN'));
ALTER TABLE TekuciRacun ADD CONSTRAINT ck_racun_zatvaranje CHECK ((statusRacuna='ZATVOREN' AND datumZatvaranja IS NOT NULL) OR (statusRacuna IN ('AKTIVAN','BLOKIRAN') AND datumZatvaranja IS NULL));

ALTER TABLE TekuciRacun DROP COLUMN bankaRacuna;

-- Ako su provere racuna za zaradu vec kreirane, kompajliramo ih posle promene tabele.
BEGIN
    FOR triger IN (
        SELECT trigger_name FROM user_triggers
         WHERE trigger_name IN ('TBIU_PRIMANJE_RACUN','TBU_RACUN_ZARADA')
    ) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || triger.trigger_name || ' COMPILE';
    END LOOP;
END;
/

SELECT name,line,text FROM user_errors
WHERE name IN ('TBIU_PRIMANJE_RACUN','TBU_RACUN_ZARADA') AND attribute='ERROR'
ORDER BY name,sequence;

SELECT COUNT(*) AS broj_sacuvanih_racuna FROM TekuciRacun;

SELECT brojRacuna,JMBG,TO_CHAR(datumOtvaranja,'DD.MM.YYYY') AS datum_otvaranja,TO_CHAR(datumZatvaranja,'DD.MM.YYYY') AS datum_zatvaranja,statusRacuna
FROM TekuciRacun
ORDER BY brojRacuna
FETCH FIRST 20 ROWS ONLY;
