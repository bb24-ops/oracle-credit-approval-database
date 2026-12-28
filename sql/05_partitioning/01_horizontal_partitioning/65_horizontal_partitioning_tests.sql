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

PROMPT === TEST 1: Obe tabele imaju iste redove, oba broja razlika treba da budu 0 ===

SELECT 'PRE_MINUS_PART' AS provera, COUNT(*) AS broj_razlika
FROM (SELECT * 
        FROM StavkaPlana_H_Pre 
        MINUS SELECT * 
        FROM StavkaPlana_H_Part)
UNION ALL
SELECT 'PART_MINUS_PRE', COUNT(*)
FROM (SELECT * 
        FROM StavkaPlana_H_Part 
        MINUS SELECT * 
        FROM StavkaPlana_H_Pre);

PROMPT === TEST 2: Isti rezultat izvestaja za 2027. godinu ===

SELECT 'OBICNA' AS tabela, COUNT(*) AS broj_stavki, SUM(anuitet) AS ukupno_anuiteta
FROM StavkaPlana_H_Pre
WHERE datumDospeca >= DATE '2027-01-01' AND datumDospeca < DATE '2028-01-01'
UNION ALL
SELECT 'PARTICIONISANA', COUNT(*), SUM(anuitet)
FROM StavkaPlana_H_Part
WHERE datumDospeca >= DATE '2027-01-01' AND datumDospeca < DATE '2028-01-01';
