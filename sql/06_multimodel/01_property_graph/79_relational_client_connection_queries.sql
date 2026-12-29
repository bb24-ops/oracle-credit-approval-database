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

COLUMN pocetni_klijent FORMAT A22
COLUMN poslodavac FORMAT A30
COLUMN poslodavac_a FORMAT A30
COLUMN poslodavac_b FORMAT A30
COLUMN posrednik FORMAT A22
COLUMN povezani_klijent FORMAT A22
COLUMN povezani_jmbg FORMAT A13

PROMPT === Koristimo sva evidentirana zaposlenja, ukljucujuci istorijska ===

PROMPT === 1. Neposredna veza preko jednog poslodavca, cetiri JOIN-a ===

SELECT k0.ime||' '||k0.prezime AS pocetni_klijent,
       p1.naziv AS poslodavac,
       k1.ime||' '||k1.prezime AS povezani_klijent,
       k1.JMBG AS povezani_jmbg
FROM Klijent k0
JOIN Zaposlenje z1 ON z1.JMBG=k0.JMBG
JOIN Poslodavac p1 ON p1.mbPoslodavca=z1.mbPoslodavca
JOIN Zaposlenje z2 ON z2.mbPoslodavca=p1.mbPoslodavca
JOIN Klijent k1 ON k1.JMBG=z2.JMBG
WHERE k0.JMBG='0101972001237' AND k1.JMBG<>k0.JMBG
ORDER BY k1.JMBG,p1.mbPoslodavca;

PROMPT === 2. Posredna veza preko dva poslodavca i jednog klijenta-posrednika ===

SELECT k0.ime||' '||k0.prezime AS pocetni_klijent, 
        p1.naziv AS poslodavac_a, 
        k1.ime||' '||k1.prezime AS posrednik, 
        p2.naziv AS poslodavac_b, 
        k2.ime||' '||k2.prezime AS povezani_klijent,
        k2.JMBG AS povezani_jmbg
FROM Klijent k0
JOIN Zaposlenje z1 ON z1.JMBG=k0.JMBG
JOIN Poslodavac p1 ON p1.mbPoslodavca=z1.mbPoslodavca
JOIN Zaposlenje z2 ON z2.mbPoslodavca=p1.mbPoslodavca
JOIN Klijent k1 ON k1.JMBG=z2.JMBG
JOIN Zaposlenje z3 ON z3.JMBG=k1.JMBG
JOIN Poslodavac p2 ON p2.mbPoslodavca=z3.mbPoslodavca
JOIN Zaposlenje z4 ON z4.mbPoslodavca=p2.mbPoslodavca
JOIN Klijent k2 ON k2.JMBG=z4.JMBG
WHERE k0.JMBG='0101972001237' AND k1.JMBG<>k0.JMBG AND k2.JMBG NOT IN (k0.JMBG,k1.JMBG)AND p2.mbPoslodavca<>p1.mbPoslodavca
   -- Ne vracamo ciljnog klijenta ako vec postoji i neposredna veza.
   AND NOT EXISTS (
       SELECT 1 FROM Zaposlenje a JOIN Zaposlenje b ON b.mbPoslodavca=a.mbPoslodavca
        WHERE a.JMBG=k0.JMBG AND b.JMBG=k2.JMBG
   )
ORDER BY k2.JMBG,p1.mbPoslodavca,p2.mbPoslodavca;
