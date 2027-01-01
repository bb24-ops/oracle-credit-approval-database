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

PROMPT === Izmene posle redovno placenih rata, bez kasnjenja i dodatnih naknada ===

DECLARE
    PROCEDURE dodaj_verziju(
        p_izvorni_plan IN NUMBER,
        p_novi_plan IN NUMBER,
        p_placeno_rata IN NUMBER,
        p_preostalo_rata IN NUMBER
    ) IS
        l_izvor PlanOtplate%ROWTYPE;
        l_poslednje_dospece StavkaPlana.datumDospeca%TYPE;
        l_datum_izrade DATE;
        l_ukupno_rata PLS_INTEGER;
        l_broj PLS_INTEGER;
        l_postojeci_ugovor PlanOtplate.brojUgovora%TYPE;
        l_stopa NUMBER;
        l_anuitet NUMBER(15,2);
        l_stanje NUMBER(15,2);
        l_kamata NUMBER(15,2);
        l_glavnica NUMBER(15,2);
        l_rata NUMBER(15,2);
    BEGIN
        SELECT * INTO l_izvor FROM PlanOtplate WHERE idPlana=p_izvorni_plan;
        IF p_placeno_rata<1 OR p_placeno_rata>=l_izvor.brojRataCelogKredita
           OR p_preostalo_rata<1 THEN
            RAISE_APPLICATION_ERROR(-20825,'Proveri broj placenih i preostalih rata.');
        END IF;

        SELECT COUNT(*) INTO l_broj FROM StavkaPlana
         WHERE idPlana=p_izvorni_plan AND period BETWEEN 0 AND p_placeno_rata;
        IF l_broj<>p_placeno_rata+1 THEN
            RAISE_APPLICATION_ERROR(-20825,'Izvornom planu nedostaju ranije stavke.');
        END IF;

        -- Pretpostavka testa: ove rate su placene tacno po izvornom rasporedu.
        SELECT datumDospeca,stanjeKredita INTO l_poslednje_dospece,l_stanje
          FROM StavkaPlana WHERE idPlana=p_izvorni_plan AND period=p_placeno_rata;
        l_datum_izrade:=l_poslednje_dospece+1;
        l_ukupno_rata:=p_placeno_rata+p_preostalo_rata;
        IF l_stanje<=0 OR l_datum_izrade<=l_izvor.datumIzradePlana THEN
            RAISE_APPLICATION_ERROR(-20825,'Nema preostale glavnice ili datum izmene nije posle izvornog plana.');
        END IF;

        SELECT COUNT(*) INTO l_broj FROM StavkaStanjaDuga WHERE idPlana=p_novi_plan;
        IF l_broj>0 THEN
            RAISE_APPLICATION_ERROR(-20824,'Testni plan ima stavke stanja duga; proveri podatke pre zamene.');
        END IF;

        l_stopa:=l_izvor.NKS/1200;

        -- Novi anuitet racunamo samo za PREOSTALU glavnicu i buduce rate.
        IF l_stopa=0 THEN
            l_anuitet:=ROUND(l_stanje/p_preostalo_rata,2);
        ELSE
            l_anuitet:=ROUND(l_stanje*l_stopa/(1-POWER(1+l_stopa,-p_preostalo_rata)),2);
        END IF;

        SELECT COUNT(*) INTO l_broj FROM PlanOtplate WHERE idPlana=p_novi_plan;
        IF l_broj>0 THEN
            SELECT brojUgovora INTO l_postojeci_ugovor FROM PlanOtplate WHERE idPlana=p_novi_plan;
            IF l_postojeci_ugovor<>l_izvor.brojUgovora THEN
                RAISE_APPLICATION_ERROR(-20823,'ID novog plana vec pripada drugom ugovoru.');
            END IF;
            -- Ispravlja i verzije koje su vec dodate prethodnom skriptom 91.
            -- Iznos u zaglavlju je pocetni iznos CELOG kredita; l_stanje je preostala glavnica.
            UPDATE PlanOtplate
               SET datumIzradePlana=l_datum_izrade,
                   iznosKreditaUPlanu=l_izvor.iznosKreditaUPlanu,
                   brojRataCelogKredita=l_ukupno_rata,anuitet=l_anuitet,
                   NKS=l_izvor.NKS,EKS=l_izvor.EKS,trajanjeVazenjaMeseci=l_ukupno_rata,
                   idPotpisnika=l_izvor.idPotpisnika,idValute=l_izvor.idValute
             WHERE idPlana=p_novi_plan;
            DELETE FROM StavkaPlana WHERE idPlana=p_novi_plan;
        ELSE
            INSERT INTO PlanOtplate
                (idPlana,datumIzradePlana,iznosKreditaUPlanu,brojRataCelogKredita,anuitet,
                 NKS,EKS,trajanjeVazenjaMeseci,brojUgovora,idPotpisnika,idValute)
            VALUES (p_novi_plan,l_datum_izrade,
                    l_izvor.iznosKreditaUPlanu,l_ukupno_rata,l_anuitet,
                    l_izvor.NKS,l_izvor.EKS,l_ukupno_rata,l_izvor.brojUgovora,
                    l_izvor.idPotpisnika,l_izvor.idValute);
        END IF;

        -- Nova verzija je ceo raspored: period 0 i placene rate ostaju neizmenjeni.
        INSERT INTO StavkaPlana
            (idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,
             deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,
             netoNovcaniTok,diskontovaniNetoTok)
        SELECT p_novi_plan,s.period,s.datumDospeca,
               s.planiranaIsplataKredita,s.drugeIsplate,s.anuitet,s.deoGlavnice,
               s.deoKamate,s.drugeUplate,s.stanjeKredita,s.tokDepozita,s.opis,
               s.netoNovcaniTok,s.diskontovaniNetoTok
          FROM StavkaPlana s WHERE s.idPlana=p_izvorni_plan AND s.period<=p_placeno_rata;

        FOR l_buduca IN 1..p_preostalo_rata LOOP
            l_kamata:=ROUND(l_stanje*l_stopa,2);
            -- Poslednja rata zatvara glavnicu do nule, uz zaokruzivanje na dve decimale.
            IF l_buduca=p_preostalo_rata THEN
                l_glavnica:=l_stanje;
            ELSE
                l_glavnica:=LEAST(l_stanje,ROUND(l_anuitet-l_kamata,2));
            END IF;
            l_rata:=l_glavnica+l_kamata;
            l_stanje:=l_stanje-l_glavnica;

            INSERT INTO StavkaPlana
                (idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,
                 deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,
                 netoNovcaniTok,diskontovaniNetoTok)
            VALUES (p_novi_plan,p_placeno_rata+l_buduca,
                    ADD_MONTHS(l_poslednje_dospece,l_buduca),0,0,l_rata,
                    l_glavnica,l_kamata,0,l_stanje,0,'Buduca rata po izmenjenom roku',
                    l_rata,ROUND(l_rata/POWER(1+l_stopa,p_placeno_rata+l_buduca),2));
        END LOOP;

        DBMS_OUTPUT.PUT_LINE('Plan '||p_novi_plan||': '||p_placeno_rata||' placenih + '
            ||p_preostalo_rata||' buducih rata, novi anuitet '||l_anuitet||'.');
    END;
