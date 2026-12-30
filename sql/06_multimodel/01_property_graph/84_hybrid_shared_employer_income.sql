SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK


BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat');
    END IF;
END;
/

COLUMN pocetni_klijent FORMAT A24
COLUMN povezani_klijent FORMAT A24
COLUMN poslodavac FORMAT A30
COLUMN idPodatkaOPrimanju FORMAT 999999999
COLUMN broj_iznosa FORMAT 9999
COLUMN prosek_evidentiranih FORMAT 9999999990.00

PROMPT === Hibridni upit: prosek evidentiranih neto iznosa povezanih klijenata ===

SELECT g.pocetni_klijent,g.poslodavac,g.povezani_klijent,po.idPodatkaOPrimanju,
       COUNT(m.netoIznos) AS broj_iznosa,
       ROUND(AVG(m.netoIznos),2) AS prosek_evidentiranih
  FROM GRAPH_TABLE (
      graf_klijenata
      MATCH (k0 IS Klijent)-[z1 IS ZAPOSLEN_KOD]->(p IS Poslodavac)<-[z2 IS ZAPOSLEN_KOD]-(k1 IS Klijent)
      WHERE k0.JMBG='0101972001237' AND k1.JMBG<>k0.JMBG
      COLUMNS (
          k0.ime||' '||k0.prezime AS pocetni_klijent,
          k1.JMBG AS povezani_jmbg,
          k1.ime||' '||k1.prezime AS povezani_klijent,
          p.mbPoslodavca AS mbPoslodavca,
          p.naziv AS poslodavac
      )
  ) g
  -- Graf pronalazi klijenta, a iz relacionih tabela uzimamo njegova primanja.
  JOIN PodatakOPrimanju po ON po.JMBG=g.povezani_jmbg
  JOIN MesecnoPrimanje m ON m.idPodatkaOPrimanju=po.idPodatkaOPrimanju
 GROUP BY g.pocetni_klijent,g.povezani_jmbg,g.povezani_klijent,g.mbPoslodavca,g.poslodavac,po.idPodatkaOPrimanju
 ORDER BY g.povezani_jmbg,g.mbPoslodavca,po.idPodatkaOPrimanju;
