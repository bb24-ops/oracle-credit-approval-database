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

PROMPT === Dopuna originalne Odluka do 100000 redova ===

DECLARE
    l_cilj PLS_INTEGER := 100000;
    l_pocetno PLS_INTEGER;
    l_nedostaje PLS_INTEGER;
    l_serije PLS_INTEGER;
    l_broj PLS_INTEGER;
    l_pomeraj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_pocetno FROM Odluka;
    IF l_pocetno>=l_cilj THEN
        DBMS_OUTPUT.PUT_LINE('Vec postoji ' || l_pocetno || ' odluka. Nisu dodati novi redovi.');
    ELSE
        -- Ovaj raspon brojeva odluka rezervisan je samo za ovaj test.
        SELECT COUNT(*) INTO l_broj FROM Odluka
         WHERE brojOdluke BETWEEN 800000001 AND 809999999;
        IF l_broj<>0 THEN
            RAISE_APPLICATION_ERROR(-20985,'Testni raspon odluka je zauzet. Proveri podatke ili prvo pokreni 74.');
        END IF;

        SELECT COUNT(*) INTO l_broj FROM Odluka WHERE brojOdluke BETWEEN 300001 AND 300080;
        IF l_broj<>80 THEN
            RAISE_APPLICATION_ERROR(-20986,'Nedostaje 80 pocetnih odluka iz skripte 08.');
        END IF;

        l_nedostaje := l_cilj-l_pocetno;
        l_serije := CEIL(l_nedostaje/80);
        FOR i IN 1..l_serije LOOP
            l_pomeraj := MOD(i-1,36);

            -- Sinteticne odluke rasporedjujemo kroz 36 meseci, uz postojece ispravne FK.
            INSERT INTO Odluka
                (brojOdluke,datumOdluke,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,
                 idNacinaOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta,nazivStatusa)
            SELECT 800000000+(i-1)*80+(o.brojOdluke-300000),
                   ADD_MONTHS(o.datumOdluke,l_pomeraj),o.odobreniIznos,o.rokMeseci,
                   o.NKS,o.EKS,o.mesecnaRata,o.idNacinaOtplate,o.brojZahteva,
                   o.idAnaliticara,o.idPredsednika,o.idStatusa,o.idMesta,s.nazivStatusa
              FROM Odluka o JOIN KonacniStatus s ON s.idStatusa=o.idStatusa
             WHERE o.brojOdluke BETWEEN 300001 AND 300080
               AND (i-1)*80+(o.brojOdluke-300000)<=l_nedostaje;
        END LOOP;
        DBMS_OUTPUT.PUT_LINE('Dodato sinteticnih odluka: ' || l_nedostaje);
    END IF;
END;
/
COMMIT;

EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'ODLUKA',cascade => TRUE);

SELECT COUNT(*) AS ukupno_odluka,COUNT(CASE WHEN brojOdluke BETWEEN 800000001 AND 809999999 THEN 1 END) AS testne_odluke,
       COUNT(CASE WHEN idStatusa=3 AND datumOdluke >= DATE '2026-11-01'
                   AND datumOdluke < DATE '2026-11-08' THEN 1 END) AS izabrano_odluka
FROM Odluka;
