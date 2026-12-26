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

ALTER TABLE OpsteInformacije ADD (minRokMeseci NUMBER(4),maxRokMeseci NUMBER(4));

-- Popunjavamo kopije i za vec unete opste informacije.
UPDATE OpsteInformacije o
   SET (minRokMeseci,maxRokMeseci) = (
       SELECT r.minRokMeseci,r.maxRokMeseci FROM RokOtplate r WHERE r.idRoka=o.idRoka
   );
COMMIT;

ALTER TABLE OpsteInformacije MODIFY (minRokMeseci NOT NULL,maxRokMeseci NOT NULL);






CREATE OR REPLACE PACKAGE pkg_info_rok AS
    g_kaskada BOOLEAN := FALSE;
END pkg_info_rok;
/
SHOW ERRORS PACKAGE pkg_info_rok

-- 1. INSERT preuzima oba kraja raspona iz izabranog roka otplate.
CREATE OR REPLACE TRIGGER tbi_info_rok
BEFORE INSERT ON OpsteInformacije
FOR EACH ROW
BEGIN
    SELECT minRokMeseci,maxRokMeseci INTO :NEW.minRokMeseci,:NEW.maxRokMeseci
      FROM RokOtplate WHERE idRoka=:NEW.idRoka FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20603,'Izabrani rok otplate ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbi_info_rok

-- 2. Promena idRoka osvezava minimalni i maksimalni rok.
CREATE OR REPLACE TRIGGER tbu_info_idroka
BEFORE UPDATE OF idRoka ON OpsteInformacije
FOR EACH ROW
BEGIN
    SELECT minRokMeseci,maxRokMeseci INTO :NEW.minRokMeseci,:NEW.maxRokMeseci
      FROM RokOtplate WHERE idRoka=:NEW.idRoka FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20603,'Novoizabrani rok otplate ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbu_info_idroka

-- 3. Rucnu promenu kopija odbijamo; novi idRoka i sistemsku kaskadu propustamo.
CREATE OR REPLACE TRIGGER tbu_info_kopije_roka
BEFORE UPDATE OF minRokMeseci,maxRokMeseci ON OpsteInformacije
FOR EACH ROW
BEGIN
    IF UPDATING('IDROKA') THEN
        NULL;
    ELSIF pkg_info_rok.g_kaskada=TRUE THEN
        NULL;
    ELSIF :NEW.minRokMeseci IS NULL OR :OLD.minRokMeseci IS NULL
       OR :NEW.maxRokMeseci IS NULL OR :OLD.maxRokMeseci IS NULL
       OR :NEW.minRokMeseci<>:OLD.minRokMeseci OR :NEW.maxRokMeseci<>:OLD.maxRokMeseci THEN
        RAISE_APPLICATION_ERROR(-20601,'Raspon menjamo u RokOtplate, ne direktno u OpsteInformacije.');
    END IF;
END;
/
SHOW ERRORS TRIGGER tbu_info_kopije_roka

-- 4. Izmena izvornog raspona prenosi se u sve opste informacije sa tim idRoka.
CREATE OR REPLACE TRIGGER tau_rok_info
AFTER UPDATE OF minRokMeseci,maxRokMeseci ON RokOtplate
FOR EACH ROW
DECLARE
    l_prethodna_kaskada BOOLEAN := pkg_info_rok.g_kaskada;
BEGIN
    IF :NEW.minRokMeseci<>:OLD.minRokMeseci OR :NEW.maxRokMeseci<>:OLD.maxRokMeseci THEN
        BEGIN
            pkg_info_rok.g_kaskada := TRUE;
            UPDATE OpsteInformacije SET minRokMeseci=:NEW.minRokMeseci,maxRokMeseci=:NEW.maxRokMeseci
             WHERE idRoka=:NEW.idRoka;
            pkg_info_rok.g_kaskada := l_prethodna_kaskada;
        EXCEPTION
            WHEN OTHERS THEN
                pkg_info_rok.g_kaskada := l_prethodna_kaskada;
                RAISE;
        END;
    END IF;
END;
/
SHOW ERRORS TRIGGER tau_rok_info

SELECT t.trigger_name,t.status,o.status AS kompilacija
FROM user_triggers t JOIN user_objects o ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
WHERE t.trigger_name IN ('TBI_INFO_ROK','TBU_INFO_IDROKA','TBU_INFO_KOPIJE_ROKA','TAU_ROK_INFO')
ORDER BY t.trigger_name;


PROMPT === Posle denormalizacije raspon roka citamo bez JOIN-a ===

SELECT idInformacija,idRoka,minRokMeseci,maxRokMeseci 
FROM OpsteInformacije 
ORDER BY idInformacija;
