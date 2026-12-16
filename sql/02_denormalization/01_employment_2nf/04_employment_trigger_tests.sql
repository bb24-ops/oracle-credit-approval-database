SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 180
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV', 'CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi konekciju BP3 Novi projekat / FREEPDB1.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM Zaposlenje
     WHERE JMBG = '0000000000003' AND mbPoslodavca = '88888881';
    IF l_broj <> 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Testno zaposlenje vec postoji. Proveri da prethodni test nije sacuvan.');
    END IF;
END;
/

COLUMN nazivPoslodavca FORMAT A35
COLUMN naziv_izvora FORMAT A35

PROMPT === TEST 1A: Bez INSERT trigera pogresan naziv ostaje sacuvan ===

-- ALTER TRIGGER potvrdjuje transakciju; zato test pocinjemo bez nesacuvanog rada.
ALTER TRIGGER tbi_zaposlenje_naziv DISABLE;

INSERT INTO Zaposlenje (JMBG, mbPoslodavca, pozicija, nazivPoslodavca)
VALUES ('0000000000003', '88888881', 'Testna pozicija', 'Pogresan naziv');

SELECT z.nazivPoslodavca, p.naziv AS naziv_izvora
  FROM Zaposlenje z JOIN Poslodavac p ON p.mbPoslodavca = z.mbPoslodavca
 WHERE z.JMBG = '0000000000003' AND z.mbPoslodavca = '88888881';

-- Ponistavamo pogresan unos PRE ponovnog ukljucivanja trigera.
ROLLBACK;
ALTER TRIGGER tbi_zaposlenje_naziv ENABLE;

PROMPT === TEST 1B: Sa INSERT trigerom isti unos dobija ispravan naziv ===

SAVEPOINT test_zaposlenje;

INSERT INTO Zaposlenje (JMBG, mbPoslodavca, pozicija, nazivPoslodavca)
VALUES ('0000000000003', '88888881', 'Testna pozicija', 'Pogresan naziv');

SELECT z.nazivPoslodavca, p.naziv AS naziv_izvora
  FROM Zaposlenje z JOIN Poslodavac p ON p.mbPoslodavca = z.mbPoslodavca
 WHERE z.JMBG = '0000000000003' AND z.mbPoslodavca = '88888881';

PROMPT === TEST 2: Promena izvora osvezava sva zaposlenja istog poslodavca ===

UPDATE Poslodavac SET naziv = 'Alfa IT - novi naziv' WHERE mbPoslodavca = '88888881';

-- Sva tri prikazana zaposlenja moraju imati novi naziv.
SELECT JMBG, mbPoslodavca, nazivPoslodavca
  FROM Zaposlenje WHERE mbPoslodavca = '88888881'
 ORDER BY JMBG;

PROMPT === TEST 3: Direktna promena kopije mora biti odbijena ===

BEGIN
    UPDATE Zaposlenje SET nazivPoslodavca = 'Nedozvoljena promena'
     WHERE JMBG = '0000000000003' AND mbPoslodavca = '88888881';
    RAISE_APPLICATION_ERROR(-20999, 'TEST NIJE PROSAO: promena je dozvoljena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20101 THEN
            DBMS_OUTPUT.PUT_LINE('TEST PROSAO: triger je odbio direktnu promenu nazivaPoslodavca.');
        ELSE
            RAISE;
        END IF;
END;
/

SELECT nazivPoslodavca FROM Zaposlenje
 WHERE JMBG = '0000000000003' AND mbPoslodavca = '88888881';

PROMPT === TEST 4: Spoljni kljuc sprecava brisanje koriscenog poslodavca ===

BEGIN
    DELETE FROM Poslodavac WHERE mbPoslodavca = '88888881';
    RAISE_APPLICATION_ERROR(-20999, 'TEST NIJE PROSAO: poslodavac je obrisan.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2292 THEN
            DBMS_OUTPUT.PUT_LINE('TEST PROSAO: spoljni kljuc je odbio brisanje poslodavca.');
        ELSE
            RAISE;
        END IF;
END;
/

ROLLBACK TO test_zaposlenje;

PROMPT === Vraceni su pocetni nazivi; testno zaposlenje je uklonjeno ===

SELECT JMBG, mbPoslodavca, nazivPoslodavca
  FROM Zaposlenje ORDER BY JMBG;
