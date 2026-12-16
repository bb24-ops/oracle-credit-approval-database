SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 180
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV', 'CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi konekciju BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

CREATE TABLE Opstina (
    idOpstine NUMBER(10),
    nazivOpstine VARCHAR2(100 CHAR) NOT NULL,
    CONSTRAINT pk_opstina PRIMARY KEY (idOpstine)
);

CREATE TABLE Mesto (
    idMesta NUMBER(10),
    nazivMesta VARCHAR2(100 CHAR) NOT NULL,
    idOpstine NUMBER(10) NOT NULL,
    CONSTRAINT pk_mesto PRIMARY KEY (idMesta),
    CONSTRAINT fk_mesto_opstina FOREIGN KEY (idOpstine)
        REFERENCES Opstina (idOpstine)
);

CREATE TABLE Klijent (
    JMBG VARCHAR2(13 CHAR),
    ime VARCHAR2(60 CHAR) NOT NULL,
    imeRoditelja VARCHAR2(60 CHAR),
    prezime VARCHAR2(80 CHAR) NOT NULL,
    datumRodjenja DATE NOT NULL,
    pol VARCHAR2(10 CHAR),
    ulica VARCHAR2(150 CHAR),
    broj VARCHAR2(20 CHAR),
    idMesta NUMBER(10) NOT NULL,
    CONSTRAINT pk_klijent PRIMARY KEY (JMBG),
    CONSTRAINT fk_klijent_mesto FOREIGN KEY (idMesta)
        REFERENCES Mesto (idMesta)
);

CREATE TABLE TekuciRacun (
    brojRacuna VARCHAR2(34 CHAR),
    bankaRacuna VARCHAR2(100 CHAR) NOT NULL,
    JMBG VARCHAR2(13 CHAR) NOT NULL,
    CONSTRAINT pk_tekuci_racun PRIMARY KEY (brojRacuna),
    CONSTRAINT fk_racun_klijent FOREIGN KEY (JMBG)
        REFERENCES Klijent (JMBG)
);

CREATE TABLE Poslodavac (
    mbPoslodavca VARCHAR2(8 CHAR),
    PIB VARCHAR2(9 CHAR),
    naziv VARCHAR2(200 CHAR) NOT NULL,
    datumOsnivanja DATE,
    ulica VARCHAR2(150 CHAR),
    broj VARCHAR2(20 CHAR),
    idMesta NUMBER(10) NOT NULL,
    CONSTRAINT pk_poslodavac PRIMARY KEY (mbPoslodavca),
    CONSTRAINT fk_poslodavac_mesto FOREIGN KEY (idMesta)
        REFERENCES Mesto (idMesta)
);

CREATE TABLE Zaposlenje (
    JMBG VARCHAR2(13 CHAR),
    mbPoslodavca VARCHAR2(8 CHAR),
    vrstaRadnogOdnosa VARCHAR2(60 CHAR),
    pocetakRadnogOdnosa DATE,
    istekRadnogOdnosa DATE,
    zanimanje VARCHAR2(100 CHAR),
    pozicija VARCHAR2(100 CHAR),
    -- Agregaciju identifikuju klijent i poslodavac zajedno.
    CONSTRAINT pk_zaposlenje PRIMARY KEY (JMBG, mbPoslodavca),
    CONSTRAINT fk_zaposlenje_klijent FOREIGN KEY (JMBG)
        REFERENCES Klijent (JMBG),
    CONSTRAINT fk_zaposlenje_poslodavac FOREIGN KEY (mbPoslodavca)
        REFERENCES Poslodavac (mbPoslodavca)
);

CREATE TABLE PodatakOPrimanju (
    idPodatkaOPrimanju NUMBER(10),
    iznosPrimanja NUMBER(15,2),
    brojRacunaZaZaradu VARCHAR2(34 CHAR),
    bankaZarada VARCHAR2(100 CHAR),
    JMBG VARCHAR2(13 CHAR) NOT NULL,
    mbPoslodavca VARCHAR2(8 CHAR) NOT NULL,
    CONSTRAINT pk_podatak_primanje PRIMARY KEY (idPodatkaOPrimanju),
    CONSTRAINT fk_primanje_zaposlenje FOREIGN KEY (JMBG, mbPoslodavca)
        REFERENCES Zaposlenje (JMBG, mbPoslodavca)
);

