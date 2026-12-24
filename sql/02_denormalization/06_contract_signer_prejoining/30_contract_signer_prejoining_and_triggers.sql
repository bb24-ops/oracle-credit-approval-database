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

ALTER TABLE UgovorOKreditu ADD (imePotpisnika VARCHAR2(60 CHAR),prezimePotpisnika VARCHAR2(80 CHAR));

-- Popunjavamo kopije i za ranije unete ugovore.
UPDATE UgovorOKreditu u SET (imePotpisnika,prezimePotpisnika)=(SELECT p.ime,p.prezime FROM OvlasceniPotpisnik p WHERE p.idPotpisnika=u.idPotpisnika);
COMMIT;

ALTER TABLE UgovorOKreditu MODIFY (imePotpisnika NOT NULL,prezimePotpisnika NOT NULL);

CREATE OR REPLACE PACKAGE pkg_ugovor_potpisnik AS
    g_kaskada BOOLEAN := FALSE;
END pkg_ugovor_potpisnik;
/
SHOW ERRORS PACKAGE pkg_ugovor_potpisnik

-- 1. INSERT preuzima ime i prezime potpisnika, bez obzira na unete kopije.
CREATE OR REPLACE TRIGGER tbi_ugovor_potpisnik
BEFORE INSERT ON UgovorOKreditu
FOR EACH ROW
BEGIN
    SELECT ime,prezime INTO :NEW.imePotpisnika,:NEW.prezimePotpisnika
      FROM OvlasceniPotpisnik WHERE idPotpisnika=:NEW.idPotpisnika FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20703,'Izabrani ovlasceni potpisnik ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbi_ugovor_potpisnik

-- 2. Promena idPotpisnika osvezava obe kopije prema novoizabranom potpisniku.
CREATE OR REPLACE TRIGGER tbu_ugovor_idpotpisnika
BEFORE UPDATE OF idPotpisnika ON UgovorOKreditu
FOR EACH ROW
BEGIN
    SELECT ime,prezime INTO :NEW.imePotpisnika,:NEW.prezimePotpisnika
      FROM OvlasceniPotpisnik WHERE idPotpisnika=:NEW.idPotpisnika FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20703,'Novoizabrani ovlasceni potpisnik ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbu_ugovor_idpotpisnika

-- 3. Direktna promena kopija je zabranjena; promena sifre i sistemska kaskada su dozvoljene.
CREATE OR REPLACE TRIGGER tbu_ugovor_kopije
BEFORE UPDATE OF imePotpisnika,prezimePotpisnika ON UgovorOKreditu
FOR EACH ROW
BEGIN
    IF UPDATING('IDPOTPISNIKA') THEN
        NULL;
    ELSIF pkg_ugovor_potpisnik.g_kaskada=TRUE THEN
        NULL;
    ELSIF :NEW.imePotpisnika IS NULL OR :OLD.imePotpisnika IS NULL
       OR :NEW.prezimePotpisnika IS NULL OR :OLD.prezimePotpisnika IS NULL
       OR :NEW.imePotpisnika<>:OLD.imePotpisnika OR :NEW.prezimePotpisnika<>:OLD.prezimePotpisnika THEN
        RAISE_APPLICATION_ERROR(-20701,'Ime i prezime menjamo u OvlasceniPotpisnik, ne direktno u ugovoru.');
    END IF;
END;
/
SHOW ERRORS TRIGGER tbu_ugovor_kopije

-- 4. Izmena imena ili prezimena potpisnika prenosi se u sve njegove ugovore.
CREATE OR REPLACE TRIGGER tau_potpisnik_ugovor
AFTER UPDATE OF ime,prezime ON OvlasceniPotpisnik
FOR EACH ROW
DECLARE
    l_prethodna_kaskada BOOLEAN := pkg_ugovor_potpisnik.g_kaskada;
BEGIN
    IF :NEW.ime<>:OLD.ime OR :NEW.prezime<>:OLD.prezime THEN
        BEGIN
            pkg_ugovor_potpisnik.g_kaskada := TRUE;
            UPDATE UgovorOKreditu SET imePotpisnika=:NEW.ime,prezimePotpisnika=:NEW.prezime
             WHERE idPotpisnika=:NEW.idPotpisnika;
            pkg_ugovor_potpisnik.g_kaskada := l_prethodna_kaskada;
        EXCEPTION
            WHEN OTHERS THEN
                pkg_ugovor_potpisnik.g_kaskada := l_prethodna_kaskada;
                RAISE;
        END;
    END IF;
END;
/
SHOW ERRORS TRIGGER tau_potpisnik_ugovor

SELECT t.trigger_name,t.status,o.status AS kompilacija
  FROM user_triggers t JOIN user_objects o ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
 WHERE t.trigger_name IN ('TBI_UGOVOR_POTPISNIK','TBU_UGOVOR_IDPOTPISNIKA','TBU_UGOVOR_KOPIJE','TAU_POTPISNIK_UGOVOR')
 ORDER BY t.trigger_name;

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM user_triggers t JOIN user_objects o
      ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
     WHERE t.trigger_name IN ('TBI_UGOVOR_POTPISNIK','TBU_UGOVOR_IDPOTPISNIKA','TBU_UGOVOR_KOPIJE','TAU_POTPISNIK_UGOVOR')
       AND t.status='ENABLED' AND o.status='VALID';
    IF l_broj<>4 THEN
        RAISE_APPLICATION_ERROR(-20704,'Nisu ukljucena i ispravna sva cetiri trigera. Proveri greske iznad.');
    END IF;
END;
/

PROMPT === Posle denormalizacije ime i prezime potpisnika citamo bez JOIN-a ===

COLUMN imePotpisnika FORMAT A20
COLUMN prezimePotpisnika FORMAT A25
SELECT brojUgovora,idPotpisnika,imePotpisnika,prezimePotpisnika
FROM UgovorOKreditu ORDER BY brojUgovora 
FETCH FIRST 20 ROWS ONLY;
