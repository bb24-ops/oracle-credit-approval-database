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

CREATE OR REPLACE PACKAGE pkg_primanja_poslednje AS
    g_kaskada BOOLEAN := FALSE;
END pkg_primanja_poslednje;
/
SHOW ERRORS PACKAGE pkg_primanja_poslednje

-- Novi podatak nema detalje; kopiju azurira samo odgovarajuca procedura.
CREATE OR REPLACE TRIGGER tbiu_primanje_poslednje
BEFORE INSERT OR UPDATE OF poslednjiNetoIznos ON PodatakOPrimanju
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.poslednjiNetoIznos := NULL;
    ELSIF pkg_primanja_poslednje.g_kaskada=TRUE THEN
        NULL;
    ELSE
        RAISE_APPLICATION_ERROR(-20961,'Poslednji neto iznos preuzima se iz MesecnoPrimanje. Direktna izmena nije dozvoljena.');
    END IF;
END;
/
SHOW ERRORS TRIGGER tbiu_primanje_poslednje

CREATE OR REPLACE PROCEDURE osvezi_poslednje_primanje (
    p_idPodatkaOPrimanju IN PodatakOPrimanju.idPodatkaOPrimanju%TYPE
) AS
    l_id PodatakOPrimanju.idPodatkaOPrimanju%TYPE;
    l_neto PodatakOPrimanju.poslednjiNetoIznos%TYPE;
    l_prethodna_kaskada BOOLEAN := pkg_primanja_poslednje.g_kaskada;
BEGIN
    SELECT idPodatkaOPrimanju INTO l_id FROM PodatakOPrimanju
     WHERE idPodatkaOPrimanju=p_idPodatkaOPrimanju FOR UPDATE;

    -- Biramo najnoviji period, a ne najveci iznos. NULL u najnovijem redu ostaje NULL.
    BEGIN
        SELECT netoIznos INTO l_neto FROM MesecnoPrimanje
         WHERE idPodatkaOPrimanju=p_idPodatkaOPrimanju
         ORDER BY godina DESC,mesec DESC FETCH FIRST 1 ROW ONLY;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            l_neto := NULL;
    END;

    BEGIN
        pkg_primanja_poslednje.g_kaskada := TRUE;
        UPDATE PodatakOPrimanju SET poslednjiNetoIznos=l_neto
         WHERE idPodatkaOPrimanju=p_idPodatkaOPrimanju;
        pkg_primanja_poslednje.g_kaskada := l_prethodna_kaskada;
    EXCEPTION
        WHEN OTHERS THEN
            pkg_primanja_poslednje.g_kaskada := l_prethodna_kaskada;
            RAISE;
    END;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20962,'Podatak o primanju za osvezavanje ne postoji.');
END;
/
SHOW ERRORS PROCEDURE osvezi_poslednje_primanje

-- Ista struktura kao u prvom primeru; cita detalje tek po zavrsetku SQL naredbe.
-- ID roditelja, godina i mesec se prema poslovnom pravilu ne menjaju nakon unosa.
CREATE OR REPLACE TRIGGER tc_mesecno_poslednje
FOR INSERT OR UPDATE OF netoIznos OR DELETE ON MesecnoPrimanje
COMPOUND TRIGGER
    TYPE t_id IS TABLE OF MesecnoPrimanje.idPodatkaOPrimanju%TYPE;
    g_id t_id := t_id();

    AFTER EACH ROW IS
    BEGIN
        g_id.EXTEND;
        IF DELETING THEN
            g_id(g_id.LAST) := :OLD.idPodatkaOPrimanju;
        ELSE
            g_id(g_id.LAST) := :NEW.idPodatkaOPrimanju;
        END IF;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
    BEGIN
        FOR i IN 1..g_id.COUNT LOOP
            osvezi_poslednje_primanje(g_id(i));
        END LOOP;
    END AFTER STATEMENT;
END tc_mesecno_poslednje;
/
SHOW ERRORS TRIGGER tc_mesecno_poslednje

SELECT name,type,line,text FROM user_errors
 WHERE name IN ('PKG_PRIMANJA_POSLEDNJE','OSVEZI_POSLEDNJE_PRIMANJE','TBIU_PRIMANJE_POSLEDNJE','TC_MESECNO_POSLEDNJE')
   AND attribute='ERROR' ORDER BY name,sequence;

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM user_objects
     WHERE object_name IN ('PKG_PRIMANJA_POSLEDNJE','OSVEZI_POSLEDNJE_PRIMANJE','TBIU_PRIMANJE_POSLEDNJE','TC_MESECNO_POSLEDNJE')
       AND object_type IN ('PACKAGE','PROCEDURE','TRIGGER') AND status='VALID';
    IF l_broj<>4 THEN
        RAISE_APPLICATION_ERROR(-20964,'Neki objekat druge optimizacije nije ispravno kompajliran. Pogledaj greske iznad.');
    END IF;
END;
/

PROMPT === Popunjavanje kopija za postojece podatke ===

BEGIN
    FOR p IN (SELECT idPodatkaOPrimanju FROM PodatakOPrimanju ORDER BY idPodatkaOPrimanju) LOOP
        osvezi_poslednje_primanje(p.idPodatkaOPrimanju);
    END LOOP;
END;
/
COMMIT;

PROMPT === Posle optimizacije citamo master bez pretrage mesecnih detalja ===

SELECT idPodatkaOPrimanju,prosecnaBrutoZarada,prosecnaNetoZarada,poslednjiNetoIznos
FROM PodatakOPrimanju 
ORDER BY idPodatkaOPrimanju 
FETCH FIRST 20 ROWS ONLY;
