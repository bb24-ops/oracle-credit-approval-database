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
    SELECT COUNT(*) INTO l_broj FROM user_tab_columns WHERE table_name='PODATAKOPRIMANJU' AND column_name IN ('PROSECNABRUTOZARADA','PROSECNANETOZARADA');
    IF l_broj<>2 THEN
        RAISE_APPLICATION_ERROR(-20963,'Prethodna prosecna bruto i neto zarada nije dodata');
    END IF;

    SELECT COUNT(*) INTO l_broj FROM user_objects
    WHERE object_name IN ('PKG_PRIMANJA_PROSEK','OSVEZI_PROSEKE_PRIMANJA','TBIU_PRIMANJE_PROSECI','TC_MESECNO_PROSECI')
       AND object_type IN ('PACKAGE','PROCEDURE','TRIGGER') AND status='VALID';
    IF l_broj<>4 THEN
        RAISE_APPLICATION_ERROR(-20963,'Radi konzistentnosti podataka i kolona neophodno je pokrenuti ranije skripte');
    END IF;

    SELECT COUNT(*) INTO l_broj FROM user_triggers
    WHERE trigger_name IN ('TBIU_PRIMANJE_PROSECI','TC_MESECNO_PROSECI') AND status='ENABLED';
    IF l_broj<>2 THEN
        RAISE_APPLICATION_ERROR(-20963,'Trigeri ranijeg primera moraju biti ukljuceni.');
    END IF;

    SELECT COUNT(*) INTO l_broj FROM user_tab_columns
    WHERE table_name='PODATAKOPRIMANJU' AND column_name='POSLEDNJINETOIZNOS';
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20963,'Kolona poslednjiNetoIznos vec postoji.');
    END IF;
END;
/

ALTER TABLE PodatakOPrimanju ADD (poslednjiNetoIznos NUMBER(15,2));

BEGIN
    FOR p IN (SELECT object_name FROM user_objects
               WHERE object_name='OSVEZI_PROSEKE_PRIMANJA' AND object_type='PROCEDURE') LOOP
        EXECUTE IMMEDIATE 'ALTER PROCEDURE ' || p.object_name || ' COMPILE';
    END LOOP;
    FOR t IN (SELECT trigger_name FROM user_triggers) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || t.trigger_name || ' COMPILE';
    END LOOP;
END;
/

PROMPT === Pre optimizacije pronalazimo najnoviji mesec za svaki podatak ===

SELECT p.idPodatkaOPrimanju,
       (SELECT m.netoIznos FROM MesecnoPrimanje m
         WHERE m.idPodatkaOPrimanju=p.idPodatkaOPrimanju
           AND m.godina*12+m.mesec=(
               SELECT MAX(x.godina*12+x.mesec) FROM MesecnoPrimanje x
                WHERE x.idPodatkaOPrimanju=p.idPodatkaOPrimanju
           )) AS poslednjiNeto
FROM PodatakOPrimanju p 
ORDER BY p.idPodatkaOPrimanju 
FETCH FIRST 20 ROWS ONLY;
