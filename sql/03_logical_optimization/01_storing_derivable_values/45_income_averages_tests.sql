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
    SELECT COUNT(*) INTO l_broj FROM PodatakOPrimanju WHERE idPodatkaOPrimanju=999101;
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20955,'Testni podatak 999101 vec postoji. Proveri prethodno testiranje.');
    END IF;
END;
/

SAVEPOINT test_opt_proseci;

-- Koristimo postojece testno zaposlenje; svi novi redovi nestaju na kraju testa.
INSERT INTO PodatakOPrimanju(idPodatkaOPrimanju,iznosPrimanja,racunURaiffeisen,isplataGotovine,JMBG,mbPoslodavca,prosecnaBrutoZarada,prosecnaNetoZarada)
VALUES (999101,120000,0,1,'0000000000003','88888882',999999,999999);

PROMPT === TEST 1A: Sa dva meseca oba proseka ostaju NULL ===

INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (999101,2026,8,150000,100000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (999101,2026,9,165000,110000);

SELECT idPodatkaOPrimanju,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=999101;

PROMPT === TEST 1B: Treci mesec popunjava prosek bruto 165000 i neto 110000 ===

INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (999101,2026,10,180000,120000);

SELECT idPodatkaOPrimanju,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=999101;



PROMPT === TEST 2: Jedan UPDATE tri reda osvezava prosek na bruto 168000 i neto 111000 ===

-- Menjamo samo iznose; ID roditelja, godina i mesec ostaju isti.
UPDATE MesecnoPrimanje SET brutoIznos=brutoIznos+3000,netoIznos=netoIznos+1000
WHERE idPodatkaOPrimanju=999101;

SELECT idPodatkaOPrimanju,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=999101;

-- Proceduru mozemo pozvati i neposredno; rezultat ostaje isti, bez COMMIT-a.
EXEC osvezi_proseke_primanja(999101);




PROMPT === TEST 3: Brisanje jednog meseca vraca oba proseka na NULL ===

DELETE FROM MesecnoPrimanje WHERE idPodatkaOPrimanju=999101 AND godina=2026 AND mesec=10;

SELECT idPodatkaOPrimanju,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=999101;

PROMPT === TEST 4: Direktna promena proseka mora biti odbijena ===

BEGIN
    UPDATE PodatakOPrimanju SET prosecnaBrutoZarada=123,prosecnaNetoZarada=456
     WHERE idPodatkaOPrimanju=999101;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: dozvoljena je rucna promena proseka.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20951 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena izvedenih vrednosti je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

ROLLBACK TO test_opt_proseci;

