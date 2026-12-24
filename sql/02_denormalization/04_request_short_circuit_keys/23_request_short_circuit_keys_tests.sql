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


SAVEPOINT test_zahtev_jmbg;

-- Testni racuni 
INSERT INTO TekuciRacun (brojRacuna,datumOtvaranja,datumZatvaranja,statusRacuna,JMBG)
VALUES ('TEST-SHORT-A',DATE '2026-01-10',NULL,'AKTIVAN','0000000000003');
INSERT INTO TekuciRacun (brojRacuna,datumOtvaranja,datumZatvaranja,statusRacuna,JMBG)
VALUES ('TEST-SHORT-B',DATE '2026-01-10',NULL,'AKTIVAN','0000000000002');

PROMPT === TEST 1: INSERT zamenjuje pogresan JMBG vlasnikom racuna A ===

-- Podatak 1003 samo navodimo zbog obaveznog spoljnog kljuca
INSERT INTO ZahtevZaKredit (brojZahteva,idVrsteKredita,trazeniIznos,idValute,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju,JMBG)
VALUES (990002,1,600000,1,36,0,0,0,'TEST-SHORT-A',1003,'0000000000001');

-- Ocekivanje: obe kolone JMBG imaju vrednost 0000000000003.
SELECT z.brojZahteva,z.JMBG AS jmbg_precica,r.JMBG AS jmbg_izvora
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
WHERE z.brojZahteva=990002;

PROMPT === TEST 2: Promena racuna na B osvezava precicu JMBG ===

UPDATE ZahtevZaKredit SET brojRacuna='TEST-SHORT-B' WHERE brojZahteva=990002;

-- Ocekivanje: obe vrednosti su 0000000000002.
SELECT z.brojZahteva,z.JMBG AS jmbg_precica,r.JMBG AS jmbg_izvora
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
WHERE z.brojZahteva=990002;

PROMPT === TEST 3: Direktna promena precice mora biti odbijena ===

BEGIN
    UPDATE ZahtevZaKredit SET JMBG='0000000000001' WHERE brojZahteva=990002;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: direktna promena JMBG je dozvoljena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20501 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena JMBG je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

SELECT brojZahteva,JMBG FROM ZahtevZaKredit WHERE brojZahteva=990002;

PROMPT === TEST 4: Ispravka vlasnika racuna B osvezava zahteve tog racuna ===

UPDATE TekuciRacun SET JMBG='0000000000001' WHERE brojRacuna='TEST-SHORT-B';

-- Ocekivanje: obe vrednosti su 0000000000001.
SELECT z.brojZahteva,z.JMBG AS jmbg_precica,r.JMBG AS jmbg_izvora
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
WHERE z.brojZahteva=990002;

-- Ocekivanje: 0 neuskladjenih podataka u celoj tabeli.
SELECT COUNT(*) AS broj_neuskladjenih
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
WHERE z.JMBG IS NULL OR z.JMBG<>r.JMBG;

ROLLBACK TO test_zahtev_jmbg;