BEGIN
    dodaj_verziju(500003,510003,12,36);
    -- Druga izmena polazi od 510003, nakon jos 12 rata: ukupno 24 placene.
    dodaj_verziju(510003,520003,24,18);
    dodaj_verziju(500004,510004,6,12);
    dodaj_verziju(500005,510005,12,18);

    -- U ovom primeru ugovor cuva trenutno dogovoreni rok; prethodni planovi ostaju istorija.
    UPDATE UgovorOKreditu u
       SET (rokMeseci,pocetakRokaOtplate)=(
           SELECT p.brojRataCelogKredita,s.datumDospeca
             FROM PlanOtplate p JOIN StavkaPlana s ON s.idPlana=p.idPlana AND s.period=1
            WHERE p.brojUgovora=u.brojUgovora
              AND NOT EXISTS (
                  SELECT 1 FROM PlanOtplate noviji
                   WHERE noviji.brojUgovora=p.brojUgovora
                     AND (noviji.datumIzradePlana>p.datumIzradePlana
                          OR (noviji.datumIzradePlana=p.datumIzradePlana
                              AND noviji.idPlana>p.idPlana))
              )
       )
     WHERE u.brojUgovora IN (400003,400004,400005);
END;
/

COMMIT;

COLUMN datum_izrade FORMAT A14
COLUMN prvo_dospece FORMAT A14
COLUMN izabrani_plan FORMAT A14
COLUMN prikaz FORMAT A22
COLUMN valuta FORMAT A8
COLUMN ukupno_anuiteta FORMAT 9999999990.00

