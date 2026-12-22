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

PROMPT === Dodavanje i popunjavanje imena i prezimena u zahtevima ===

ALTER TABLE ZahtevZaKredit ADD (
    imeKlijenta VARCHAR2(60 CHAR),
    prezimeKlijenta VARCHAR2(80 CHAR)
);

-- Popunjavamo kopije i za zahteve koji su uneti pre kreiranja trigera.
UPDATE ZahtevZaKredit z
   SET (imeKlijenta,prezimeKlijenta) = (
       SELECT k.ime,k.prezime
         FROM TekuciRacun r JOIN Klijent k ON k.JMBG=r.JMBG
        WHERE r.brojRacuna=z.brojRacuna
   );
COMMIT;

ALTER TABLE ZahtevZaKredit MODIFY (imeKlijenta NOT NULL,prezimeKlijenta NOT NULL);



CREATE OR REPLACE PACKAGE pkg_zahtev_ime_prezime AS
    g_kaskada BOOLEAN := FALSE;
END pkg_zahtev_ime_prezime;
/
SHOW ERRORS PACKAGE pkg_zahtev_ime_prezime


CREATE OR REPLACE TRIGGER tbi_zahtev_ime_prezime
BEFORE INSERT ON ZahtevZaKredit
FOR EACH ROW
BEGIN
    SELECT k.ime,k.prezime INTO :NEW.imeKlijenta,:NEW.prezimeKlijenta
      FROM TekuciRacun r JOIN Klijent k ON k.JMBG=r.JMBG
     WHERE r.brojRacuna=:NEW.brojRacuna
     --sprecavamo istovremenu izmenu izvora dok nasa transakcija ne zavrsi, uskladjujemo da se transakcije ne izvrsavaju  u isto vreme
       FOR UPDATE OF r.JMBG,k.ime,k.prezime;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20403,'Racun ili njegov vlasnik ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbi_zahtev_ime_prezime


CREATE OR REPLACE TRIGGER tbu_zahtev_racun_ime
BEFORE UPDATE OF brojRacuna ON ZahtevZaKredit
FOR EACH ROW
BEGIN
    SELECT k.ime,k.prezime INTO :NEW.imeKlijenta,:NEW.prezimeKlijenta
      FROM TekuciRacun r JOIN Klijent k ON k.JMBG=r.JMBG
     WHERE r.brojRacuna=:NEW.brojRacuna
       FOR UPDATE OF r.JMBG,k.ime,k.prezime;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20403,'Novi racun ili njegov vlasnik ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbu_zahtev_racun_ime


CREATE OR REPLACE TRIGGER tbu_zahtev_ime_prezime
BEFORE UPDATE OF imeKlijenta,prezimeKlijenta ON ZahtevZaKredit
FOR EACH ROW
BEGIN
    IF UPDATING('BROJRACUNA') THEN
        NULL;
    ELSIF pkg_zahtev_ime_prezime.g_kaskada=TRUE THEN
        NULL;
    ELSIF :NEW.imeKlijenta IS NULL OR :OLD.imeKlijenta IS NULL
       OR :NEW.prezimeKlijenta IS NULL OR :OLD.prezimeKlijenta IS NULL
       OR :NEW.imeKlijenta<>:OLD.imeKlijenta
       OR :NEW.prezimeKlijenta<>:OLD.prezimeKlijenta THEN
        RAISE_APPLICATION_ERROR(-20401,'Ime i prezime menjamo u Klijent, ne direktno u zahtevima.');
    END IF;
END;
/
SHOW ERRORS TRIGGER tbu_zahtev_ime_prezime


CREATE OR REPLACE TRIGGER tau_racun_zahtev_ime
AFTER UPDATE OF JMBG ON TekuciRacun
FOR EACH ROW
DECLARE
    l_ime Klijent.ime%TYPE;
    l_prezime Klijent.prezime%TYPE;
    l_prethodna_kaskada BOOLEAN := pkg_zahtev_ime_prezime.g_kaskada;
BEGIN
    IF :NEW.JMBG<>:OLD.JMBG THEN
        SELECT ime,prezime INTO l_ime,l_prezime
          FROM Klijent WHERE JMBG=:NEW.JMBG FOR UPDATE;
        BEGIN
            pkg_zahtev_ime_prezime.g_kaskada := TRUE;
            UPDATE ZahtevZaKredit
               SET imeKlijenta=l_ime,prezimeKlijenta=l_prezime
             WHERE brojRacuna=:NEW.brojRacuna;
            pkg_zahtev_ime_prezime.g_kaskada := l_prethodna_kaskada;
        EXCEPTION
            WHEN OTHERS THEN
                pkg_zahtev_ime_prezime.g_kaskada := l_prethodna_kaskada;
                RAISE;
        END;
    END IF;
END;
/
SHOW ERRORS TRIGGER tau_racun_zahtev_ime


CREATE OR REPLACE TRIGGER tau_klijent_zahtev_ime
AFTER UPDATE OF ime,prezime ON Klijent
FOR EACH ROW
DECLARE
    l_prethodna_kaskada BOOLEAN := pkg_zahtev_ime_prezime.g_kaskada;
BEGIN
    IF :NEW.ime<>:OLD.ime OR :NEW.prezime<>:OLD.prezime THEN
        BEGIN
            pkg_zahtev_ime_prezime.g_kaskada := TRUE;
            UPDATE ZahtevZaKredit
               SET imeKlijenta=:NEW.ime,prezimeKlijenta=:NEW.prezime
             WHERE brojRacuna IN (
                 SELECT r.brojRacuna FROM TekuciRacun r WHERE r.JMBG=:NEW.JMBG
             );
            pkg_zahtev_ime_prezime.g_kaskada := l_prethodna_kaskada;
        EXCEPTION
            WHEN OTHERS THEN
                pkg_zahtev_ime_prezime.g_kaskada := l_prethodna_kaskada;
                RAISE;
        END;
    END IF;
END;
/
SHOW ERRORS TRIGGER tau_klijent_zahtev_ime

PROMPT === Provera pet trigera: ocekujemo ENABLED i VALID ===

SELECT t.trigger_name,t.status,o.status AS kompilacija
  FROM user_triggers t JOIN user_objects o
    ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
 WHERE t.trigger_name IN (
     'TBI_ZAHTEV_IME_PREZIME','TBU_ZAHTEV_RACUN_IME','TBU_ZAHTEV_IME_PREZIME',
     'TAU_RACUN_ZAHTEV_IME','TAU_KLIJENT_ZAHTEV_IME'
 ) ORDER BY t.trigger_name;

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj
      FROM user_triggers t JOIN user_objects o
        ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
     WHERE t.trigger_name IN (
         'TBI_ZAHTEV_IME_PREZIME','TBU_ZAHTEV_RACUN_IME','TBU_ZAHTEV_IME_PREZIME',
         'TAU_RACUN_ZAHTEV_IME','TAU_KLIJENT_ZAHTEV_IME'
     ) AND t.status='ENABLED' AND o.status='VALID';
    IF l_broj<>5 THEN
        RAISE_APPLICATION_ERROR(-20404,'Proveri greske: nisu ispravna i ukljucena sva pet trigera.');
    END IF;
END;
/

PROMPT === Posle denormalizacije ime i prezime citamo bez JOIN-a ===

COLUMN imeKlijenta FORMAT A20
COLUMN prezimeKlijenta FORMAT A25
SELECT brojZahteva,brojRacuna,imeKlijenta,prezimeKlijenta
FROM ZahtevZaKredit ORDER BY brojZahteva
FETCH FIRST 20 ROWS ONLY;
