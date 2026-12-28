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

PROMPT === TEST 1: Pogled rekonstruise sve podatke, oba broja razlika treba da budu 0 ===

SELECT 'PRE_MINUS_PUN' AS provera, COUNT(*) AS broj_razlika
FROM (SELECT * FROM Klijent_V_Pre MINUS SELECT * FROM Klijent_V_Pun)
UNION ALL
SELECT 'PUN_MINUS_PRE', COUNT(*)
FROM (SELECT * FROM Klijent_V_Pun MINUS SELECT * FROM Klijent_V_Pre);


PROMPT === TEST 2: Jedan INSERT kroz pogled popunjava obe tabele ===

SAVEPOINT test_vertikalno;

-- Testni primer 
INSERT INTO Klijent_V_Pun (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('9999999999901','Mina','Petar','Testovic',DATE '1995-05-12','Z','Testna ulica','12',1001);


SELECT * FROM Klijent_V_Pun WHERE JMBG='9999999999901';

PROMPT === TEST 3: Jedan UPDATE kroz pogled menja osnovne i detaljne podatke ===

UPDATE Klijent_V_Pun
SET ime='Milica',ulica='Nova testna ulica',broj='15'
WHERE JMBG='9999999999901';

SELECT JMBG,ime,prezime FROM Klijent_V_Osnovni WHERE JMBG='9999999999901';
SELECT JMBG,ulica,broj FROM Klijent_V_Detalji WHERE JMBG='9999999999901';

PROMPT === TEST 4: Jedan DELETE kroz pogled uklanja oba reda, ocekivanje 0 i 0 ===

DELETE FROM Klijent_V_Pun WHERE JMBG='9999999999901';

SELECT 'OSNOVNI' AS tabela, COUNT(*) AS broj_redova
FROM Klijent_V_Osnovni 
WHERE JMBG='9999999999901'
UNION ALL
SELECT 'DETALJI', COUNT(*) 
FROM Klijent_V_Detalji 
WHERE JMBG='9999999999901';

ROLLBACK TO test_vertikalno;
