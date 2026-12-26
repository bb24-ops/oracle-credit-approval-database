SET SERVEROUTPUT ON
SET DEFINE OFF
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

-- Proverava racun za zaradu: kod Raiffeisena i vlasnika, kod druge banke format i sifru.
CREATE OR REPLACE TRIGGER tbiu_primanje_racun
BEFORE INSERT OR UPDATE OF brojRacunaZaZaradu,idBanke,racunURaiffeisen,isplataGotovine,JMBG
ON PodatakOPrimanju
FOR EACH ROW
DECLARE
    l_jmbg Klijent.JMBG%TYPE;
    l_sifra Banka.sifraBanke%TYPE;
BEGIN
    IF :NEW.isplataGotovine=0 THEN
        IF :NEW.racunURaiffeisen=1 THEN
            SELECT JMBG INTO l_jmbg FROM TekuciRacun
             WHERE brojRacuna=:NEW.brojRacunaZaZaradu FOR UPDATE;
            IF l_jmbg<>:NEW.JMBG THEN
                RAISE_APPLICATION_ERROR(-20301,'Raiffeisen racun mora pripadati klijentu iz podatka o primanju.');
            END IF;
        ELSE
            SELECT sifraBanke INTO l_sifra FROM Banka WHERE idBanke=:NEW.idBanke FOR UPDATE;
            IF NOT REGEXP_LIKE(:NEW.brojRacunaZaZaradu,'^[0-9]{18}$') THEN
                RAISE_APPLICATION_ERROR(-20304,'Racun druge banke unosi se kao 18 cifara, bez crtica.');
            END IF;
            IF SUBSTR(:NEW.brojRacunaZaZaradu,1,3)<>l_sifra THEN
                RAISE_APPLICATION_ERROR(-20304,'Pocetak racuna ne odgovara izabranoj banci.');
            END IF;
            IF MOD(TO_NUMBER(:NEW.brojRacunaZaZaradu),97)<>1 THEN
                RAISE_APPLICATION_ERROR(-20304,'Kontrolni broj racuna nije ispravan.');
            END IF;
        END IF;
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20303,'Izabrani Raiffeisen racun ili banka ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbiu_primanje_racun

-- Racun koji sluzi za zaradu ne moze nestati ili promeniti vlasnika bez izmene povezanih podataka.
CREATE OR REPLACE TRIGGER tbu_racun_zarada
BEFORE DELETE OR UPDATE OF brojRacuna,JMBG ON TekuciRacun
FOR EACH ROW
DECLARE
    l_broj PLS_INTEGER;
BEGIN
    IF DELETING OR :NEW.JMBG<>:OLD.JMBG OR :NEW.brojRacuna<>:OLD.brojRacuna THEN
        SELECT COUNT(*) INTO l_broj FROM PodatakOPrimanju
         WHERE racunURaiffeisen=1 AND brojRacunaZaZaradu=:OLD.brojRacuna;
        IF l_broj>0 THEN
            RAISE_APPLICATION_ERROR(-20302,'Racun se koristi za zaradu. Prvo izmeni povezane podatke o primanju.');
        END IF;
    END IF;
END;
/
SHOW ERRORS TRIGGER tbu_racun_zarada

SELECT t.trigger_name,t.status,o.status AS kompilacija
  FROM user_triggers t JOIN user_objects o ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
 WHERE t.trigger_name IN ('TBIU_PRIMANJE_RACUN','TBU_RACUN_ZARADA')
 ORDER BY t.trigger_name;
