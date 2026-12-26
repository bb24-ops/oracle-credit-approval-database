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
    SELECT COUNT(*) INTO l_broj FROM UgovorOKreditu WHERE brojUgovora=490001 OR brojOdluke=300079;
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20712,'Testni ugovor ili ugovor za odluku 300079 vec postoji.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM Odluka WHERE brojOdluke=300079 AND idStatusa IN (1,2);
    IF l_broj<>1 THEN
        RAISE_APPLICATION_ERROR(-20712,'Nedostaje odobrena testna odluka 300079.');
    END IF;
END;
/

COLUMN imePotpisnika FORMAT A20
COLUMN prezimePotpisnika FORMAT A25
COLUMN ime_izvora FORMAT A20
COLUMN prezime_izvora FORMAT A25

SAVEPOINT test_ugovor_potpisnik;

PROMPT === TEST 1: INSERT zamenjuje pogresno ime i prezime podacima potpisnika ===

INSERT INTO UgovorOKreditu
    (brojUgovora,datumZakljucenja,iznosKredita,idValute,rokMeseci,pocetakRokaOtplate,
     NKS,datumPocetkaUslovneNKS,EKSNaDanUgovora,brojOdluke,idMesta,idPotpisnika,idVrsteKredita,
     imePotpisnika,prezimePotpisnika)
SELECT 490001,o.datumOdluke+2,o.odobreniIznos,z.idValute,o.rokMeseci,DATE '2026-12-01',
       o.NKS,NULL,o.EKS,o.brojOdluke,o.idMesta,1,z.idVrsteKredita,'Pogresno ime','Pogresno prezime'
  FROM Odluka o JOIN ZahtevZaKredit z ON z.brojZahteva=o.brojZahteva
 WHERE o.brojOdluke=300079 AND o.idStatusa IN (1,2);

-- Ocekivanje: kopije odgovaraju potpisniku 1, pocetno Milan Jovanovic.
SELECT u.brojUgovora,u.imePotpisnika,u.prezimePotpisnika,p.ime AS ime_izvora,p.prezime AS prezime_izvora
  FROM UgovorOKreditu u JOIN OvlasceniPotpisnik p ON p.idPotpisnika=u.idPotpisnika
 WHERE u.brojUgovora=490001;

PROMPT === TEST 2: Promena idPotpisnika osvezava obe kopije ===

UPDATE UgovorOKreditu SET idPotpisnika=2 WHERE brojUgovora=490001;

-- Ocekivanje: kopije odgovaraju potpisniku 2, pocetno Jelena Nikolic.
SELECT u.brojUgovora,u.imePotpisnika,u.prezimePotpisnika,p.ime AS ime_izvora,p.prezime AS prezime_izvora
  FROM UgovorOKreditu u JOIN OvlasceniPotpisnik p ON p.idPotpisnika=u.idPotpisnika
 WHERE u.brojUgovora=490001;

PROMPT === TEST 3: Direktne promene kopiranog imena i prezimena se odbijaju ===

BEGIN
    UPDATE UgovorOKreditu SET imePotpisnika='Nedozvoljeno' WHERE brojUgovora=490001;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: direktna promena imena je dozvoljena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20701 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena imena je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

BEGIN
    UPDATE UgovorOKreditu SET prezimePotpisnika='Nedozvoljeno' WHERE brojUgovora=490001;
    RAISE_APPLICATION_ERROR(-20999,'TEST NIJE PROSAO: direktna promena prezimena je dozvoljena.');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE=-20701 THEN
            DBMS_OUTPUT.PUT_LINE('OCEKIVANO: direktna promena prezimena je odbijena.');
        ELSE RAISE;
        END IF;
END;
/

PROMPT === TEST 4: Promena izvornog imena i prezimena osvezava sve ugovore potpisnika ===

UPDATE OvlasceniPotpisnik SET ime='Jelena-Test',prezime='Nikolic-Test' WHERE idPotpisnika=2;

-- Ocekivanje: sve kopije potpisnika 2 su Jelena-Test Nikolic-Test.
SELECT u.brojUgovora,u.imePotpisnika,u.prezimePotpisnika,p.ime AS ime_izvora,p.prezime AS prezime_izvora
FROM UgovorOKreditu u JOIN OvlasceniPotpisnik p ON p.idPotpisnika=u.idPotpisnika
WHERE u.idPotpisnika=2 ORDER BY u.brojUgovora;

-- Ocekivanje: 0 neuskladjenih kopija u celoj tabeli.
SELECT COUNT(*) AS broj_neuskladjenih
FROM UgovorOKreditu u JOIN OvlasceniPotpisnik p ON p.idPotpisnika=u.idPotpisnika
WHERE u.imePotpisnika IS NULL OR u.prezimePotpisnika IS NULL OR u.imePotpisnika<>p.ime OR u.prezimePotpisnika<>p.prezime;

ROLLBACK TO test_ugovor_potpisnik;
