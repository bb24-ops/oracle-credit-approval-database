SET DEFINE OFF
SET LINESIZE 180
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
    SELECT COUNT(*) INTO l_broj FROM UgovorOKreditu
     WHERE brojUgovora BETWEEN 400003 AND 400010;
    IF l_broj<>8 THEN
        RAISE_APPLICATION_ERROR(-20822,'Za ovaj primer potrebni su ugovori 400003-400010.');
    END IF;
END;
/

PROMPT === Razliciti dani prvog dospeca, uz isti mesec i godinu ===

-- TRUNC omogucava da ponovno pokretanje postavi iste datume.
UPDATE UgovorOKreditu
   SET pocetakRokaOtplate=TRUNC(pocetakRokaOtplate,'MM')+
       CASE brojUgovora
           WHEN 400003 THEN 5
           WHEN 400004 THEN 8
           WHEN 400005 THEN 10
           WHEN 400006 THEN 12
           WHEN 400007 THEN 15
           WHEN 400008 THEN 18
           WHEN 400009 THEN 20
           WHEN 400010 THEN 25
       END-1
 WHERE brojUgovora BETWEEN 400003 AND 400010;

-- Menjamo rate poslednjeg plana; prethodne verzije i period 0 ostaju sacuvani.
UPDATE StavkaPlana s
   SET datumDospeca=(
       SELECT ADD_MONTHS(u.pocetakRokaOtplate,s.period-1)
         FROM PlanOtplate p
         JOIN UgovorOKreditu u ON u.brojUgovora=p.brojUgovora
        WHERE p.idPlana=s.idPlana
   )
 WHERE s.period>0
   AND s.idPlana IN (
       SELECT p.idPlana FROM PlanOtplate p
        WHERE p.brojUgovora BETWEEN 400003 AND 400010
          AND NOT EXISTS (
              SELECT 1 FROM PlanOtplate noviji
               WHERE noviji.brojUgovora=p.brojUgovora
                 AND (noviji.datumIzradePlana>p.datumIzradePlana
                      OR (noviji.datumIzradePlana=p.datumIzradePlana AND noviji.idPlana>p.idPlana))
          )
   );

COMMIT;

PROMPT === Datum dospeca i kljuc meseca sada imaju razlicite vrednosti ===

COLUMN datum_dospeca FORMAT A14
COLUMN mesec_id FORMAT A14

SELECT brojUgovora,idPlana,period,
       TO_CHAR(datumDospeca,'DD.MM.YYYY') AS datum_dospeca,
       TO_CHAR(mesec_id,'DD.MM.YYYY') AS mesec_id
  FROM v_naplata_stavke
 WHERE brojUgovora BETWEEN 400003 AND 400010 AND period BETWEEN 1 AND 3
 ORDER BY brojUgovora,idPlana,period;
