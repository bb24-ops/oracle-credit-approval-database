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

ALTER TABLE StavkaStanjaDuga ADD (nazivVrsteDuga VARCHAR2(100 CHAR));

-- Kopije popunjavamo i za ranije unete stavke stanja duga.
UPDATE StavkaStanjaDuga s SET nazivVrsteDuga=(
    SELECT v.nazivVrsteDuga FROM VrstaDuga v WHERE v.idVrsteDuga=s.idVrsteDuga
);
COMMIT;

ALTER TABLE StavkaStanjaDuga MODIFY (nazivVrsteDuga NOT NULL);

CREATE OR REPLACE PACKAGE pkg_stanje_duga AS
    g_kaskada BOOLEAN := FALSE;
END pkg_stanje_duga;
/
SHOW ERRORS PACKAGE pkg_stanje_duga

-- 1. INSERT preuzima naziv iz izabrane vrste duga.
CREATE OR REPLACE TRIGGER tbi_stanje_duga_naziv
BEFORE INSERT ON StavkaStanjaDuga
FOR EACH ROW
BEGIN
    SELECT nazivVrsteDuga INTO :NEW.nazivVrsteDuga
      FROM VrstaDuga WHERE idVrsteDuga=:NEW.idVrsteDuga FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20803,'Izabrana vrsta duga ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbi_stanje_duga_naziv

-- 2. Promena idVrsteDuga osvezava kopirani naziv.
CREATE OR REPLACE TRIGGER tbu_stanje_duga_vrsta
BEFORE UPDATE OF idVrsteDuga ON StavkaStanjaDuga
FOR EACH ROW
BEGIN
    SELECT nazivVrsteDuga INTO :NEW.nazivVrsteDuga
      FROM VrstaDuga WHERE idVrsteDuga=:NEW.idVrsteDuga FOR UPDATE;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20803,'Novoizabrana vrsta duga ne postoji.');
END;
/
SHOW ERRORS TRIGGER tbu_stanje_duga_vrsta

-- 3. Direktnu promenu kopije odbijamo; promenu sifre i sistemsku kaskadu propustamo.
CREATE OR REPLACE TRIGGER tbu_stanje_duga_naziv
BEFORE UPDATE OF nazivVrsteDuga ON StavkaStanjaDuga
FOR EACH ROW
BEGIN
    IF UPDATING('IDVRSTEDUGA') THEN
        NULL;
    ELSIF pkg_stanje_duga.g_kaskada=TRUE THEN
        NULL;
    ELSIF :NEW.nazivVrsteDuga IS NULL OR :OLD.nazivVrsteDuga IS NULL
       OR :NEW.nazivVrsteDuga<>:OLD.nazivVrsteDuga THEN
        RAISE_APPLICATION_ERROR(-20801,'Naziv menjamo u VrstaDuga, ne direktno u stavci stanja duga.');
    END IF;
END;
/
SHOW ERRORS TRIGGER tbu_stanje_duga_naziv

-- 4. Preimenovanje vrste duga prenosi se u sve povezane stavke.
CREATE OR REPLACE TRIGGER tau_vrsta_duga_naziv
AFTER UPDATE OF nazivVrsteDuga ON VrstaDuga
FOR EACH ROW
DECLARE
    l_prethodna_kaskada BOOLEAN := pkg_stanje_duga.g_kaskada;
BEGIN
    IF :NEW.nazivVrsteDuga<>:OLD.nazivVrsteDuga THEN
        BEGIN
            pkg_stanje_duga.g_kaskada := TRUE;
            UPDATE StavkaStanjaDuga SET nazivVrsteDuga=:NEW.nazivVrsteDuga
             WHERE idVrsteDuga=:NEW.idVrsteDuga;
            pkg_stanje_duga.g_kaskada := l_prethodna_kaskada;
        EXCEPTION
            WHEN OTHERS THEN
                pkg_stanje_duga.g_kaskada := l_prethodna_kaskada;
                RAISE;
        END;
    END IF;
END;
/
SHOW ERRORS TRIGGER tau_vrsta_duga_naziv

SELECT t.trigger_name,t.status,o.status AS kompilacija
  FROM user_triggers t JOIN user_objects o ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
 WHERE t.trigger_name IN ('TBI_STANJE_DUGA_NAZIV','TBU_STANJE_DUGA_VRSTA','TBU_STANJE_DUGA_NAZIV','TAU_VRSTA_DUGA_NAZIV')
 ORDER BY t.trigger_name;

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM user_triggers t JOIN user_objects o
      ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
     WHERE t.trigger_name IN ('TBI_STANJE_DUGA_NAZIV','TBU_STANJE_DUGA_VRSTA','TBU_STANJE_DUGA_NAZIV','TAU_VRSTA_DUGA_NAZIV')
       AND t.status='ENABLED' AND o.status='VALID';
    IF l_broj<>4 THEN
        RAISE_APPLICATION_ERROR(-20804,'Nisu ukljucena i ispravna sva cetiri trigera. Proveri greske iznad.');
    END IF;
END;
/

PROMPT === Posle denormalizacije naziv vrste duga citamo bez JOIN-a ===

COLUMN nazivVrsteDuga FORMAT A30
SELECT idPlana,rbStavkeDuga,iznosDuga,idVrsteDuga,nazivVrsteDuga
FROM StavkaStanjaDuga ORDER BY idPlana,rbStavkeDuga 
FETCH FIRST 20 ROWS ONLY;
