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

PROMPT === Dopuna originalne Klijent do 100000 redova ===

DECLARE
    l_cilj PLS_INTEGER := 100000;
    l_pocetno PLS_INTEGER;
    l_nedostaje PLS_INTEGER;
    l_broj PLS_INTEGER;
    l_mesto Mesto.idMesta%TYPE;
BEGIN
    SELECT COUNT(*) INTO l_pocetno FROM Klijent;
    IF l_pocetno>=l_cilj THEN
        DBMS_OUTPUT.PUT_LINE('Vec postoji ' || l_pocetno || ' klijenata. Nisu dodati novi redovi.');
    ELSE
        -- Prefiks 9900 rezervisan je za izmisljene testne identifikatore, ne prave JMBG-ove.
        SELECT COUNT(*) INTO l_broj FROM Klijent WHERE JMBG LIKE '9900%';
        IF l_broj<>0 THEN
            RAISE_APPLICATION_ERROR(-20987,'Testni prefiks 9900 je zauzet. Proveri podatke ili prvo pokreni 76.');
        END IF;
        SELECT MIN(idMesta) INTO l_mesto FROM Mesto;
        IF l_mesto IS NULL THEN
            RAISE_APPLICATION_ERROR(-20988,'Sifarnik Mesto mora da sadrzi bar jedno mesto.');
        END IF;
        l_nedostaje := l_cilj-l_pocetno;

        INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
        SELECT '9900'||TO_CHAR(g.n,'FM000000000'),
               CASE MOD(g.n,8)
                   WHEN 0 THEN 'Milan' WHEN 1 THEN 'Ana' WHEN 2 THEN 'Marko'
                   WHEN 3 THEN 'Jelena' WHEN 4 THEN 'Nikola' WHEN 5 THEN 'Milica'
                   WHEN 6 THEN 'Petar' ELSE 'Ivana' END,
               CASE MOD(g.n,4) WHEN 0 THEN 'Milan' WHEN 1 THEN 'Petar'
                   WHEN 2 THEN 'Dragan' ELSE 'Zoran' END,
               -- Svaki pedeseti klijent ima trazeno prezime, u razlicitim zapisima slova.
               CASE WHEN MOD(g.n,50)=0 THEN
                   CASE MOD(TRUNC(g.n/50),3) WHEN 0 THEN 'jovanovic'
                       WHEN 1 THEN 'Jovanovic' ELSE 'JOVANOVIC' END
               ELSE
                   CASE MOD(g.n,19)
                       WHEN 0 THEN 'Petrovic' WHEN 1 THEN 'Nikolic' WHEN 2 THEN 'Ilic'
                       WHEN 3 THEN 'Markovic' WHEN 4 THEN 'Pavlovic' WHEN 5 THEN 'Stojanovic'
                       WHEN 6 THEN 'Djordjevic' WHEN 7 THEN 'Jankovic' WHEN 8 THEN 'Popovic'
                       WHEN 9 THEN 'Simic' WHEN 10 THEN 'Lazic' WHEN 11 THEN 'Savic'
                       WHEN 12 THEN 'Stankovic' WHEN 13 THEN 'Todorovic' WHEN 14 THEN 'Vukovic'
                       WHEN 15 THEN 'Milenkovic' WHEN 16 THEN 'Milosevic' WHEN 17 THEN 'Ristic'
                       ELSE 'Djuric' END
               END,
               DATE '1970-01-01'+MOD(g.n*37,12000),
               CASE WHEN MOD(g.n,2)=0 THEN 'M' ELSE 'Z' END,
               'Testna ulica za indeks',TO_CHAR(MOD(g.n,200)+1),l_mesto
          FROM (SELECT LEVEL AS n FROM dual CONNECT BY LEVEL<=l_nedostaje) g;

        DBMS_OUTPUT.PUT_LINE('Dodato sinteticnih klijenata: ' || SQL%ROWCOUNT);
    END IF;
END;
/
COMMIT;

EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'KLIJENT',cascade => TRUE);

SELECT COUNT(*) AS ukupno_klijenata,COUNT(CASE WHEN JMBG LIKE '9900%' AND ulica='Testna ulica za indeks' THEN 1 END) AS testni_klijenti,COUNT(CASE WHEN UPPER(prezime)=UPPER('jovanovic') THEN 1 END) AS izabrano_klijenata
FROM Klijent;
