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

PROMPT === Usaglaseni dodatni ugovori, planovi i stavke za test indeksa ===

DECLARE
    l_cilj PLS_INTEGER := 100000;
    l_ukupno PLS_INTEGER;
    l_broj PLS_INTEGER;
    l_dodato PLS_INTEGER := 0;
    l_ugovor UgovorOKreditu.brojUgovora%TYPE;
    l_plan PlanOtplate.idPlana%TYPE;
    l_potpisnik OvlasceniPotpisnik.idPotpisnika%TYPE;
    l_ime OvlasceniPotpisnik.ime%TYPE;
    l_prezime OvlasceniPotpisnik.prezime%TYPE;
    l_datum DATE;
    l_prva_rata DATE;
    l_stopa NUMBER;
    l_anuitet NUMBER;
    l_stanje NUMBER;
    l_kamata NUMBER;
    l_glavnica NUMBER;
    l_rata NUMBER;
BEGIN
    -- Stara verzija vezivala je sve dodatne planove za jedan ugovor.
    SELECT COUNT(*) INTO l_broj FROM PlanOtplate
     WHERE idPlana BETWEEN 900000001 AND 909999999
       AND brojUgovora NOT BETWEEN 700000001 AND 709999999;
    IF l_broj<>0 THEN
        RAISE_APPLICATION_ERROR(-20983,'Prvo ukloni stare testne planove novom skriptom 72, pa pokreni novu 71.');
    END IF;

    SELECT COUNT(*) INTO l_ukupno FROM StavkaPlana;
    IF l_ukupno>=l_cilj THEN
        DBMS_OUTPUT.PUT_LINE('Vec postoji ' || l_ukupno || ' stavki. Nisu dodati novi redovi.');
    ELSE
        SELECT COUNT(*) INTO l_broj FROM PlanOtplate
         WHERE idPlana BETWEEN 900000001 AND 909999999;
        SELECT l_broj+COUNT(*) INTO l_broj FROM UgovorOKreditu
         WHERE brojUgovora BETWEEN 700000001 AND 709999999;
        IF l_broj<>0 THEN
            RAISE_APPLICATION_ERROR(-20984,'Testni raspon je zauzet. Proveri stanje skriptom 77 ili ukloni test skriptom 72.');
        END IF;

        SELECT idPotpisnika,ime,prezime INTO l_potpisnik,l_ime,l_prezime
          FROM OvlasceniPotpisnik
         WHERE idPotpisnika=(SELECT MIN(idPotpisnika) FROM OvlasceniPotpisnik);

        FOR o IN (
            SELECT o.brojOdluke,o.datumOdluke,o.odobreniIznos,o.rokMeseci,o.NKS,o.EKS,
                   o.idMesta,z.idVrsteKredita,z.idValute
              FROM Odluka o JOIN ZahtevZaKredit z ON z.brojZahteva=o.brojZahteva
             WHERE o.brojOdluke BETWEEN 800000001 AND 809999999
               AND o.idStatusa IN (1,2) AND o.odobreniIznos>0
               AND o.rokMeseci>0 AND o.NKS>=0 AND o.EKS>=0
               AND NOT EXISTS (SELECT 1 FROM UgovorOKreditu u WHERE u.brojOdluke=o.brojOdluke)
             ORDER BY o.brojOdluke
        ) LOOP
            EXIT WHEN l_ukupno>=l_cilj;
            l_dodato := l_dodato+1;
            l_ugovor := 700000000+l_dodato;
            l_plan := 900000000+l_dodato;
            l_datum := o.datumOdluke+2;
            l_prva_rata := ADD_MONTHS(TRUNC(l_datum,'MM'),1);
            l_stopa := o.NKS/1200;
            l_stanje := o.odobreniIznos;
            IF l_stopa=0 THEN
                l_anuitet := ROUND(o.odobreniIznos/o.rokMeseci,2);
            ELSE
                l_anuitet := ROUND(o.odobreniIznos*l_stopa/(1-POWER(1+l_stopa,-o.rokMeseci)),2);
            END IF;

            -- Svaki dodatni plan ima svoj ugovor, a svaki ugovor svoju odobrenu testnu odluku.
            INSERT INTO UgovorOKreditu
                (brojUgovora,datumZakljucenja,iznosKredita,idValute,rokMeseci,pocetakRokaOtplate,
                 NKS,datumPocetkaUslovneNKS,EKSNaDanUgovora,brojOdluke,idMesta,idPotpisnika,
                 idVrsteKredita,imePotpisnika,prezimePotpisnika)
            VALUES (l_ugovor,l_datum,o.odobreniIznos,o.idValute,o.rokMeseci,l_prva_rata,
                    o.NKS,NULL,o.EKS,o.brojOdluke,o.idMesta,l_potpisnik,o.idVrsteKredita,l_ime,l_prezime);

            INSERT INTO PlanOtplate
                (idPlana,datumIzradePlana,iznosKreditaUPlanu,brojRataCelogKredita,
                 anuitet,NKS,EKS,trajanjeVazenjaMeseci,brojUgovora,idPotpisnika,idValute)
            VALUES (l_plan,l_datum,o.odobreniIznos,o.rokMeseci,l_anuitet,o.NKS,o.EKS,
                    o.rokMeseci,l_ugovor,l_potpisnik,o.idValute);

            INSERT INTO StavkaPlana
                (idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,
                 deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,
                 netoNovcaniTok,diskontovaniNetoTok)
            VALUES (l_plan,0,l_datum,o.odobreniIznos,0,0,0,0,0,o.odobreniIznos,0,
                    'BP3_INDEKS_TEST',-o.odobreniIznos,-o.odobreniIznos);

            -- Isti ilustrativni obracun kao u 34; datumi i iznosi poticu iz konkretnog ugovora.
            FOR l_period IN 1..o.rokMeseci LOOP
                l_kamata := ROUND(l_stanje*l_stopa,2);
                IF l_period=o.rokMeseci THEN
                    l_glavnica := l_stanje;
                ELSE
                    l_glavnica := LEAST(l_stanje,ROUND(l_anuitet-l_kamata,2));
                END IF;
                l_rata := l_glavnica+l_kamata;
                l_stanje := l_stanje-l_glavnica;
                INSERT INTO StavkaPlana
                    (idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,
                     deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,
                     netoNovcaniTok,diskontovaniNetoTok)
                VALUES (l_plan,l_period,ADD_MONTHS(l_prva_rata,l_period-1),0,0,l_rata,
                        l_glavnica,l_kamata,0,l_stanje,0,'BP3_INDEKS_TEST',
                        l_rata,ROUND(l_rata/POWER(1+l_stopa,l_period),2));
            END LOOP;

            INSERT INTO StavkaStanjaDuga (idPlana,rbStavkeDuga,iznosDuga,idVrsteDuga)
            VALUES (l_plan,1,o.odobreniIznos,1);
            l_ukupno := l_ukupno+o.rokMeseci+1;
        END LOOP;
        IF l_ukupno<l_cilj THEN
            RAISE_APPLICATION_ERROR(-20989,'Nema dovoljno slobodnih odobrenih testnih odluka. Prvo pripremi odluke skriptom 73.');
        END IF;
        DBMS_OUTPUT.PUT_LINE('Dodato ugovora i planova: ' || l_dodato);
    END IF;
END;
/
COMMIT;

EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'UGOVOROKREDITU',cascade => TRUE);
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'PLANOTPLATE',cascade => TRUE);
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'STAVKAPLANA',cascade => TRUE);
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'STAVKASTANJADUGA',cascade => TRUE);

SELECT COUNT(*) AS ukupno_stavki,
       COUNT(CASE WHEN opis='BP3_INDEKS_TEST'
                   AND idPlana BETWEEN 900000001 AND 909999999 THEN 1 END) AS testne_stavke,
       COUNT(CASE WHEN datumDospeca >= DATE '2027-01-01'
                   AND datumDospeca < DATE '2027-02-01' THEN 1 END) AS stavke_za_januar
FROM StavkaPlana;
