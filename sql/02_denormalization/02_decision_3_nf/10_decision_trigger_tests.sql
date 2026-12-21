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

COLUMN nazivStatusa FORMAT A43
COLUMN naziv_izvora FORMAT A43

PROMPT === TEST 1A: Bez INSERT trigera pogresan naziv ostaje sacuvan ===

ALTER TRIGGER tbi_odluka_status DISABLE;

INSERT INTO Odluka (brojOdluke,datumOdluke,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,idNacinaOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta,nazivStatusa)
VALUES (390001,DATE '2026-11-16',300000,36,7.5,8.5,9331.86,1,200081,1,1,1,1001,'Pogresan naziv');

SELECT o.brojOdluke,o.nazivStatusa,s.nazivStatusa AS naziv_izvora
FROM Odluka o JOIN KonacniStatus s ON s.idStatusa=o.idStatusa
WHERE o.brojOdluke=390001;

-- Ponistavamo unos pre ukljucivanja trigera
ROLLBACK;
ALTER TRIGGER tbi_odluka_status ENABLE;

PROMPT === TEST 1B: Sa INSERT trigerom isti unos dobija ispravan naziv ===

SAVEPOINT test_odluka_status;

INSERT INTO Odluka (brojOdluke,datumOdluke,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,idNacinaOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta,nazivStatusa)
VALUES (390001,DATE '2026-11-16',300000,36,7.5,8.5,9331.86,1,200081,1,1,1,1001,'Pogresan naziv');

SELECT o.brojOdluke,o.nazivStatusa,s.nazivStatusa AS naziv_izvora
FROM Odluka o JOIN KonacniStatus s ON s.idStatusa=o.idStatusa
WHERE o.brojOdluke=390001;

PROMPT === TEST 2: Promena idStatusa preuzima naziv novog statusa ===

-- Konacni status sa ID-em 2 je: Odobreno bez dodatnih uslova
UPDATE Odluka SET idStatusa=2 WHERE brojOdluke=390001;

SELECT o.brojOdluke,o.idStatusa,o.nazivStatusa,s.nazivStatusa AS naziv_izvora
FROM Odluka o JOIN KonacniStatus s ON s.idStatusa=o.idStatusa
WHERE o.brojOdluke=390001;

PROMPT === TEST 3: Direktna promena kopiranog naziva mora biti odbijena ===

BEGIN
    UPDATE Odluka SET nazivStatusa='Nedozvoljena promena' WHERE brojOdluke=390001;
    RAISE_APPLICATION_ERROR(-20999, 'TEST NIJE PROSAO: direktna promena je dozvoljena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20201 THEN
            DBMS_OUTPUT.PUT_LINE('TEST PROSAO: triger je odbio direktnu promenu kopije naziva.');
        ELSE
            RAISE;
        END IF;
END;
/

SELECT brojOdluke,idStatusa,nazivStatusa FROM Odluka WHERE brojOdluke=390001;

PROMPT === TEST 4: Promena izvornog naziva osvezava sve povezane odluke ===

UPDATE KonacniStatus SET nazivStatusa='Odobreno uz dodatnu dokumentaciju - test'
WHERE idStatusa=2;

SELECT brojOdluke,idStatusa,nazivStatusa
FROM Odluka 
WHERE idStatusa=2
ORDER BY brojOdluke DESC
FETCH FIRST 10 ROWS ONLY;

-- Ocekivanje: 0 neuskladjenih naziva za sve odluke ovog statusa.
SELECT COUNT(*) AS broj_neuskladjenih
FROM Odluka o JOIN KonacniStatus s ON s.idStatusa=o.idStatusa
WHERE o.idStatusa=2 AND o.nazivStatusa<>s.nazivStatusa;

ROLLBACK TO test_odluka_status;

PROMPT === Testna odluka je uklonjena, a izvorni nazivi su vraceni ===

SELECT COUNT(*) AS preostale_testne_odluke FROM Odluka WHERE brojOdluke=390001;
SELECT idStatusa,nazivStatusa FROM KonacniStatus ORDER BY idStatusa;
SELECT trigger_name,status FROM user_triggers
WHERE trigger_name IN ('TBI_ODLUKA_STATUS','TBU_ODLUKA_IDSTATUSA','TBU_ODLUKA_NAZIVSTATUSA','TAU_STATUS_NAZIV')
ORDER BY trigger_name;
