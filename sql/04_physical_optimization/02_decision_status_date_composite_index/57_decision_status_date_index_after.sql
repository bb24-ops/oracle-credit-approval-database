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
    SELECT COUNT(*) INTO l_broj FROM user_indexes
     WHERE index_name='IX_ODLUKA_STATUS_DATUM' AND table_name='ODLUKA' AND status='VALID';
    IF l_broj<>1 THEN
        RAISE_APPLICATION_ERROR(-20974,'Prvo kreiraj indeks skriptom 56.');
    END IF;
END;
/

PROMPT === Plan POSLE kreiranja indeksa, isti upit bez hintova ===

DELETE FROM PLAN_TABLE WHERE statement_id='BP3_ODL_STATUS_POSLE';

EXPLAIN PLAN SET STATEMENT_ID='BP3_ODL_STATUS_POSLE' FOR
SELECT COUNT(*) AS broj_odbijenih_odluka
FROM Odluka
WHERE idStatusa = 3 AND datumOdluke >= DATE '2026-11-01' AND datumOdluke < DATE '2026-11-08';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY(NULL,'BP3_ODL_STATUS_POSLE','TYPICAL'));

PROMPT === Rezultat upita ostaje isti ===

SELECT COUNT(*) AS broj_odbijenih_odluka
FROM Odluka
WHERE idStatusa = 3 AND datumOdluke >= DATE '2026-11-01' AND datumOdluke < DATE '2026-11-08';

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
        SELECT COUNT(*) INTO l_broj FROM Odluka
         WHERE idStatusa=3 AND datumOdluke >= DATE '2026-11-01'
           AND datumOdluke < DATE '2026-11-08';
    END LOOP;

    l_pocetak := DBMS_UTILITY.GET_TIME;
    FOR i IN 1..l_ponavljanja LOOP
        SELECT COUNT(*) INTO l_broj FROM Odluka
         WHERE idStatusa=3 AND datumOdluke >= DATE '2026-11-01'
           AND datumOdluke < DATE '2026-11-08';
        l_zbir := l_zbir+l_broj;
    END LOOP;
    l_trajanje := DBMS_UTILITY.GET_TIME-l_pocetak;

    DBMS_OUTPUT.PUT_LINE('Broj ponavljanja: ' || l_ponavljanja);
    DBMS_OUTPUT.PUT_LINE('Broj odluka po upitu: ' || l_broj);
    DBMS_OUTPUT.PUT_LINE('Kontrolni zbir rezultata: ' || l_zbir);
    DBMS_OUTPUT.PUT_LINE('Ukupno izmereno vreme (ms): ' || l_trajanje*10);
END;
/
