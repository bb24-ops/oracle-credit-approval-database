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

COLUMN mesec FORMAT A8
COLUMN godina FORMAT A8
COLUMN broj_rata FORMAT 999999999
COLUMN ukupno_anuiteta FORMAT 9999999999990.00
COLUMN ukupno_glavnice FORMAT 9999999999990.00
COLUMN ukupno_kamate FORMAT 9999999999990.00


SELECT naplata_vreme_h.member_name AS mesec, broj_rata,ukupno_anuiteta,ukupno_glavnice,ukupno_kamate
FROM naplata_av HIERARCHIES (naplata_vreme_h)
WHERE naplata_vreme_h.level_name='MESEC' AND naplata_vreme_h.godina=2027 
ORDER BY naplata_vreme_h.member_name;


SELECT naplata_vreme_h.member_name AS godina, broj_rata,ukupno_anuiteta,ukupno_glavnice,ukupno_kamate
FROM naplata_av HIERARCHIES (naplata_vreme_h)
WHERE naplata_vreme_h.level_name='GODINA' AND naplata_vreme_h.godina=2027
ORDER BY naplata_vreme_h.member_name;


SELECT naplata_vreme_h.member_name AS mesec, broj_rata, ukupno_anuiteta, ukupno_glavnice, ukupno_kamate, ROUND(100 * ukupno_kamate / NULLIF(ukupno_anuiteta, 0),2) AS udeo_kamate_pct
FROM naplata_av HIERARCHIES (naplata_vreme_h)
WHERE naplata_vreme_h.level_name = 'MESEC' AND naplata_vreme_h.godina = 2027
ORDER BY ukupno_anuiteta DESC, naplata_vreme_h.member_name
FETCH FIRST 3 ROWS ONLY;