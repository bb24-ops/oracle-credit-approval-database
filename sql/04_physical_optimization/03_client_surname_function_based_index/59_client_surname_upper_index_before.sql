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


EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'KLIJENT',cascade => TRUE);

PROMPT === Obim podataka i broj klijenata sa trazenim prezimenom ===

SELECT COUNT(*) AS ukupno_klijenata, COUNT(CASE WHEN UPPER(prezime) = UPPER('jovanovic') THEN 1 END) AS izabrano_klijenata
FROM Klijent;

PROMPT === Plan PRE kreiranja indeksa ===

DELETE FROM PLAN_TABLE WHERE statement_id='BP3_PREZIME_PRE';

EXPLAIN PLAN SET STATEMENT_ID='BP3_PREZIME_PRE' FOR
SELECT COUNT(*) AS broj_klijenata
FROM Klijent
WHERE UPPER(prezime) = UPPER('jovanovic');

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'BP3_PREZIME_PRE','TYPICAL'));

PROMPT === Rezultat upita ===

SELECT COUNT(*) AS broj_klijenata
FROM Klijent
WHERE UPPER(prezime) = UPPER('jovanovic');

PROMPT === Merenje stvarnog trajanja 500 ponavljanja istog upita ===

DECLARE
    l_ponavljanja CONSTANT PLS_INTEGER := 500;
    l_broj PLS_INTEGER;
    l_zbir NUMBER := 0;
    l_pocetak NUMBER;
    l_trajanje NUMBER;
BEGIN
    -- Pet izvrsavanja pre merenja ublazava uticaj prvog ucitavanja u kes.
    FOR i IN 1..5 LOOP
        SELECT COUNT(*) INTO l_broj FROM Klijent
         WHERE UPPER(prezime)=UPPER('jovanovic');
    END LOOP;

    l_pocetak := DBMS_UTILITY.GET_TIME;
    FOR i IN 1..l_ponavljanja LOOP
        SELECT COUNT(*) INTO l_broj FROM Klijent
         WHERE UPPER(prezime)=UPPER('jovanovic');
        l_zbir := l_zbir+l_broj;
    END LOOP;
    l_trajanje := DBMS_UTILITY.GET_TIME-l_pocetak;

    DBMS_OUTPUT.PUT_LINE('Broj ponavljanja: ' || l_ponavljanja);
    DBMS_OUTPUT.PUT_LINE('Broj klijenata po upitu: ' || l_broj);
    DBMS_OUTPUT.PUT_LINE('Kontrolni zbir rezultata: ' || l_zbir);
    DBMS_OUTPUT.PUT_LINE('Ukupno izmereno vreme (ms): ' || l_trajanje*10);
END;
/
