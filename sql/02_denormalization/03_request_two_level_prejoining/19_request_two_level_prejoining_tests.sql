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
    SELECT COUNT(*) INTO l_broj FROM TekuciRacun
     WHERE brojRacuna IN ('TEST-PREJOIN-A','TEST-PREJOIN-B');
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20410,'Testni racuni vec postoje. Proveri prethodno testiranje.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM PodatakOPrimanju WHERE idPodatkaOPrimanju=1003;
    IF l_broj<>1 THEN
        RAISE_APPLICATION_ERROR(-20410,'Nedostaje pocetni podatak o primanju 1003.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM ZahtevZaKredit WHERE idPodatkaOPrimanju=1003;
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20410,'Podatak 1003 vec koristi neki zahtev. Potreban je slobodan podatak za testni INSERT.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM ZahtevZaKredit WHERE brojZahteva=990001;
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20410,'Testni zahtev 990001 vec postoji.');
    END IF;
END;
/

COLUMN imeKlijenta FORMAT A18
COLUMN prezimeKlijenta FORMAT A22
COLUMN ime_izvora FORMAT A18
COLUMN prezime_izvora FORMAT A22

SAVEPOINT test_zahtev_imena;

-- Posebni testni racuni
INSERT INTO TekuciRacun (brojRacuna,datumOtvaranja,datumZatvaranja,statusRacuna,JMBG)
VALUES ('TEST-PREJOIN-A',DATE '2026-01-10',NULL,'AKTIVAN','0000000000003');
INSERT INTO TekuciRacun (brojRacuna,datumOtvaranja,datumZatvaranja,statusRacuna,JMBG)
VALUES ('TEST-PREJOIN-B',DATE '2026-01-10',NULL,'AKTIVAN','0000000000002');

PROMPT === TEST 1: INSERT zamenjuje pogresno ime i prezime ===

-- Postojeci podatak 1003 navodimo samo zbog obaveznog spoljnog kljuca; ne menjamo ga.
INSERT INTO ZahtevZaKredit
    (brojZahteva,idVrsteKredita,trazeniIznos,idValute,rokMeseci,
     grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju,
     imeKlijenta,prezimeKlijenta)
VALUES (990001,1,600000,1,36,0,0,0,'TEST-PREJOIN-A',1003,'Pogresno ime','Pogresno prezime');

SELECT z.brojZahteva,z.imeKlijenta,z.prezimeKlijenta,k.ime AS ime_izvora,k.prezime AS prezime_izvora
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna JOIN Klijent k ON k.JMBG=r.JMBG WHERE z.brojZahteva=990001;

PROMPT === TEST 2: Promena racuna na B preuzima ime i prezime drugog klijenta ===

UPDATE ZahtevZaKredit SET brojRacuna='TEST-PREJOIN-B'
WHERE brojZahteva=990001;

SELECT z.brojZahteva,z.imeKlijenta,z.prezimeKlijenta,k.ime AS ime_izvora,k.prezime AS prezime_izvora
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
JOIN Klijent k ON k.JMBG=r.JMBG WHERE z.brojZahteva=990001;

PROMPT === TEST 3: Direktne promene imena i prezimena moraju biti odbijene ===

BEGIN
    UPDATE ZahtevZaKredit SET imeKlijenta='Nedozvoljeno' WHERE brojZahteva=990001;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: dozvoljena je promena imena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20401 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena imena je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

BEGIN
    UPDATE ZahtevZaKredit SET prezimeKlijenta='Nedozvoljeno' WHERE brojZahteva=990001;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: dozvoljena je promena prezimena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20401 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena prezimena je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

PROMPT === TEST 4: Ispravka vlasnika racuna B osvezava kopije u zahtevu ===

UPDATE TekuciRacun SET JMBG='0000000000001' WHERE brojRacuna='TEST-PREJOIN-B';

SELECT z.brojZahteva,z.imeKlijenta,z.prezimeKlijenta,k.ime AS ime_izvora,k.prezime AS prezime_izvora
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
JOIN Klijent k ON k.JMBG=r.JMBG WHERE z.brojZahteva=990001;

PROMPT === TEST 5: Promena izvornog imena i prezimena osvezava zahteve klijenta ===

UPDATE Klijent SET ime='Marko-Test',prezime='Testovic-Test' WHERE JMBG='0000000000001';

SELECT z.brojZahteva,z.imeKlijenta,z.prezimeKlijenta,k.ime AS ime_izvora,k.prezime AS prezime_izvora
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
JOIN Klijent k ON k.JMBG=r.JMBG WHERE r.JMBG='0000000000001'
ORDER BY z.brojZahteva;

-- Ocekujemo 0 neuskladjenih zahteva u celoj tabeli.
SELECT COUNT(*) AS broj_neuskladjenih
FROM ZahtevZaKredit z JOIN TekuciRacun r ON r.brojRacuna=z.brojRacuna
JOIN Klijent k ON k.JMBG=r.JMBG
WHERE z.imeKlijenta IS NULL OR z.prezimeKlijenta IS NULL OR z.imeKlijenta<>k.ime OR z.prezimeKlijenta<>k.prezime;

ROLLBACK TO test_zahtev_imena;
