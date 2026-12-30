SET DEFINE OFF
SET LINESIZE 300
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK


BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat');
    END IF;
END;
/

COLUMN pocetni_klijent FORMAT A22
COLUMN poslodavac_a FORMAT A24
COLUMN posrednik FORMAT A20
COLUMN poslodavac_b FORMAT A24
COLUMN povezani_klijent FORMAT A24
COLUMN brojZahteva FORMAT 999999999
COLUMN trazeniIznos FORMAT 9999999990.00
COLUMN valuta FORMAT A6
COLUMN brojOdluke FORMAT 999999999
COLUMN odobreniIznos FORMAT 9999999990.00
COLUMN konacni_status FORMAT A36

PROMPT === Hibridni upit: posredne veze klijenata i njihovi kreditni zahtevi

SELECT g.pocetni_klijent,g.poslodavac_a,g.posrednik,g.poslodavac_b,g.povezani_klijent,z.brojZahteva,z.trazeniIznos,v.oznakaValute AS valuta
  FROM GRAPH_TABLE (
      graf_klijenata
      -- klijent -> firma <- posrednik -> druga firma <- klijent.
      MATCH (k0 IS Klijent)-[z1 IS ZAPOSLEN_KOD]->(p1 IS Poslodavac)<-[z2 IS ZAPOSLEN_KOD]-(k1 IS Klijent)-[z3 IS ZAPOSLEN_KOD]->(p2 IS Poslodavac)<-[z4 IS ZAPOSLEN_KOD]-(k2 IS Klijent)
      WHERE k0.JMBG='0101972001237'
        AND k1.JMBG<>k0.JMBG
        AND k2.JMBG NOT IN (k0.JMBG,k1.JMBG)
        AND p2.mbPoslodavca<>p1.mbPoslodavca
      COLUMNS (
          k0.JMBG AS pocetni_jmbg,
          k0.ime||' '||k0.prezime AS pocetni_klijent,
          p1.naziv AS poslodavac_a,
          k1.ime||' '||k1.prezime AS posrednik,
          p2.naziv AS poslodavac_b,
          k2.JMBG AS povezani_jmbg,
          k2.ime||' '||k2.prezime AS povezani_klijent
      )
  ) g
  -- Preko JMBG-a povezujemo rezultat grafa sa relacionim podacima o kreditima.
  JOIN ZahtevZaKredit z ON z.JMBG=g.povezani_jmbg
  JOIN Valuta v ON v.idValute=z.idValute
 WHERE NOT EXISTS (
       -- Izostavljamo krajnjeg klijenta ako sa pocetnim vec ima zajednickog poslodavca.
       SELECT 1 FROM Zaposlenje a
       JOIN Zaposlenje b ON b.mbPoslodavca=a.mbPoslodavca
       WHERE a.JMBG=g.pocetni_jmbg AND b.JMBG=g.povezani_jmbg
 )
 ORDER BY g.povezani_jmbg,z.brojZahteva
