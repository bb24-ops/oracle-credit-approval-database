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

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM user_tab_columns
     WHERE table_name='PODATAKOPRIMANJU' AND column_name IN ('PROSECNABRUTOZARADA','PROSECNANETOZARADA');
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20953,'Kolone proseka vec postoje');
    END IF;
END;
/

ALTER TABLE PodatakOPrimanju ADD (
    prosecnaBrutoZarada NUMBER(15,2),
    prosecnaNetoZarada NUMBER(15,2)
);

-- Promena strukture tabele može da označi zavisne trigere kao INVALID, pa ih ovaj blok ponovo kompajlira.
-- Nije neophodno, ali je dobra praksa kako bi se osigurali
BEGIN
    FOR triger IN (SELECT trigger_name FROM user_triggers) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || triger.trigger_name || ' COMPILE';
    END LOOP;
END;
/

PROMPT === Pre optimizacije proseke izracunavamo iz detalja ===

SELECT p.idPodatkaOPrimanju,
       CASE WHEN COUNT(m.idPodatkaOPrimanju)=3 AND COUNT(m.brutoIznos)=3 AND COUNT(m.netoIznos)=3
                  AND MAX(m.godina*12+m.mesec)-MIN(m.godina*12+m.mesec)=2
            THEN ROUND(AVG(m.brutoIznos),2) END AS prosecnaBruto,
       CASE WHEN COUNT(m.idPodatkaOPrimanju)=3 AND COUNT(m.brutoIznos)=3 AND COUNT(m.netoIznos)=3
                  AND MAX(m.godina*12+m.mesec)-MIN(m.godina*12+m.mesec)=2
            THEN ROUND(AVG(m.netoIznos),2) END AS prosecnaNeto
  FROM PodatakOPrimanju p LEFT JOIN MesecnoPrimanje m ON m.idPodatkaOPrimanju=p.idPodatkaOPrimanju
 GROUP BY p.idPodatkaOPrimanju 
 ORDER BY p.idPodatkaOPrimanju 
 FETCH FIRST 20 ROWS ONLY;
