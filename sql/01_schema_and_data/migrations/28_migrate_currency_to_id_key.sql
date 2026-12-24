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


ALTER TABLE Valuta ADD (idValute NUMBER(10));

-- Postojece valute dobijaju jedinstvene ID-jeve; kod nas RSD=1, EUR=2.
MERGE INTO Valuta v
USING (
    SELECT oznakaValute,
           ROW_NUMBER() OVER (
               ORDER BY CASE oznakaValute WHEN 'RSD' THEN 0 WHEN 'EUR' THEN 1 ELSE 2 END,oznakaValute
           ) AS noviId
      FROM Valuta
) x
ON (v.oznakaValute=x.oznakaValute)
WHEN MATCHED THEN UPDATE SET v.idValute=x.noviId;
COMMIT;

ALTER TABLE Valuta MODIFY (idValute NOT NULL);
ALTER TABLE OpsteInformacije ADD (idValute NUMBER(10));

-- Veze prenosimo preko postojece oznake; ostali podaci se ne menjaju.
UPDATE OpsteInformacije o SET idValute=(
    SELECT v.idValute FROM Valuta v WHERE v.oznakaValute=o.oznakaValute
);
COMMIT;

ALTER TABLE OpsteInformacije MODIFY (idValute NOT NULL);
ALTER TABLE OpsteInformacije DROP CONSTRAINT fk_info_valuta;
ALTER TABLE Valuta DROP CONSTRAINT pk_valuta;
ALTER TABLE Valuta ADD CONSTRAINT pk_valuta PRIMARY KEY (idValute);
ALTER TABLE Valuta ADD CONSTRAINT uq_valuta_oznaka UNIQUE (oznakaValute);
ALTER TABLE Valuta MODIFY (oznakaValute NOT NULL);
ALTER TABLE OpsteInformacije ADD CONSTRAINT fk_info_valuta
FOREIGN KEY (idValute) REFERENCES Valuta (idValute);
ALTER TABLE OpsteInformacije DROP COLUMN oznakaValute;

-- Posle ALTER TABLE ponovo kompajliramo postojece trigere.
BEGIN
    FOR triger IN (SELECT trigger_name FROM user_triggers) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || triger.trigger_name || ' COMPILE';
    END LOOP;
END;
/

SELECT name,line,text FROM user_errors
WHERE type='TRIGGER' AND attribute='ERROR' 
ORDER BY name,sequence;

SELECT idValute,oznakaValute,nazivValute FROM Valuta ORDER BY idValute;
SELECT o.idInformacija,o.idValute,v.oznakaValute,v.nazivValute
FROM OpsteInformacije o JOIN Valuta v ON v.idValute=o.idValute
ORDER BY o.idInformacija;
