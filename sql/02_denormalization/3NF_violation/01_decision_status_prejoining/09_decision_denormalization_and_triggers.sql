SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

ALTER TABLE Odluka ADD (nazivStatusa VARCHAR2(150 CHAR));

-- Kopije za ranije unete odluke popunjavamo pre kreiranja zastitnog trigera.
UPDATE Odluka o
   SET nazivStatusa = (
       SELECT s.nazivStatusa FROM KonacniStatus s WHERE s.idStatusa=o.idStatusa
   );
COMMIT;

ALTER TABLE Odluka MODIFY (nazivStatusa NOT NULL);



CREATE OR REPLACE PACKAGE pkg_odluka_status AS
    g_kaskada BOOLEAN := FALSE;
END pkg_odluka_status;
/
SHOW ERRORS PACKAGE pkg_odluka_status

-- INSERT: prema sifri statusa preuzima naziv iz sifarnika.
CREATE OR REPLACE TRIGGER tbi_odluka_status
BEFORE INSERT ON Odluka
FOR EACH ROW
BEGIN
    SELECT nazivStatusa INTO :NEW.nazivStatusa
      FROM KonacniStatus WHERE idStatusa=:NEW.idStatusa
       FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20203, 'Izabrani konacni status ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbi_odluka_status

-- Promena sifre statusa automatski osvezava kopirani naziv.
CREATE OR REPLACE TRIGGER tbu_odluka_idstatusa
BEFORE UPDATE OF idStatusa ON Odluka
FOR EACH ROW
BEGIN
    SELECT nazivStatusa INTO :NEW.nazivStatusa
      FROM KonacniStatus WHERE idStatusa=:NEW.idStatusa
       FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20203, 'Novoizabrani konacni status ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbu_odluka_idstatusa

-- Rucna promena kopije je zabranjena. Promena sifre i sistemska kaskada su dozvoljene.
CREATE OR REPLACE TRIGGER tbu_odluka_nazivstatusa
BEFORE UPDATE OF nazivStatusa ON Odluka
FOR EACH ROW
BEGIN
    IF UPDATING('IDSTATUSA') THEN
        NULL;
    ELSIF pkg_odluka_status.g_kaskada=TRUE THEN
        NULL;
    ELSIF :NEW.nazivStatusa IS NULL OR :OLD.nazivStatusa IS NULL
       OR :NEW.nazivStatusa<>:OLD.nazivStatusa THEN
        RAISE_APPLICATION_ERROR(-20201, 'Naziv statusa menjamo u KonacniStatus, ne direktno u Odluka.');
    END IF;
END;
/
SHOW ERRORS TRIGGER tbu_odluka_nazivstatusa

-- Preimenovanje statusa prenosi se u sve odluke koje ga koriste.
CREATE OR REPLACE TRIGGER tau_status_naziv
AFTER UPDATE OF nazivStatusa ON KonacniStatus
FOR EACH ROW
DECLARE
    l_prethodna_kaskada BOOLEAN := pkg_odluka_status.g_kaskada;
BEGIN
    IF :NEW.nazivStatusa<>:OLD.nazivStatusa THEN
        BEGIN
            pkg_odluka_status.g_kaskada := TRUE;
            UPDATE Odluka SET nazivStatusa=:NEW.nazivStatusa
             WHERE idStatusa=:NEW.idStatusa;
            pkg_odluka_status.g_kaskada := l_prethodna_kaskada;
        EXCEPTION
            WHEN OTHERS THEN
                pkg_odluka_status.g_kaskada := l_prethodna_kaskada;
                RAISE;
        END;
    END IF;
END;
/
SHOW ERRORS TRIGGER tau_status_naziv

SELECT t.trigger_name,t.status,o.status AS kompilacija
  FROM user_triggers t JOIN user_objects o
    ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
 WHERE t.trigger_name IN ('TBI_ODLUKA_STATUS','TBU_ODLUKA_IDSTATUSA',
                         'TBU_ODLUKA_NAZIVSTATUSA','TAU_STATUS_NAZIV')
 ORDER BY t.trigger_name;

PROMPT === Posle denormalizacije: naziv citamo bez JOIN-a ===

COLUMN nazivStatusa FORMAT A40
SELECT brojOdluke,datumOdluke,odobreniIznos,idStatusa,nazivStatusa
FROM Odluka 
ORDER BY brojOdluke
FETCH FIRST 20 ROWS ONLY;
