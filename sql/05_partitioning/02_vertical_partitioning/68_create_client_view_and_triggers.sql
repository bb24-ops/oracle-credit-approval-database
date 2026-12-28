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

PROMPT === Pogled vraca sve atribute klijenta ===

CREATE OR REPLACE VIEW Klijent_V_Pun AS
SELECT o.JMBG,o.ime,d.imeRoditelja,o.prezime,d.datumRodjenja,d.pol,d.ulica,d.broj,d.idMesta
FROM Klijent_V_Osnovni o JOIN Klijent_V_Detalji d ON d.JMBG=o.JMBG;

-- INSERT u pogled upisuje jednog klijenta u obe fizicke tabele.
CREATE OR REPLACE TRIGGER tio_kl_v_insert
INSTEAD OF INSERT ON Klijent_V_Pun
FOR EACH ROW
BEGIN
    INSERT INTO Klijent_V_Osnovni (JMBG,ime,prezime)
    VALUES (:NEW.JMBG,:NEW.ime,:NEW.prezime);

    INSERT INTO Klijent_V_Detalji (JMBG,imeRoditelja,datumRodjenja,pol,ulica,broj,idMesta)
    VALUES (:NEW.JMBG,:NEW.imeRoditelja,:NEW.datumRodjenja,:NEW.pol,:NEW.ulica,:NEW.broj,:NEW.idMesta);
END;
/
SHOW ERRORS TRIGGER tio_kl_v_insert

-- UPDATE rasporedjuje izmene; JMBG ostaje stabilan kljuc obe tabele.
CREATE OR REPLACE TRIGGER tio_kl_v_update
INSTEAD OF UPDATE ON Klijent_V_Pun
FOR EACH ROW
BEGIN
    IF :NEW.JMBG IS NULL OR :NEW.JMBG<>:OLD.JMBG THEN
        RAISE_APPLICATION_ERROR(-20981,'U ovom primeru JMBG se ne menja.');
    END IF;

    UPDATE Klijent_V_Osnovni
       SET ime=:NEW.ime,prezime=:NEW.prezime
     WHERE JMBG=:OLD.JMBG;

    UPDATE Klijent_V_Detalji
       SET imeRoditelja=:NEW.imeRoditelja,datumRodjenja=:NEW.datumRodjenja,
           pol=:NEW.pol,ulica=:NEW.ulica,broj=:NEW.broj,idMesta=:NEW.idMesta
     WHERE JMBG=:OLD.JMBG;
END;
/
SHOW ERRORS TRIGGER tio_kl_v_update

-- DELETE prvo brise detalje, pa osnovne podatke zbog spoljnog kljuca.
CREATE OR REPLACE TRIGGER tio_kl_v_delete
INSTEAD OF DELETE ON Klijent_V_Pun
FOR EACH ROW
BEGIN
--Uvek prvo iz tabele detalji pa zatim iz osnovne jer moramo da postujemo spoljni kljuc
    DELETE FROM Klijent_V_Detalji WHERE JMBG=:OLD.JMBG;
    DELETE FROM Klijent_V_Osnovni WHERE JMBG=:OLD.JMBG;
END;
/
SHOW ERRORS TRIGGER tio_kl_v_delete

SELECT name,line,position,text FROM user_errors
 WHERE name IN ('KLIJENT_V_PUN','TIO_KL_V_INSERT','TIO_KL_V_UPDATE','TIO_KL_V_DELETE')
   AND attribute='ERROR'
 ORDER BY name,sequence;

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM user_objects
     WHERE object_name IN ('KLIJENT_V_PUN','TIO_KL_V_INSERT','TIO_KL_V_UPDATE','TIO_KL_V_DELETE')
       AND object_type IN ('VIEW','TRIGGER') AND status='VALID';
    IF l_broj<>4 THEN
        RAISE_APPLICATION_ERROR(-20982,'Pogled ili trigeri nisu ispravno kompajlirani. Pogledaj greske iznad.');
    END IF;
END;
/
