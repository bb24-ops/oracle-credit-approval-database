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
    SELECT COUNT(*) INTO l_broj FROM PlanOtplate WHERE idPlana=500001;
    IF l_broj<>1 THEN
        RAISE_APPLICATION_ERROR(-20811,'Prvo pripremi planove iz skripte 34.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM StavkaStanjaDuga WHERE idPlana=500001 AND rbStavkeDuga=99;
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20811,'Testna stavka (500001,99) vec postoji. Proveri prethodno testiranje.');
    END IF;
END;
/

COLUMN nazivVrsteDuga FORMAT A30
COLUMN naziv_izvora FORMAT A30

SAVEPOINT test_stanje_duga;

PROMPT === TEST 1: INSERT zamenjuje pogresan naziv nazivom iz sifarnika ===

INSERT INTO StavkaStanjaDuga (idPlana,rbStavkeDuga,iznosDuga,idVrsteDuga,nazivVrsteDuga) VALUES (500001,99,1500,2,'Pogresan naziv');

-- Ocekivanje: oba naziva su Redovna kamata.
SELECT s.idPlana,s.rbStavkeDuga,s.nazivVrsteDuga,v.nazivVrsteDuga AS naziv_izvora
FROM StavkaStanjaDuga s JOIN VrstaDuga v ON v.idVrsteDuga=s.idVrsteDuga
WHERE s.idPlana=500001 AND s.rbStavkeDuga=99;

PROMPT === TEST 2: Promena idVrsteDuga preuzima novi naziv ===

UPDATE StavkaStanjaDuga SET idVrsteDuga=1 WHERE idPlana=500001 AND rbStavkeDuga=99;

-- Ocekivanje: oba naziva su Glavnica.
SELECT s.idPlana,s.rbStavkeDuga,s.nazivVrsteDuga,v.nazivVrsteDuga AS naziv_izvora
FROM StavkaStanjaDuga s JOIN VrstaDuga v ON v.idVrsteDuga=s.idVrsteDuga
WHERE s.idPlana=500001 AND s.rbStavkeDuga=99;

PROMPT === TEST 3: Direktna promena kopiranog naziva mora biti odbijena ===

BEGIN
    UPDATE StavkaStanjaDuga SET nazivVrsteDuga='Nedozvoljeno'
     WHERE idPlana=500001 AND rbStavkeDuga=99;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: direktna promena naziva je dozvoljena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20801 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena kopiranog naziva je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

PROMPT === TEST 4: Promena izvornog naziva osvezava sve povezane stavke ===

UPDATE VrstaDuga SET nazivVrsteDuga='Glavnica - test' WHERE idVrsteDuga=1;

-- Ocekivanje: svi prikazani nazivi su Glavnica - test.
SELECT s.idPlana,s.rbStavkeDuga,s.nazivVrsteDuga,v.nazivVrsteDuga AS naziv_izvora
FROM StavkaStanjaDuga s JOIN VrstaDuga v ON v.idVrsteDuga=s.idVrsteDuga
WHERE s.idVrsteDuga=1 ORDER BY s.idPlana,s.rbStavkeDuga 
FETCH FIRST 10 ROWS ONLY;

-- Ocekivanje: 0 neuskladjenih naziva u celoj tabeli.
SELECT COUNT(*) AS broj_neuskladjenih
FROM StavkaStanjaDuga s JOIN VrstaDuga v ON v.idVrsteDuga=s.idVrsteDuga
WHERE s.nazivVrsteDuga IS NULL OR s.nazivVrsteDuga<>v.nazivVrsteDuga;

ROLLBACK TO test_stanje_duga;
