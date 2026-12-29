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

PROMPT === 1. Pregled originalnih i dodatnih planova ===

SELECT COUNT(*) AS ukupno_planova,
       COUNT(CASE WHEN idPlana BETWEEN 500001 AND 500050 THEN 1 END) AS pocetni_planovi,
       COUNT(CASE WHEN idPlana IN (510003,520003,510004,510005) THEN 1 END) AS dodatne_verzije,
       COUNT(CASE WHEN idPlana BETWEEN 900000001 AND 909999999 THEN 1 END) AS testni_planovi,
       COUNT(DISTINCT brojUgovora) AS razliciti_ugovori
  FROM PlanOtplate;

PROMPT === 2. Pocetnih 50 ugovora i njihovi prvobitni planovi ===

SELECT u.brojUgovora,u.iznosKredita,p.idPlana,p.iznosKreditaUPlanu,p.brojRataCelogKredita,p.anuitet
FROM UgovorOKreditu u
LEFT JOIN PlanOtplate p ON p.idPlana=u.brojUgovora+100000 AND p.brojUgovora=u.brojUgovora
WHERE u.brojUgovora BETWEEN 400001 AND 400050
ORDER BY u.brojUgovora;

PROMPT === 3. Pocetni ugovori bez ijednog plana, ocekivanje bez redova ===

SELECT u.brojUgovora,u.iznosKredita FROM UgovorOKreditu u
WHERE u.brojUgovora BETWEEN 400001 AND 400050 AND NOT EXISTS (SELECT 1 FROM PlanOtplate p WHERE p.brojUgovora=u.brojUgovora)
ORDER BY u.brojUgovora;

PROMPT === 4. Ugovori sa vise verzija plana otplate ===

SELECT brojUgovora,COUNT(*) AS broj_planova FROM PlanOtplate
GROUP BY brojUgovora HAVING COUNT(*)>1
ORDER BY brojUgovora;

PROMPT === 5. Neuskladjena zaglavlja poslednjih planova i ugovora, ocekivanje 0 ===

SELECT COUNT(*) AS neuskladjena_zaglavlja
  FROM PlanOtplate p JOIN UgovorOKreditu u ON u.brojUgovora=p.brojUgovora
 WHERE (p.iznosKreditaUPlanu<>u.iznosKredita OR p.brojRataCelogKredita<>u.rokMeseci
    OR p.trajanjeVazenjaMeseci<>u.rokMeseci OR p.NKS<>u.NKS
    OR p.EKS<>u.EKSNaDanUgovora OR p.idValute<>u.idValute)
   AND NOT EXISTS (
       SELECT 1 FROM PlanOtplate noviji
        WHERE noviji.brojUgovora=p.brojUgovora
          AND (noviji.datumIzradePlana>p.datumIzradePlana
               OR (noviji.datumIzradePlana=p.datumIzradePlana AND noviji.idPlana>p.idPlana))
   );

PROMPT === 6. Broj rata, glavnica i datumi prvog dospeca, ocekivanje 0 ===

WITH zbir AS (
    SELECT idPlana,
           COUNT(CASE WHEN period=0 THEN 1 END) AS broj_isplata,
           COUNT(CASE WHEN period>0 THEN 1 END) AS broj_rata,
           MAX(period) AS poslednji_period,
           SUM(CASE WHEN period>0 THEN deoGlavnice ELSE 0 END) AS otplacena_glavnica,
           MAX(CASE WHEN period=0 THEN planiranaIsplataKredita END) AS isplata,
           MIN(CASE WHEN period=1 THEN datumDospeca END) AS prvo_dospece
      FROM StavkaPlana GROUP BY idPlana
)
SELECT COUNT(*) AS neuskladjeni_planovi
  FROM PlanOtplate p JOIN UgovorOKreditu u ON u.brojUgovora=p.brojUgovora
  LEFT JOIN zbir z ON z.idPlana=p.idPlana
 WHERE z.idPlana IS NULL OR z.broj_isplata<>1
    OR z.broj_rata<>p.brojRataCelogKredita OR z.poslednji_period<>p.brojRataCelogKredita
    OR ABS(z.otplacena_glavnica-p.iznosKreditaUPlanu)>0.01
    OR z.isplata<>p.iznosKreditaUPlanu OR z.prvo_dospece IS NULL
    OR (z.prvo_dospece<>u.pocetakRokaOtplate
        AND NOT EXISTS (
            SELECT 1 FROM PlanOtplate noviji
             WHERE noviji.brojUgovora=p.brojUgovora
               AND (noviji.datumIzradePlana>p.datumIzradePlana
                    OR (noviji.datumIzradePlana=p.datumIzradePlana AND noviji.idPlana>p.idPlana))
        ));

PROMPT === 7. Neuskladjeni iznosi rata i zavrsna stanja, ocekivanje 0 ===

SELECT COUNT(*) AS neispravne_stavke
  FROM StavkaPlana s JOIN PlanOtplate p ON p.idPlana=s.idPlana
  LEFT JOIN StavkaPlana prva ON prva.idPlana=p.idPlana AND prva.period=1
 WHERE (s.period>0 AND ABS(s.anuitet-s.deoGlavnice-s.deoKamate)>0.01)
    OR (s.period=p.brojRataCelogKredita AND ABS(s.stanjeKredita)>0.01)
    OR (s.period=0 AND ABS(s.stanjeKredita-p.iznosKreditaUPlanu)>0.01)
    OR (s.period>0 AND s.datumDospeca<>ADD_MONTHS(prva.datumDospeca,s.period-1));

PROMPT === 8. Konkretan primer: sve verzije ugovora 400003 ===

SELECT p.brojUgovora,p.iznosKreditaUPlanu AS iznosKredita,p.idPlana,s.period,p.datumIzradePlana,s.datumDospeca,s.anuitet,s.deoGlavnice,s.deoKamate,s.stanjeKredita
FROM PlanOtplate p
JOIN StavkaPlana s ON s.idPlana=p.idPlana
WHERE p.brojUgovora=400003 AND s.period<=3
ORDER BY p.datumIzradePlana,p.idPlana,s.period;
