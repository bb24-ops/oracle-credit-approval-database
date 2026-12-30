SET DEFINE OFF
SET LINESIZE 220
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat');
    END IF;
END;
/

COLUMN object_name FORMAT A25
COLUMN object_type FORMAT A22
COLUMN status FORMAT A10
COLUMN godina FORMAT A8
COLUMN ukupno_anuiteta FORMAT 9999999999990.00
COLUMN ukupno_glavnice FORMAT 9999999999990.00
COLUMN ukupno_kamate FORMAT 9999999999990.00

PROMPT === Svih pet objekata treba da ima status VALID ===

SELECT object_name,object_type,status
FROM user_objects
WHERE object_name IN ('V_NAPLATA_STAVKE','V_NAPLATA_PERIODI','NAPLATA_VREME_AD','NAPLATA_VREME_H','NAPLATA_AV')
ORDER BY object_type,object_name;

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM user_objects
    WHERE object_name IN ('V_NAPLATA_STAVKE','V_NAPLATA_PERIODI','NAPLATA_VREME_AD','NAPLATA_VREME_H','NAPLATA_AV') AND status='VALID';
    IF l_broj<>5 THEN
        RAISE_APPLICATION_ERROR(-20820,'Nisu ispravni svi objekti analitike.');
    END IF;
END;
/

PROMPT === Osnovni godisnji prikaz kroz analiticki pogled  ===

SELECT naplata_vreme_h.member_name AS godina, broj_rata,ukupno_anuiteta,ukupno_glavnice,ukupno_kamate
FROM naplata_av HIERARCHIES (naplata_vreme_h)
WHERE naplata_vreme_h.level_name='GODINA'
ORDER BY naplata_vreme_h.member_name;