CREATE TABLE ZahtevZaKredit (
    brojZahteva NUMBER(10),
    vrstaKredita VARCHAR2(80 CHAR),
    trazeniIznos NUMBER(15,2),
    valuta VARCHAR2(3 CHAR),
    rokMeseci NUMBER(4),
    grejsMeseci NUMBER(4),
    depozitProcenat NUMBER(7,4),
    ucesceProcenat NUMBER(7,4),
    brojRacuna VARCHAR2(34 CHAR) NOT NULL,
    idPodatkaOPrimanju NUMBER(10) NOT NULL,
    CONSTRAINT pk_zahtev PRIMARY KEY (brojZahteva),
    CONSTRAINT fk_zahtev_racun FOREIGN KEY (brojRacuna)
        REFERENCES TekuciRacun (brojRacuna),
    CONSTRAINT fk_zahtev_primanje FOREIGN KEY (idPodatkaOPrimanju)
        REFERENCES PodatakOPrimanju (idPodatkaOPrimanju),
    -- Jedan podatak o primanju moze koristiti najvise jedan zahtev.
    CONSTRAINT uq_zahtev_primanje UNIQUE (idPodatkaOPrimanju)
);

CREATE TABLE MesecnoPrimanje (
    idPodatkaOPrimanju NUMBER(10),
    godina NUMBER(4),
    mesec NUMBER(2),
    brutoIznos NUMBER(15,2),
    netoIznos NUMBER(15,2),
    CONSTRAINT pk_mesecno_primanje PRIMARY KEY (idPodatkaOPrimanju, godina, mesec),
    CONSTRAINT fk_mesecno_podatak FOREIGN KEY (idPodatkaOPrimanju)
        REFERENCES PodatakOPrimanju (idPodatkaOPrimanju),
    CONSTRAINT ck_mesec CHECK (mesec BETWEEN 1 AND 12)
);

INSERT INTO Opstina (idOpstine, nazivOpstine) VALUES (1, 'Test opstina A');
INSERT INTO Opstina (idOpstine, nazivOpstine) VALUES (2, 'Test opstina B');

INSERT INTO Mesto (idMesta, nazivMesta, idOpstine) VALUES (1, 'Test mesto A', 1);
INSERT INTO Mesto (idMesta, nazivMesta, idOpstine) VALUES (2, 'Test mesto B', 1);
INSERT INTO Mesto (idMesta, nazivMesta, idOpstine) VALUES (3, 'Test mesto C', 2);

INSERT INTO Klijent (JMBG, ime, imeRoditelja, prezime, datumRodjenja, pol, ulica, broj, idMesta)
VALUES ('0000000000001', 'Marko', 'Petar', 'Testovic', DATE '1990-03-12', 'M', 'Testna ulica A', '10', 1);
INSERT INTO Klijent (JMBG, ime, imeRoditelja, prezime, datumRodjenja, pol, ulica, broj, idMesta)
VALUES ('0000000000002', 'Ana', 'Milan', 'Primeric', DATE '1985-07-25', 'Z', 'Testna ulica B', '20', 2);
INSERT INTO Klijent (JMBG, ime, imeRoditelja, prezime, datumRodjenja, pol, ulica, broj, idMesta)
VALUES ('0000000000003', 'Ivan', 'Nikola', 'Demovic', DATE '1993-11-06', 'M', 'Testna ulica C', '30', 3);

INSERT INTO TekuciRacun (brojRacuna, bankaRacuna, JMBG)
VALUES ('TEST-RACUN-001', 'Raiffeisen banka', '0000000000001');
INSERT INTO TekuciRacun (brojRacuna, bankaRacuna, JMBG)
VALUES ('TEST-RACUN-002', 'Raiffeisen banka', '0000000000002');
INSERT INTO TekuciRacun (brojRacuna, bankaRacuna, JMBG)
VALUES ('TEST-RACUN-003', 'Raiffeisen banka', '0000000000003');

