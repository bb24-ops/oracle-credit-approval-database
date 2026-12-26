SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM user_tables WHERE table_name='NACINOTPLATE';
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'NacinOtplate vec postoji. Ovu izmenu pokrecemo jednom.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM Odluka
     WHERE nacinOtplate IS NOT NULL
       AND nacinOtplate NOT IN ('Trajni nalog','Administrativna zabrana','Samostalna uplata');
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Postoji drugi naziv nacina otplate. Prvo dopuni mapiranje.');
    END IF;
END;
/

CREATE TABLE NacinOtplate (
    idNacinaOtplate NUMBER(10),
    nazivNacinaOtplate VARCHAR2(100 CHAR) NOT NULL,
    CONSTRAINT pk_nacin_otplate PRIMARY KEY (idNacinaOtplate),
    CONSTRAINT uq_nacin_otplate_naziv UNIQUE (nazivNacinaOtplate)
);

INSERT INTO NacinOtplate (idNacinaOtplate,nazivNacinaOtplate) VALUES (1,'Trajni nalog');
INSERT INTO NacinOtplate (idNacinaOtplate,nazivNacinaOtplate) VALUES (2,'Administrativna zabrana');
INSERT INTO NacinOtplate (idNacinaOtplate,nazivNacinaOtplate) VALUES (3,'Samostalna uplata');

ALTER TABLE Odluka ADD (idNacinaOtplate NUMBER(10));

-- Postojece tekstualne vrednosti pretvaramo u odgovarajuce sifre, bez promene nacina otplate.
UPDATE Odluka o SET idNacinaOtplate=(
    SELECT n.idNacinaOtplate FROM NacinOtplate n
     WHERE n.nazivNacinaOtplate=o.nacinOtplate
);

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM Odluka
     WHERE nacinOtplate IS NOT NULL AND idNacinaOtplate IS NULL;
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Nisu preneti svi nacini otplate. Stare kolone nisu uklonjene.');
    END IF;
END;
/

COMMIT;

ALTER TABLE Odluka ADD CONSTRAINT fk_odluka_nacin_otplate
    FOREIGN KEY (idNacinaOtplate) REFERENCES NacinOtplate (idNacinaOtplate);

ALTER TABLE Odluka DROP COLUMN nacinOtplate;
ALTER TABLE Odluka DROP COLUMN vrstaProizvoda;

-- Promena strukture moze da invalidira postojece trigere; kompajliramo ih posle svih izmena.
BEGIN
    FOR triger IN (
        SELECT trigger_name FROM user_triggers
         WHERE trigger_name IN ('TBI_ODLUKA_STATUS','TBU_ODLUKA_IDSTATUSA',
                                'TBU_ODLUKA_NAZIVSTATUSA','TAU_STATUS_NAZIV')
    ) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || triger.trigger_name || ' COMPILE';
    END LOOP;
END;
/

SELECT name,line,text FROM user_errors
WHERE name IN ('TBI_ODLUKA_STATUS','TBU_ODLUKA_IDSTATUSA','TBU_ODLUKA_NAZIVSTATUSA','TAU_STATUS_NAZIV') AND attribute='ERROR'
ORDER BY name,sequence;

SELECT t.trigger_name,t.status,o.status AS kompilacija
FROM user_triggers t JOIN user_objects o ON o.object_name=t.trigger_name AND o.object_type='TRIGGER'
WHERE t.trigger_name IN ('TBI_ODLUKA_STATUS','TBU_ODLUKA_IDSTATUSA','TBU_ODLUKA_NAZIVSTATUSA','TAU_STATUS_NAZIV')
ORDER BY t.trigger_name;

SELECT COUNT(*) AS broj_sacuvanih_odluka FROM Odluka;

SELECT idNacinaOtplate,nazivNacinaOtplate 
FROM NacinOtplate 
ORDER BY idNacinaOtplate;

COLUMN nazivNacinaOtplate FORMAT A28
SELECT o.brojOdluke,o.idStatusa,o.idNacinaOtplate,n.nazivNacinaOtplate
FROM Odluka o LEFT JOIN NacinOtplate n ON n.idNacinaOtplate=o.idNacinaOtplate
ORDER BY o.brojOdluke
FETCH FIRST 20 ROWS ONLY;
