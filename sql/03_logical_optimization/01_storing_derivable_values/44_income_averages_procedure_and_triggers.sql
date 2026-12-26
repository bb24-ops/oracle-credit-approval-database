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

CREATE OR REPLACE PACKAGE pkg_primanja_prosek AS
    g_kaskada BOOLEAN := FALSE;
END pkg_primanja_prosek;
/
SHOW ERRORS PACKAGE pkg_primanja_prosek

-- Novi roditelj nema mesecne detalje; proseke sme da menja samo nasa procedura.
CREATE OR REPLACE TRIGGER tbiu_primanje_proseci
BEFORE INSERT OR UPDATE OF prosecnaBrutoZarada,prosecnaNetoZarada ON PodatakOPrimanju
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.prosecnaBrutoZarada := NULL;
        :NEW.prosecnaNetoZarada := NULL;
    ELSIF pkg_primanja_prosek.g_kaskada=TRUE THEN
        NULL;
    ELSE
        RAISE_APPLICATION_ERROR(-20951,'Proseci su izvedene vrednosti. Menjaju se preko mesecnih primanja ili procedure.');
    END IF;
END;
/
SHOW ERRORS TRIGGER tbiu_primanje_proseci

CREATE OR REPLACE PROCEDURE osvezi_proseke_primanja (
    p_idPodatkaOPrimanju IN PodatakOPrimanju.idPodatkaOPrimanju%TYPE
) AS
    l_id PodatakOPrimanju.idPodatkaOPrimanju%TYPE;
    l_broj PLS_INTEGER;
    l_bruto_broj PLS_INTEGER;
    l_neto_broj PLS_INTEGER;
    l_prvi_mesec NUMBER;
    l_poslednji_mesec NUMBER;
    l_bruto PodatakOPrimanju.prosecnaBrutoZarada%TYPE;
    l_neto PodatakOPrimanju.prosecnaNetoZarada%TYPE;
    l_prethodna_kaskada BOOLEAN := pkg_primanja_prosek.g_kaskada;
BEGIN
    -- Zakljucavamo roditelja da se istovremeni obracuni istog podatka serijalizuju. - FOR UPDATE je tu da "zakljuca" konketno taj jedan red dok jedna transakcija radi
    SELECT idPodatkaOPrimanju INTO l_id FROM PodatakOPrimanju
     WHERE idPodatkaOPrimanju=p_idPodatkaOPrimanju FOR UPDATE;

    SELECT COUNT(*),COUNT(brutoIznos),COUNT(netoIznos),
           MIN(godina*12+mesec),MAX(godina*12+mesec),
           ROUND(AVG(brutoIznos),2),ROUND(AVG(netoIznos),2)
      INTO l_broj,l_bruto_broj,l_neto_broj,l_prvi_mesec,l_poslednji_mesec,l_bruto,l_neto
      FROM MesecnoPrimanje WHERE idPodatkaOPrimanju=p_idPodatkaOPrimanju;

    -- Za prosek tri meseca zahtevamo tacno tri potpuna, uzastopna mesecna zapisa.
    IF l_broj<>3 OR l_bruto_broj<>3 OR l_neto_broj<>3 OR l_poslednji_mesec-l_prvi_mesec<>2 THEN
        l_bruto := NULL;
        l_neto := NULL;
    END IF;

    BEGIN
        pkg_primanja_prosek.g_kaskada := TRUE;
        UPDATE PodatakOPrimanju SET prosecnaBrutoZarada=l_bruto,prosecnaNetoZarada=l_neto
         WHERE idPodatkaOPrimanju=p_idPodatkaOPrimanju;
        pkg_primanja_prosek.g_kaskada := l_prethodna_kaskada;
    EXCEPTION
        WHEN OTHERS THEN
            pkg_primanja_prosek.g_kaskada := l_prethodna_kaskada;
            RAISE;
    END;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20952,'Podatak o primanju za obracun ne postoji.');
END;
/
SHOW ERRORS PROCEDURE osvezi_proseke_primanja

-- Pamtimo pogodjene roditelje po redovima, a tabelu detalja citamo tek po zavrsetku naredbe.
-- Prema poslovnom pravilu ID roditelja, godina i mesec se ne menjaju nakon unosa.
CREATE OR REPLACE TRIGGER tc_mesecno_proseci
FOR INSERT OR UPDATE OF brutoIznos,netoIznos OR DELETE ON MesecnoPrimanje
COMPOUND TRIGGER
--Definisanje tipa liste pod nazivom t_id i svaki element te liste ima isti tip kao kolona idPodatakaOPrimanju
    TYPE t_id IS TABLE OF MesecnoPrimanje.idPodatkaOPrimanju%TYPE;
    --Pravimo promenjljivu g_id koja je lista ID-eva i inicijalizujemo je na praznu listu
    g_id t_id := t_id();
    
    -- IS - deo slozenog trigera koji se izvrsava posle svakog reda obuhacenog naredbom
    AFTER EACH ROW IS
    BEGIN
        --dodajemo prazno mesto pomocu EXTEND
        g_id.EXTEND;
        IF DELETING THEN
            --Red je obrisan, pa pamtimo kome je pripadao da bismo mu ponovo izračunali prosek.
            g_id(g_id.LAST) := :OLD.idPodatkaOPrimanju;
        ELSE
            --Pamtimo kome pripada novi red.
            g_id(g_id.LAST) := :NEW.idPodatkaOPrimanju;
        END IF;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
    BEGIN
        FOR i IN 1..g_id.COUNT LOOP
            osvezi_proseke_primanja(g_id(i));
        END LOOP;
    END AFTER STATEMENT;
END tc_mesecno_proseci;
/
SHOW ERRORS TRIGGER tc_mesecno_proseci

SELECT name,type,line,text FROM user_errors
 WHERE name IN ('PKG_PRIMANJA_PROSEK','OSVEZI_PROSEKE_PRIMANJA','TBIU_PRIMANJE_PROSECI','TC_MESECNO_PROSECI')
   AND attribute='ERROR' ORDER BY name,sequence;

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM user_objects
     WHERE object_name IN ('PKG_PRIMANJA_PROSEK','OSVEZI_PROSEKE_PRIMANJA','TBIU_PRIMANJE_PROSECI','TC_MESECNO_PROSECI')
       AND object_type IN ('PACKAGE','PROCEDURE','TRIGGER') AND status='VALID';
    IF l_broj<>4 THEN
        RAISE_APPLICATION_ERROR(-20954,'Neki objekat optimizacije nije ispravno kompajliran. Pogledaj greske iznad.');
    END IF;
END;
/

PROMPT === Inicijalni obracun za vec postojece podatke ===

BEGIN
    FOR p IN (SELECT idPodatkaOPrimanju FROM PodatakOPrimanju ORDER BY idPodatkaOPrimanju) LOOP
        osvezi_proseke_primanja(p.idPodatkaOPrimanju);
    END LOOP;
END;
/
COMMIT;

SELECT COUNT(*) AS ukupno,COUNT(prosecnaBrutoZarada) AS potpuni_proseci,COUNT(*)-COUNT(prosecnaBrutoZarada) AS bez_potpunog_perioda
FROM PodatakOPrimanju;

PROMPT === Posle optimizacije proseke citamo bez JOIN-a i AVG-a ===

SELECT idPodatkaOPrimanju,prosecnaBrutoZarada,prosecnaNetoZarada
FROM PodatakOPrimanju 
ORDER BY idPodatkaOPrimanju 
FETCH FIRST 20 ROWS ONLY;