INSERT INTO Poslodavac (mbPoslodavca, PIB, naziv, datumOsnivanja, ulica, broj, idMesta)
VALUES ('88888881', '888888881', 'Alfa IT - test', DATE '2010-01-15', 'Testna poslovna ulica', '1', 1);
INSERT INTO Poslodavac (mbPoslodavca, PIB, naziv, datumOsnivanja, ulica, broj, idMesta)
VALUES ('88888882', '888888882', 'Beta servis - test', DATE '2015-06-20', 'Testna poslovna ulica', '2', 3);

INSERT INTO Zaposlenje (JMBG, mbPoslodavca, vrstaRadnogOdnosa, pocetakRadnogOdnosa, zanimanje, pozicija)
VALUES ('0000000000001', '88888881', 'Na neodredjeno', DATE '2018-01-01', 'Ekonomista', 'Analiticar');
INSERT INTO Zaposlenje (JMBG, mbPoslodavca, vrstaRadnogOdnosa, pocetakRadnogOdnosa, zanimanje, pozicija)
VALUES ('0000000000002', '88888881', 'Na neodredjeno', DATE '2020-03-01', 'Inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG, mbPoslodavca, vrstaRadnogOdnosa, pocetakRadnogOdnosa, zanimanje, pozicija)
VALUES ('0000000000003', '88888882', 'Na neodredjeno', DATE '2021-06-01', 'Tehnicar', 'Serviser');

INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju, iznosPrimanja, brojRacunaZaZaradu, bankaZarada, JMBG, mbPoslodavca)
VALUES (1001, 120000, 'TEST-RACUN-001', 'Raiffeisen banka', '0000000000001', '88888881');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju, iznosPrimanja, brojRacunaZaZaradu, bankaZarada, JMBG, mbPoslodavca)
VALUES (1002, 105000, 'TEST-RACUN-002', 'Raiffeisen banka', '0000000000002', '88888881');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju, iznosPrimanja, brojRacunaZaZaradu, bankaZarada, JMBG, mbPoslodavca)
VALUES (1003, 90000, 'TEST-RACUN-003', 'Raiffeisen banka', '0000000000003', '88888882');

INSERT INTO ZahtevZaKredit (brojZahteva, vrstaKredita, trazeniIznos, valuta, rokMeseci, grejsMeseci, depozitProcenat, ucesceProcenat, brojRacuna, idPodatkaOPrimanju)
VALUES (101, 'Gotovinski', 600000, 'RSD', 48, 0, 0, 0, 'TEST-RACUN-001', 1001);
INSERT INTO ZahtevZaKredit (brojZahteva, vrstaKredita, trazeniIznos, valuta, rokMeseci, grejsMeseci, depozitProcenat, ucesceProcenat, brojRacuna, idPodatkaOPrimanju)
VALUES (102, 'Gotovinski', 450000, 'RSD', 36, 0, 0, 0, 'TEST-RACUN-002', 1002);

INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos) VALUES (1001, 2026, 8, 165000, 120000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos) VALUES (1001, 2026, 9, 165000, 120000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos) VALUES (1001, 2026, 10, 165000, 120000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos) VALUES (1002, 2026, 8, 145000, 105000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos) VALUES (1002, 2026, 9, 145000, 105000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos) VALUES (1002, 2026, 10, 145000, 105000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos) VALUES (1003, 2026, 8, 125000, 90000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos) VALUES (1003, 2026, 9, 125000, 90000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos) VALUES (1003, 2026, 10, 125000, 90000);

COMMIT;

PROMPT === Pocetni model: naziv poslodavca citamo preko JOIN-a ===

COLUMN naziv FORMAT A30
SELECT z.JMBG, z.mbPoslodavca, z.pozicija, p.naziv
FROM Zaposlenje z JOIN Poslodavac p ON p.mbPoslodavca = z.mbPoslodavca
ORDER BY z.JMBG;