PROMPT === Ceo raspored: ranije rate plus ponovo obracunata buduca otplata ===

SELECT p.brojUgovora,p.idPlana,TO_CHAR(p.datumIzradePlana,'DD.MM.YYYY') AS datum_izrade,
       p.iznosKreditaUPlanu AS prvobitni_iznos,p.brojRataCelogKredita AS ukupno_rata,
       p.NKS,p.anuitet AS novi_anuitet,
       (SELECT COUNT(*) FROM StavkaPlana s WHERE s.idPlana=p.idPlana AND s.period>0
          AND s.datumDospeca<p.datumIzradePlana) AS ranije_rate,
       (SELECT MAX(s.stanjeKredita) FROM StavkaPlana s WHERE s.idPlana=p.idPlana
          AND s.period=(SELECT MAX(x.period) FROM StavkaPlana x WHERE x.idPlana=p.idPlana
                        AND x.datumDospeca<=p.datumIzradePlana)) AS glavnica_pri_izmeni,
       CASE WHEN NOT EXISTS (
           SELECT 1 FROM PlanOtplate noviji
            WHERE noviji.brojUgovora=p.brojUgovora
              AND (noviji.datumIzradePlana>p.datumIzradePlana
                   OR (noviji.datumIzradePlana=p.datumIzradePlana AND noviji.idPlana>p.idPlana))
       ) THEN 'DA' ELSE 'NE' END AS izabrani_plan
  FROM PlanOtplate p
 WHERE p.brojUgovora IN (400003,400004,400005)
 ORDER BY p.brojUgovora,p.datumIzradePlana,p.idPlana;

PROMPT === Prelazi na novi anuitet: posle 12. i posle 24. rate ===

SELECT p.brojUgovora,p.idPlana,s.period,s.datumDospeca,
       s.anuitet,s.deoGlavnice,s.deoKamate,s.stanjeKredita
  FROM PlanOtplate p JOIN StavkaPlana s ON s.idPlana=p.idPlana
 WHERE p.brojUgovora=400003
   AND (s.period BETWEEN 11 AND 14 OR s.period BETWEEN 23 AND 26)
 ORDER BY p.datumIzradePlana,p.idPlana,s.period;

PROMPT === Efekat NOT EXISTS: januar 2029, samo ova tri ugovora ===

SELECT 'Svi planovi' AS prikaz,v.oznakaValute AS valuta,
       COUNT(*) AS broj_rata,SUM(s.anuitet) AS ukupno_anuiteta
  FROM PlanOtplate p JOIN StavkaPlana s ON s.idPlana=p.idPlana
  JOIN Valuta v ON v.idValute=p.idValute
 WHERE p.brojUgovora IN (400003,400004,400005) AND s.period>0
   AND s.datumDospeca>=DATE '2029-01-01' AND s.datumDospeca<DATE '2029-02-01'
 GROUP BY v.oznakaValute
UNION ALL
SELECT 'Samo poslednji plan',v.oznakaValute,COUNT(*),SUM(s.anuitet)
  FROM v_naplata_stavke s JOIN Valuta v ON v.idValute=s.idValute
 WHERE s.brojUgovora IN (400003,400004,400005)
   AND s.datumDospeca>=DATE '2029-01-01' AND s.datumDospeca<DATE '2029-02-01'
 GROUP BY v.oznakaValute;
