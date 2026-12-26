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


CREATE TABLE Valuta (
    oznakaValute VARCHAR2(3 CHAR),
    nazivValute VARCHAR2(80 CHAR) NOT NULL,
    CONSTRAINT pk_valuta PRIMARY KEY (oznakaValute)
);

CREATE TABLE RokOtplate (
    idRoka NUMBER(10),
    minRokMeseci NUMBER(4) NOT NULL,
    maxRokMeseci NUMBER(4) NOT NULL,
    CONSTRAINT pk_rok_otplate PRIMARY KEY (idRoka),
    CONSTRAINT ck_rok_raspon CHECK (minRokMeseci>=1 AND minRokMeseci<=maxRokMeseci)
);

CREATE TABLE IznosKredita (
    idIznosa NUMBER(10),
    minIznos NUMBER(15,2) NOT NULL,
    maxIznos NUMBER(15,2) NOT NULL,
    CONSTRAINT pk_iznos_kredita PRIMARY KEY (idIznosa),
    CONSTRAINT ck_iznos_raspon CHECK (minIznos>0 AND minIznos<=maxIznos)
);

CREATE TABLE OpsteInformacije (
    idInformacija NUMBER(10),
    kategorijaKorisnika VARCHAR2(100 CHAR) NOT NULL,
    NKS NUMBER(7,4) NOT NULL,
    interkalarnaStopa NUMBER(7,4) NOT NULL,
    idVrsteKredita NUMBER(10) NOT NULL,
    oznakaValute VARCHAR2(3 CHAR) NOT NULL,
    idRoka NUMBER(10) NOT NULL,
    idIznosa NUMBER(10) NOT NULL,
    CONSTRAINT pk_opste_informacije PRIMARY KEY (idInformacija),
    CONSTRAINT fk_info_vrsta FOREIGN KEY (idVrsteKredita) REFERENCES VrstaKredita (idVrsteKredita),
    CONSTRAINT fk_info_valuta FOREIGN KEY (oznakaValute) REFERENCES Valuta (oznakaValute),
    CONSTRAINT fk_info_rok FOREIGN KEY (idRoka) REFERENCES RokOtplate (idRoka),
    CONSTRAINT fk_info_iznos FOREIGN KEY (idIznosa) REFERENCES IznosKredita (idIznosa)
);

PROMPT === Ilustrativni podaci za projekat; nisu zvanicni uslovi banke ===

INSERT INTO Valuta (oznakaValute,nazivValute) VALUES ('RSD','Srpski dinar');
INSERT INTO Valuta (oznakaValute,nazivValute) VALUES ('EUR','Evro');

INSERT INTO RokOtplate (idRoka,minRokMeseci,maxRokMeseci) VALUES (1,6,36);
INSERT INTO RokOtplate (idRoka,minRokMeseci,maxRokMeseci) VALUES (2,6,60);
INSERT INTO RokOtplate (idRoka,minRokMeseci,maxRokMeseci) VALUES (3,6,71);

INSERT INTO IznosKredita (idIznosa,minIznos,maxIznos) VALUES (1,100000,1000000);
INSERT INTO IznosKredita (idIznosa,minIznos,maxIznos) VALUES (2,100000,2000000);
INSERT INTO IznosKredita (idIznosa,minIznos,maxIznos) VALUES (3,100000,4000000);

INSERT INTO OpsteInformacije
    (idInformacija,kategorijaKorisnika,NKS,interkalarnaStopa,idVrsteKredita,oznakaValute,idRoka,idIznosa)
VALUES (1,'Zaposleni - standardni uslovi',8.5,8.5,1,'RSD',3,3);
INSERT INTO OpsteInformacije
    (idInformacija,kategorijaKorisnika,NKS,interkalarnaStopa,idVrsteKredita,oznakaValute,idRoka,idIznosa)
VALUES (2,'Zaposleni - kraci rok otplate',8,8,1,'RSD',1,2);
INSERT INTO OpsteInformacije
    (idInformacija,kategorijaKorisnika,NKS,interkalarnaStopa,idVrsteKredita,oznakaValute,idRoka,idIznosa)
VALUES (3,'Zaposleni - rok do 60 meseci',8.2,8.2,1,'RSD',2,3);
INSERT INTO OpsteInformacije
    (idInformacija,kategorijaKorisnika,NKS,interkalarnaStopa,idVrsteKredita,oznakaValute,idRoka,idIznosa)
VALUES (4,'Penzioneri - ilustrativni profil',8.7,8.7,1,'RSD',2,2);
INSERT INTO OpsteInformacije
    (idInformacija,kategorijaKorisnika,NKS,interkalarnaStopa,idVrsteKredita,oznakaValute,idRoka,idIznosa)
VALUES (5,'Zaposleni uz prenos zarade',7.5,7.5,1,'RSD',3,3);
INSERT INTO OpsteInformacije
    (idInformacija,kategorijaKorisnika,NKS,interkalarnaStopa,idVrsteKredita,oznakaValute,idRoka,idIznosa)
VALUES (6,'Zaposleni - manji iznosi',7.8,7.8,1,'RSD',1,1);
COMMIT;

ALTER TABLE ZahtevZaKredit ADD (idInformacija NUMBER(10));

-- Postojece RSD zahteve povezujemo sa standardnim ilustrativnim profilom.
UPDATE ZahtevZaKredit SET idInformacija=1;
COMMIT;

-- Profil 1 je podrazumevan i za ranije INSERT testove koji ne navode novu kolonu.
ALTER TABLE ZahtevZaKredit MODIFY (idInformacija DEFAULT 1 NOT NULL);
ALTER TABLE ZahtevZaKredit ADD CONSTRAINT fk_zahtev_informacije
    FOREIGN KEY (idInformacija) REFERENCES OpsteInformacije (idInformacija);

-- Promena strukture zahteva moze invalidirati postojece trigere.
BEGIN
    FOR triger IN (SELECT trigger_name FROM user_triggers) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || triger.trigger_name || ' COMPILE';
    END LOOP;
END;
/

SELECT name,line,text FROM user_errors
WHERE type='TRIGGER' AND attribute='ERROR' 
ORDER BY name,sequence;

PROMPT === Pre denormalizacije raspon roka citamo pomocu JOIN-a ===

COLUMN kategorijaKorisnika FORMAT A40
SELECT o.idInformacija,o.kategorijaKorisnika,o.idRoka,r.minRokMeseci,r.maxRokMeseci
FROM OpsteInformacije o JOIN RokOtplate r ON r.idRoka=o.idRoka
ORDER BY o.idInformacija;

SELECT COUNT(*) AS broj_povezanih_zahteva 
FROM ZahtevZaKredit 
WHERE idInformacija=1;
