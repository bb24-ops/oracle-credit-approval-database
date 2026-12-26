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
    SELECT COUNT(*) INTO l_broj FROM PodatakOPrimanju WHERE idPodatkaOPrimanju=999102;
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20965,'Testni podatak 999102 vec postoji. Proveri prethodno testiranje.');
    END IF;
END;
/

SAVEPOINT test_opt_poslednje;

INSERT INTO PodatakOPrimanju(idPodatkaOPrimanju,iznosPrimanja,racunURaiffeisen,isplataGotovine,JMBG,mbPoslodavca,poslednjiNetoIznos)
VALUES (999102,100000,0,1,'0000000000003','88888882',999999);

PROMPT === TEST 1A: Jedan mesec je dovoljan za poslednji neto iznos ===

INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (999102,2026,9,150000,100000);

-- Ocekivanje: poslednji neto 100000, oba proseka NULL.
SELECT idPodatkaOPrimanju,poslednjiNetoIznos,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=999102;

PROMPT === TEST 1B: Biramo najnoviji mesec iako nema najveci iznos ===

INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (999102,2026,8,270000,180000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (999102,2026,10,135000,90000);

-- Ocekivanje: poslednji neto 90000; bruto prosek 185000, neto prosek 123333.33.
SELECT idPodatkaOPrimanju,poslednjiNetoIznos,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=999102;



PROMPT === TEST 2: Izmena neto iznosa najnovijeg meseca osvezava kopiju ===

-- Menjamo samo iznose; ID roditelja, godina i mesec ostaju isti.
UPDATE MesecnoPrimanje SET brutoIznos=142500,netoIznos=95000
WHERE idPodatkaOPrimanju=999102 AND godina=2026 AND mesec=10;

-- Ocekivanje: poslednji neto 95000; bruto prosek 187500, neto prosek 125000.
SELECT idPodatkaOPrimanju,poslednjiNetoIznos,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=999102;

EXEC osvezi_poslednje_primanje(999102);



PROMPT === TEST 3A: Brisanje najnovijeg meseca preuzima prethodni ===

DELETE FROM MesecnoPrimanje WHERE idPodatkaOPrimanju=999102 AND godina=2026 AND mesec=10;

-- Ocekivanje: poslednji neto 100000 iz septembra, oba proseka NULL.
SELECT idPodatkaOPrimanju,poslednjiNetoIznos,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=999102;

PROMPT === TEST 3B: Bez detalja kopija je NULL ===

DELETE FROM MesecnoPrimanje WHERE idPodatkaOPrimanju=999102;

SELECT idPodatkaOPrimanju,poslednjiNetoIznos,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=999102;



PROMPT === TEST 4: Direktna promena kopije mora biti odbijena ===

BEGIN
    UPDATE PodatakOPrimanju SET poslednjiNetoIznos=123 WHERE idPodatkaOPrimanju=999102;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: dozvoljena je rucna promena kopije.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20961 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena poslednjeg neto iznosa je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

ROLLBACK TO test_opt_poslednje;
