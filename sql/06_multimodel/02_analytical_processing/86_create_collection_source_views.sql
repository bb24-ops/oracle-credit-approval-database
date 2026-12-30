SET DEFINE OFF
SET LINESIZE 220
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat');
    END IF;
END;
/

PROMPT === Izvorne stavke za analizu planirane naplate ===

CREATE OR REPLACE VIEW v_naplata_stavke AS
SELECT p.brojUgovora,p.idPlana,p.idValute,s.period,s.datumDospeca, TRUNC(s.datumDospeca,'MM') AS mesec_id, s.anuitet,s.deoGlavnice,s.deoKamate
FROM PlanOtplate p JOIN StavkaPlana s ON s.idPlana=p.idPlana
WHERE s.period>0 
   -- Za svaki ugovor uzimamo poslednji izradjeni plan; period 0 je isplata kredita.
   AND NOT EXISTS (
        SELECT 1 
        FROM PlanOtplate noviji
        WHERE noviji.brojUgovora=p.brojUgovora AND (noviji.datumIzradePlana>p.datumIzradePlana OR (noviji.datumIzradePlana=p.datumIzradePlana AND noviji.idPlana>p.idPlana))
   );

PROMPT === Periodi koji postoje u stavkama planova ===

CREATE OR REPLACE VIEW v_naplata_periodi AS
SELECT DISTINCT mesec_id, TO_CHAR(mesec_id,'YYYY-MM') AS nazivMeseca, EXTRACT(YEAR FROM mesec_id) AS godina, TO_CHAR(mesec_id,'YYYY') AS nazivGodine
FROM v_naplata_stavke;

SELECT COUNT(*) AS broj_rata, COUNT(DISTINCT idPlana) AS broj_planova, COUNT(DISTINCT brojUgovora) AS broj_ugovora, MIN(datumDospeca) AS prvo_dospece, MAX(datumDospeca) AS poslednje_dospece
FROM v_naplata_stavke;

