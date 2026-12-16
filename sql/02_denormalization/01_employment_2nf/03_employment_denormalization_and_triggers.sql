SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 180
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV', 'CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi konekciju BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

ALTER TABLE Zaposlenje ADD (nazivPoslodavca VARCHAR2(200 CHAR));

-- Postojeca zaposlenja dobijaju kopiju pre ukljucivanja zastitnog trigera.
UPDATE Zaposlenje z
   SET nazivPoslodavca = (
       SELECT p.naziv FROM Poslodavac p WHERE p.mbPoslodavca = z.mbPoslodavca
   );
COMMIT;

ALTER TABLE Zaposlenje MODIFY (nazivPoslodavca NOT NULL);







CREATE OR REPLACE PACKAGE pkg_zaposlenje AS
    g_kaskada BOOLEAN := FALSE;
END pkg_zaposlenje;
/
SHOW ERRORS PACKAGE pkg_zaposlenje

-- JMBG i mbPoslodavca postojeceg zaposlenja ne menjamo u ovom primeru.
-- Pri unosu naziv uvek preuzimamo iz Poslodavac, cak i ako je unet pogresan.
CREATE OR REPLACE TRIGGER tbi_zaposlenje_naziv
BEFORE INSERT ON Zaposlenje
FOR EACH ROW
BEGIN
    SELECT naziv INTO :NEW.nazivPoslodavca
      FROM Poslodavac
     WHERE mbPoslodavca = :NEW.mbPoslodavca
       FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20103, 'Poslodavac sa navedenim maticnim brojem ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbi_zaposlenje_naziv

-- Sprecava se izmena kopije
CREATE OR REPLACE TRIGGER tbu_zaposlenje_naziv
BEFORE UPDATE OF nazivPoslodavca ON Zaposlenje
FOR EACH ROW
BEGIN
    IF :NEW.nazivPoslodavca IS NULL OR :NEW.nazivPoslodavca <> :OLD.nazivPoslodavca THEN
        IF pkg_zaposlenje.g_kaskada = TRUE THEN
            NULL;
        ELSE
            RAISE_APPLICATION_ERROR(-20101, 'Naziv se menja u Poslodavac, a ne direktno u Zaposlenje.');
        END IF;
    END IF;
END;
/
SHOW ERRORS TRIGGER tbu_zaposlenje_naziv

-- Promena izvornog naziva prenosi se u sva zaposlenja tog poslodavca.
CREATE OR REPLACE TRIGGER tau_poslodavac_naziv
AFTER UPDATE OF naziv ON Poslodavac
FOR EACH ROW
DECLARE
    l_prethodna_kaskada BOOLEAN := pkg_zaposlenje.g_kaskada;
BEGIN
    IF :NEW.naziv <> :OLD.naziv THEN
        BEGIN
            pkg_zaposlenje.g_kaskada := TRUE;
            UPDATE Zaposlenje SET nazivPoslodavca = :NEW.naziv
             WHERE mbPoslodavca = :NEW.mbPoslodavca;
            pkg_zaposlenje.g_kaskada := l_prethodna_kaskada;
        EXCEPTION
            WHEN OTHERS THEN
                pkg_zaposlenje.g_kaskada := l_prethodna_kaskada;
                RAISE;
        END;
    END IF;
END;
/
SHOW ERRORS TRIGGER tau_poslodavac_naziv

SELECT t.trigger_name, t.status, o.status AS kompilacija
  FROM user_triggers t JOIN user_objects o
    ON o.object_name = t.trigger_name AND o.object_type = 'TRIGGER'
 WHERE t.trigger_name IN ('TBI_ZAPOSLENJE_NAZIV', 'TBU_ZAPOSLENJE_NAZIV', 'TAU_POSLODAVAC_NAZIV')
 ORDER BY t.trigger_name;

PROMPT === Posle denormalizacije: naziv citamo bez JOIN-a ===

COLUMN nazivPoslodavca FORMAT A30
SELECT JMBG, mbPoslodavca, pozicija, nazivPoslodavca
  FROM Zaposlenje ORDER BY JMBG;
