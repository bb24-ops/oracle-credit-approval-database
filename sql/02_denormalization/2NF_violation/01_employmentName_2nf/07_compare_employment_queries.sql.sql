SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

COLUMN pozicija FORMAT A28
COLUMN nazivPoslodavca FORMAT A35

PROMPT === Sa JOIN-om: naziv citamo iz Poslodavac ===

SELECT z.JMBG,z.mbPoslodavca,z.pozicija,p.naziv AS nazivPoslodavca
FROM Zaposlenje z 
JOIN Poslodavac p ON p.mbPoslodavca=z.mbPoslodavca
ORDER BY z.JMBG,z.mbPoslodavca;

PROMPT === Bez JOIN-a: isti rezultat citamo iz kopije u Zaposlenje ===

SELECT JMBG,mbPoslodavca,pozicija,nazivPoslodavca
FROM Zaposlenje
ORDER BY JMBG,mbPoslodavca;

-- Ocekivanje: 0; svi kopirani nazivi moraju odgovarati izvornim nazivima.
SELECT COUNT(*) AS broj_neuskladjenih
FROM Zaposlenje z LEFT JOIN Poslodavac p ON p.mbPoslodavca=z.mbPoslodavca
WHERE p.mbPoslodavca IS NULL OR z.nazivPoslodavca IS NULL OR z.nazivPoslodavca<>p.naziv;
