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


SAVEPOINT test_info_rok;

PROMPT === TEST 1: INSERT zamenjuje pogresan raspon vrednostima iz sifarnika ===

INSERT INTO OpsteInformacije(idInformacija,kategorijaKorisnika,NKS,interkalarnaStopa,idVrsteKredita,idValute,idRoka,idIznosa,minRokMeseci,maxRokMeseci)
VALUES (990001,'Testni profil',8,8,1,1,1,1,99,100);

-- Ocekivanje: kopije su jednake izvoru, pocetno 6 i 36.
SELECT o.idInformacija,o.minRokMeseci,o.maxRokMeseci,r.minRokMeseci AS min_izvor,r.maxRokMeseci AS max_izvor
FROM OpsteInformacije o JOIN RokOtplate r ON r.idRoka=o.idRoka
WHERE o.idInformacija=990001;

PROMPT === TEST 2: Promena idRoka osvezava obe kopije ===

UPDATE OpsteInformacije SET idRoka=2 WHERE idInformacija=990001;

-- Ocekivanje: kopije su jednake izvoru, pocetno 6 i 60.
SELECT o.idInformacija,o.minRokMeseci,o.maxRokMeseci,r.minRokMeseci AS min_izvor,r.maxRokMeseci AS max_izvor
FROM OpsteInformacije o JOIN RokOtplate r ON r.idRoka=o.idRoka
WHERE o.idInformacija=990001;

PROMPT === TEST 3: Direktne promene minimalnog i maksimalnog roka se odbijaju ===

BEGIN
    UPDATE OpsteInformacije SET minRokMeseci=1 WHERE idInformacija=990001;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: direktna promena minimuma je dozvoljena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20601 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena minimalnog roka je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

BEGIN
    UPDATE OpsteInformacije SET maxRokMeseci=99 WHERE idInformacija=990001;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: direktna promena maksimuma je dozvoljena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20601 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena maksimalnog roka je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

PROMPT === TEST 4: Promena raspona u sifarniku osvezava sve povezane kopije ===

UPDATE RokOtplate SET minRokMeseci=12,maxRokMeseci=72 WHERE idRoka=2;

-- Ocekivanje: svi prikazani redovi imaju kopije 12 i 72, jednake izvoru.
SELECT o.idInformacija,o.minRokMeseci,o.maxRokMeseci,r.minRokMeseci AS min_izvor,r.maxRokMeseci AS max_izvor
FROM OpsteInformacije o JOIN RokOtplate r ON r.idRoka=o.idRoka
WHERE o.idRoka=2 
ORDER BY o.idInformacija;

-- Ocekivanje: 0 neuskladjenih redova u celoj tabeli.
SELECT COUNT(*) AS broj_neuskladjenih
FROM OpsteInformacije o JOIN RokOtplate r ON r.idRoka=o.idRoka
WHERE o.minRokMeseci IS NULL OR o.maxRokMeseci IS NULL OR o.minRokMeseci<>r.minRokMeseci OR o.maxRokMeseci<>r.maxRokMeseci;

ROLLBACK TO test_info_rok;

PROMPT === Testni red je uklonjen, rasponi su vraceni. ===
