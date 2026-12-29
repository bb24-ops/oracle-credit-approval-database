SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 240
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK


BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat');
    END IF;
END;
/

COLUMN element FORMAT A15
COLUMN klijent FORMAT A24
COLUMN poslodavac FORMAT A30
COLUMN pocetak FORMAT A12
COLUMN istek FORMAT A12
COLUMN pozicija FORMAT A25
COLUMN pocetni_klijent FORMAT A24
COLUMN povezani_klijent FORMAT A24
COLUMN povezani_jmbg FORMAT A13

PROMPT === PROVERA 1: Petrova zaposlenja, ukljucujuci istorijska ===

SELECT g.klijent,g.poslodavac,
       TO_CHAR(g.pocetak,'DD.MM.YYYY') AS pocetak,
       TO_CHAR(g.istek,'DD.MM.YYYY') AS istek,
       g.pozicija
  FROM GRAPH_TABLE (
      graf_klijenata
      MATCH (k IS Klijent)-[z IS ZAPOSLEN_KOD]->(p IS Poslodavac)
      WHERE k.JMBG='0101972001237'
      COLUMNS (
          k.ime||' '||k.prezime AS klijent,
          p.naziv AS poslodavac,
          p.mbPoslodavca AS mbPoslodavca,
          z.pocetakRadnogOdnosa AS pocetak,
          z.istekRadnogOdnosa AS istek,
          z.pozicija AS pozicija
      )
  ) g
 ORDER BY g.mbPoslodavca;

PROMPT === PROVERA 2: Klijenti povezani sa Petrom preko zajednickog poslodavca ===

-- Drugu vezu pratimo unazad: od firme ka drugom klijentu.
SELECT *
  FROM GRAPH_TABLE (
      graf_klijenata
      MATCH (k0 IS Klijent)-[z1 IS ZAPOSLEN_KOD]->(p IS Poslodavac)<-[z2 IS ZAPOSLEN_KOD]-(k1 IS Klijent)
      WHERE k0.JMBG='0101972001237' AND k1.JMBG<>k0.JMBG
      COLUMNS (
          k0.ime||' '||k0.prezime AS pocetni_klijent,
          p.naziv AS poslodavac,
          k1.ime||' '||k1.prezime AS povezani_klijent,
          k1.JMBG AS povezani_jmbg
      )
  )
ORDER BY povezani_jmbg,poslodavac;
