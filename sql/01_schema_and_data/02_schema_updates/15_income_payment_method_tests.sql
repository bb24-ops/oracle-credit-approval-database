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

COLUMN nazivBanke FORMAT A25
SAVEPOINT test_banke_zarada;

PROMPT === TEST 1: Raiffeisen racun za zaradu pripada odgovarajucem klijentu ===

SELECT p.idPodatkaOPrimanju,p.JMBG,r.JMBG AS vlasnik_racuna,p.brojRacunaZaZaradu,p.racunURaiffeisen
FROM PodatakOPrimanju p JOIN TekuciRacun r ON r.brojRacuna=p.brojRacunaZaZaradu
WHERE p.idPodatkaOPrimanju=100001;

PROMPT === TEST 2: Zarada moze da se prima preko racuna druge banke ===

UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000000144',idBanke=3,racunURaiffeisen=0,isplataGotovine=0
WHERE idPodatkaOPrimanju=100001;

SELECT p.brojRacunaZaZaradu,b.nazivBanke,p.racunURaiffeisen,p.isplataGotovine
FROM PodatakOPrimanju p JOIN Banka b ON b.idBanke=p.idBanke
WHERE p.idPodatkaOPrimanju=100001;

PROMPT === TEST 3: Kod gotovine racun i banka ostaju prazni ===

UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1
WHERE idPodatkaOPrimanju=100001;

SELECT brojRacunaZaZaradu,idBanke,racunURaiffeisen,isplataGotovine
FROM PodatakOPrimanju 
WHERE idPodatkaOPrimanju=100001;

PROMPT === TEST 4: Ne mozemo da izaberemo tudji Raiffeisen racun ===

BEGIN
    UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=(
        SELECT brojRacunaZaZaradu FROM PodatakOPrimanju WHERE idPodatkaOPrimanju=100002
    ),idBanke=1,racunURaiffeisen=1,isplataGotovine=0
    WHERE idPodatkaOPrimanju=100001;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: prihvacen je tudji racun.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20301 THEN
            DBMS_OUTPUT.PUT_LINE('TEST PROSAO: racun drugog klijenta je odbijen.');
        ELSE
            RAISE;
        END IF;
END;
/

ROLLBACK TO test_banke_zarada;

PROMPT === Testne promene su ponistene ===

SELECT p.brojRacunaZaZaradu,b.nazivBanke,p.racunURaiffeisen,p.isplataGotovine
FROM PodatakOPrimanju p LEFT JOIN Banka b ON b.idBanke=p.idBanke
WHERE p.idPodatkaOPrimanju=100001;
