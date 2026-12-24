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


CREATE TABLE OvlasceniPotpisnik (
    idPotpisnika NUMBER(10),
    ime VARCHAR2(60 CHAR) NOT NULL,
    prezime VARCHAR2(80 CHAR) NOT NULL,
    CONSTRAINT pk_ovlasceni_potpisnik PRIMARY KEY (idPotpisnika)
);

CREATE TABLE UgovorOKreditu (
    brojUgovora NUMBER(10),
    datumZakljucenja DATE NOT NULL,
    iznosKredita NUMBER(15,2) NOT NULL,
    valuta VARCHAR2(3 CHAR) NOT NULL,
    rokMeseci NUMBER(4) NOT NULL,
    pocetakRokaOtplate DATE NOT NULL,
    NKS NUMBER(7,4) NOT NULL,
    datumPocetkaUslovneNKS DATE,
    EKSNaDanUgovora NUMBER(7,4) NOT NULL,
    brojOdluke NUMBER(10) NOT NULL,
    idMesta NUMBER(10) NOT NULL,
    idPotpisnika NUMBER(10) NOT NULL,
    idVrsteKredita NUMBER(10) NOT NULL,
    CONSTRAINT pk_ugovor_kredit PRIMARY KEY (brojUgovora),
    CONSTRAINT uq_ugovor_odluka UNIQUE (brojOdluke),
    CONSTRAINT fk_ugovor_odluka FOREIGN KEY (brojOdluke) REFERENCES Odluka (brojOdluke),
    CONSTRAINT fk_ugovor_mesto FOREIGN KEY (idMesta) REFERENCES Mesto (idMesta),
    CONSTRAINT fk_ugovor_potpisnik FOREIGN KEY (idPotpisnika) REFERENCES OvlasceniPotpisnik (idPotpisnika),
    CONSTRAINT fk_ugovor_vrsta FOREIGN KEY (idVrsteKredita) REFERENCES VrstaKredita (idVrsteKredita),
    CONSTRAINT ck_ugovor_iznos_rok CHECK (iznosKredita>0 AND rokMeseci>0),
    CONSTRAINT ck_ugovor_datumi CHECK (pocetakRokaOtplate>=datumZakljucenja)
);

PROMPT === Ilustrativni potpisnici i ugovori za studentski projekat ===

INSERT INTO OvlasceniPotpisnik (idPotpisnika,ime,prezime) VALUES (1,'Milan','Jovanovic');
INSERT INTO OvlasceniPotpisnik (idPotpisnika,ime,prezime) VALUES (2,'Jelena','Nikolic');
INSERT INTO OvlasceniPotpisnik (idPotpisnika,ime,prezime) VALUES (3,'Nikola','Petrovic');
INSERT INTO OvlasceniPotpisnik (idPotpisnika,ime,prezime) VALUES (4,'Ivana','Stojanovic');
INSERT INTO OvlasceniPotpisnik (idPotpisnika,ime,prezime) VALUES (5,'Stefan','Ilic');

-- Iznos, rok i kamate preuzimamo iz odobrene odluke, a valutu i vrstu iz njenog zahteva.
INSERT INTO UgovorOKreditu(brojUgovora,datumZakljucenja,iznosKredita,valuta,rokMeseci,pocetakRokaOtplate,NKS,datumPocetkaUslovneNKS,EKSNaDanUgovora,brojOdluke,idMesta,idPotpisnika,idVrsteKredita)
SELECT 400001,o.datumOdluke+2,o.odobreniIznos,z.valuta,o.rokMeseci,DATE '2026-12-01',o.NKS,NULL,o.EKS,o.brojOdluke,o.idMesta,1,z.idVrsteKredita
FROM Odluka o JOIN ZahtevZaKredit z ON z.brojZahteva=o.brojZahteva
WHERE o.brojOdluke=300001 AND o.idStatusa IN (1,2);

INSERT INTO UgovorOKreditu(brojUgovora,datumZakljucenja,iznosKredita,valuta,rokMeseci,pocetakRokaOtplate,NKS,datumPocetkaUslovneNKS,EKSNaDanUgovora,brojOdluke,idMesta,idPotpisnika,idVrsteKredita)
SELECT 400002,o.datumOdluke+2,o.odobreniIznos,z.valuta,o.rokMeseci,DATE '2026-12-01',o.NKS,NULL,o.EKS,o.brojOdluke,o.idMesta,2,z.idVrsteKredita
FROM Odluka o JOIN ZahtevZaKredit z ON z.brojZahteva=o.brojZahteva
WHERE o.brojOdluke=300002 AND o.idStatusa IN (1,2);

INSERT INTO UgovorOKreditu(brojUgovora,datumZakljucenja,iznosKredita,valuta,rokMeseci,pocetakRokaOtplate, NKS,datumPocetkaUslovneNKS,EKSNaDanUgovora,brojOdluke,idMesta,idPotpisnika,idVrsteKredita)
SELECT 400003,o.datumOdluke+2,o.odobreniIznos,z.valuta,o.rokMeseci,DATE '2026-12-01', o.NKS,NULL,o.EKS,o.brojOdluke,o.idMesta,3,z.idVrsteKredita
FROM Odluka o JOIN ZahtevZaKredit z ON z.brojZahteva=o.brojZahteva
WHERE o.brojOdluke=300003 AND o.idStatusa IN (1,2);

INSERT INTO UgovorOKreditu(brojUgovora,datumZakljucenja,iznosKredita,valuta,rokMeseci,pocetakRokaOtplate,NKS,datumPocetkaUslovneNKS,EKSNaDanUgovora,brojOdluke,idMesta,idPotpisnika,idVrsteKredita)
SELECT 400004,o.datumOdluke+2,o.odobreniIznos,z.valuta,o.rokMeseci,DATE '2026-12-01',o.NKS,NULL,o.EKS,o.brojOdluke,o.idMesta,4,z.idVrsteKredita
FROM Odluka o JOIN ZahtevZaKredit z ON z.brojZahteva=o.brojZahteva
WHERE o.brojOdluke=300004 AND o.idStatusa IN (1,2);

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM UgovorOKreditu;
    IF l_broj<>4 THEN
        RAISE_APPLICATION_ERROR(-20711,'Nije uneto svih 4 ugovora. Proveri odluke i zahteve.');
    END IF;
END;
/
COMMIT;

PROMPT === Pre denormalizacije potpisnika prikazujemo preko JOIN-a ===

COLUMN ime FORMAT A18
COLUMN prezime FORMAT A22

SELECT u.brojUgovora,u.brojOdluke,u.iznosKredita,u.idPotpisnika,p.ime,p.prezime
FROM UgovorOKreditu u JOIN OvlasceniPotpisnik p ON p.idPotpisnika=u.idPotpisnika
ORDER BY u.brojUgovora 
FETCH FIRST 20 ROWS ONLY;

SELECT COUNT(*) AS broj_ugovora FROM UgovorOKreditu;
