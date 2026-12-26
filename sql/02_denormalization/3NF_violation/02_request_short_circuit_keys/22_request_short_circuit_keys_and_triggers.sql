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



ALTER TABLE ZahtevZaKredit ADD (JMBG VARCHAR2(13 CHAR));

UPDATE ZahtevZaKredit z 
SET JMBG=(SELECT r.JMBG FROM TekuciRacun r WHERE r.brojRacuna=z.brojRacuna);
COMMIT;

ALTER TABLE ZahtevZaKredit MODIFY (JMBG NOT NULL);
ALTER TABLE ZahtevZaKredit ADD CONSTRAINT fk_zahtev_klijent_precica
    FOREIGN KEY (JMBG) REFERENCES Klijent (JMBG);


CREATE OR REPLACE PACKAGE pkg_zahtev_jmbg AS
    g_kaskada BOOLEAN := FALSE;
END pkg_zahtev_jmbg;
/
SHOW ERRORS PACKAGE pkg_zahtev_jmbg

-- 1. INSERT uvek preuzima JMBG vlasnika navedenog racuna.
CREATE OR REPLACE TRIGGER tbi_zahtev_jmbg
BEFORE INSERT ON ZahtevZaKredit
FOR EACH ROW
BEGIN
    SELECT JMBG INTO :NEW.JMBG
      FROM TekuciRacun WHERE brojRacuna=:NEW.brojRacuna FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20503,'Izabrani tekuci racun ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbi_zahtev_jmbg

-- 2. Direktnu promenu precice odbijamo; dozvoljavamo promenu racuna i sistemsku kaskadu.
CREATE OR REPLACE TRIGGER tbu_zahtev_jmbg
BEFORE UPDATE OF JMBG ON ZahtevZaKredit
FOR EACH ROW
BEGIN
    IF UPDATING('BROJRACUNA') THEN
        NULL;
    ELSIF pkg_zahtev_jmbg.g_kaskada=TRUE THEN
        NULL;
    ELSIF :NEW.JMBG IS NULL OR :OLD.JMBG IS NULL OR :NEW.JMBG<>:OLD.JMBG THEN
        RAISE_APPLICATION_ERROR(-20501,'JMBG u zahtevu se preuzima iz racuna. Direktna promena nije dozvoljena.');
    END IF;
END;
/
SHOW ERRORS TRIGGER tbu_zahtev_jmbg

-- 3. Novi broj racuna odredjuje novi JMBG; radi i kada UPDATE navodi obe kolone.
CREATE OR REPLACE TRIGGER tbu_zahtev_racun_jmbg
BEFORE UPDATE OF brojRacuna ON ZahtevZaKredit
FOR EACH ROW
BEGIN
    SELECT JMBG INTO :NEW.JMBG
      FROM TekuciRacun WHERE brojRacuna=:NEW.brojRacuna FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20503,'Novoizabrani tekuci racun ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbu_zahtev_racun_jmbg

-- 4. Ispravka vlasnika racuna prenosi novi JMBG u sve zahteve tog racuna.
CREATE OR REPLACE TRIGGER tau_racun_zahtev_jmbg
AFTER UPDATE OF JMBG ON TekuciRacun
FOR EACH ROW
DECLARE
    l_prethodna_kaskada BOOLEAN := pkg_zahtev_jmbg.g_kaskada;
BEGIN
    IF :NEW.JMBG<>:OLD.JMBG THEN
        BEGIN
            pkg_zahtev_jmbg.g_kaskada := TRUE;
            UPDATE ZahtevZaKredit SET JMBG=:NEW.JMBG
             WHERE brojRacuna=:NEW.brojRacuna;
            pkg_zahtev_jmbg.g_kaskada := l_prethodna_kaskada;
        EXCEPTION
            WHEN OTHERS THEN
                pkg_zahtev_jmbg.g_kaskada := l_prethodna_kaskada;
                RAISE;
        END;
    END IF;
END;
/
SHOW ERRORS TRIGGER tau_racun_zahtev_jmbg

PROMPT === Provera: sva cetiri trigera treba da budu ENABLED i VALID ===

SELECT t.trigger_name,t.status,o.status AS kompilacija
  FROM user_triggers t JOIN user_objects o
    ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
 WHERE t.trigger_name IN (
     'TBI_ZAHTEV_JMBG','TBU_ZAHTEV_JMBG','TBU_ZAHTEV_RACUN_JMBG','TAU_RACUN_ZAHTEV_JMBG'
 ) ORDER BY t.trigger_name;

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj
      FROM user_triggers t JOIN user_objects o
        ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
     WHERE t.trigger_name IN (
         'TBI_ZAHTEV_JMBG','TBU_ZAHTEV_JMBG','TBU_ZAHTEV_RACUN_JMBG','TAU_RACUN_ZAHTEV_JMBG'
     ) AND t.status='ENABLED' AND o.status='VALID';
    IF l_broj<>4 THEN
        RAISE_APPLICATION_ERROR(-20504,'Nisu ukljucena i ispravna sva cetiri trigera. Proveri greske iznad.');
    END IF;
END;
/

PROMPT === Posle precice: ime i prezime citamo direktnim povezivanjem zahteva i klijenta ===

COLUMN ime FORMAT A18
COLUMN prezime FORMAT A22

SELECT z.brojZahteva,z.JMBG,k.ime,k.prezime
FROM ZahtevZaKredit z JOIN Klijent k ON k.JMBG=z.JMBG
ORDER BY z.brojZahteva 
FETCH FIRST 20 ROWS ONLY;
