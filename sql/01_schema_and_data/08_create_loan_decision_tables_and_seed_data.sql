SET SERVEROUTPUT ON
SET DEFINE OFF
SET FEEDBACK OFF
SET LINESIZE 200
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK


BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

CREATE TABLE KreditniAnaliticar (
    idAnaliticara NUMBER(10),
    ime VARCHAR2(60 CHAR) NOT NULL,
    prezime VARCHAR2(80 CHAR) NOT NULL,
    CONSTRAINT pk_analiticar PRIMARY KEY (idAnaliticara)
);

CREATE TABLE PredsednikKreditnogOdbora (
    idPredsednika NUMBER(10),
    ime VARCHAR2(60 CHAR) NOT NULL,
    prezime VARCHAR2(80 CHAR) NOT NULL,
    CONSTRAINT pk_predsednik PRIMARY KEY (idPredsednika)
);

CREATE TABLE KonacniStatus (
    idStatusa NUMBER(10),
    nazivStatusa VARCHAR2(150 CHAR) NOT NULL,
    CONSTRAINT pk_konacni_status PRIMARY KEY (idStatusa)
);

CREATE TABLE Odluka (
    brojOdluke NUMBER(10),
    datumOdluke DATE NOT NULL,
    vrstaProizvoda VARCHAR2(80 CHAR) NOT NULL,
    odobreniIznos NUMBER(15,2),
    rokMeseci NUMBER(4),
    NKS NUMBER(7,4),
    EKS NUMBER(7,4),
    mesecnaRata NUMBER(15,2),
    nacinOtplate VARCHAR2(100 CHAR),
    brojZahteva NUMBER(10) NOT NULL,
    idAnaliticara NUMBER(10) NOT NULL,
    idPredsednika NUMBER(10) NOT NULL,
    idStatusa NUMBER(10) NOT NULL,
    idMesta NUMBER(10) NOT NULL,
    CONSTRAINT pk_odluka PRIMARY KEY (brojOdluke),
    CONSTRAINT fk_odluka_zahtev FOREIGN KEY (brojZahteva)
        REFERENCES ZahtevZaKredit (brojZahteva),
    CONSTRAINT fk_odluka_analiticar FOREIGN KEY (idAnaliticara)
        REFERENCES KreditniAnaliticar (idAnaliticara),
    CONSTRAINT fk_odluka_predsednik FOREIGN KEY (idPredsednika)
        REFERENCES PredsednikKreditnogOdbora (idPredsednika),
    CONSTRAINT fk_odluka_status FOREIGN KEY (idStatusa)
        REFERENCES KonacniStatus (idStatusa),
    CONSTRAINT fk_odluka_mesto FOREIGN KEY (idMesta)
        REFERENCES Mesto (idMesta)
);

INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (1, 'Milan', 'Jankovic');
INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (2, 'Jelena', 'Vukovic');
INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (3, 'Nikola', 'Simic');
INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (4, 'Ivana', 'Pavlovic');
INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (5, 'Stefan', 'Djuric');
INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (6, 'Marija', 'Todorovic');
INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (7, 'Petar', 'Savic');
INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (8, 'Katarina', 'Matic');
INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (9, 'Aleksandar', 'Lazic');
INSERT INTO KreditniAnaliticar (idAnaliticara,ime,prezime)
VALUES (10, 'Ana', 'Kovacevic');

INSERT INTO PredsednikKreditnogOdbora (idPredsednika,ime,prezime)
VALUES (1, 'Vladimir', 'Petrovic');
INSERT INTO PredsednikKreditnogOdbora (idPredsednika,ime,prezime)
VALUES (2, 'Dragana', 'Nikolic');
INSERT INTO PredsednikKreditnogOdbora (idPredsednika,ime,prezime)
VALUES (3, 'Dejan', 'Stojanovic');

INSERT INTO KonacniStatus (idStatusa,nazivStatusa)
VALUES (1, 'Odobreno bez dodatnih uslova');
INSERT INTO KonacniStatus (idStatusa,nazivStatusa)
VALUES (2, 'Odobreno uz dodatne uslove');
INSERT INTO KonacniStatus (idStatusa,nazivStatusa)
VALUES (3, 'Odbijeno');

INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300001, DATE '2026-11-01', 'Gotovinski kredit', 1050000, 36, 7.0, 8.1, 32420.95, 'Trajni nalog', 200001, 1, 1, 1, 1001);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300002, DATE '2026-11-02', 'Gotovinski kredit', 790000, 48, 7.5, 8.6, 19101.33, 'Trajni nalog', 200002, 2, 2, 1, 1002);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300003, DATE '2026-11-03', 'Gotovinski kredit', 850000, 60, 8.0, 9.1, 17234.94, 'Trajni nalog', 200003, 3, 3, 1, 1003);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300004, DATE '2026-11-04', 'Gotovinski kredit', 1070000, 24, 8.5, 9.6, 48637.57, 'Trajni nalog', 200004, 4, 1, 2, 1004);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300005, DATE '2026-11-05', 'Gotovinski kredit', 960000, 36, 9.0, 10.1, 30527.74, 'Trajni nalog', 200005, 5, 2, 1, 1005);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300006, DATE '2026-11-06', 'Gotovinski kredit', 1250000, 48, 9.5, 10.6, 31403.92, 'Trajni nalog', 200006, 6, 3, 1, 1006);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300007, DATE '2026-11-07', 'Gotovinski kredit', 1310000, 60, 6.5, 7.6, 25631.65, 'Trajni nalog', 200007, 7, 1, 1, 1007);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300008, DATE '2026-11-08', 'Gotovinski kredit', 940000, 24, 7.0, 8.1, 42086.22, 'Trajni nalog', 200008, 8, 2, 2, 1008);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300009, DATE '2026-11-09', 'Gotovinski kredit', 2000000, 36, 7.5, 8.6, 62212.44, 'Trajni nalog', 200009, 9, 3, 1, 1009);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300010, DATE '2026-11-10', 'Gotovinski kredit', NULL, NULL, NULL, NULL, NULL, NULL, 200010, 10, 1, 3, 1010);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300011, DATE '2026-11-11', 'Gotovinski kredit', 1780000, 60, 8.5, 9.6, 36519.43, 'Trajni nalog', 200011, 1, 2, 1, 1011);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300012, DATE '2026-11-12', 'Gotovinski kredit', 460000, 24, 9.0, 10.1, 21014.98, 'Trajni nalog', 200012, 2, 3, 2, 1012);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300013, DATE '2026-11-13', 'Gotovinski kredit', 610000, 36, 9.5, 10.6, 19540.1, 'Trajni nalog', 200013, 3, 1, 1, 1001);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300014, DATE '2026-11-14', 'Gotovinski kredit', 860000, 48, 6.5, 7.6, 20394.86, 'Trajni nalog', 200014, 4, 2, 1, 1002);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300015, DATE '2026-11-01', 'Gotovinski kredit', 1140000, 60, 7.0, 8.1, 22573.37, 'Trajni nalog', 200015, 5, 3, 1, 1003);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300016, DATE '2026-11-02', 'Gotovinski kredit', 740000, 24, 7.5, 8.6, 33299.7, 'Trajni nalog', 200016, 6, 1, 2, 1004);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300017, DATE '2026-11-03', 'Gotovinski kredit', 1740000, 36, 8.0, 9.1, 54525.28, 'Trajni nalog', 200017, 7, 2, 1, 1005);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300018, DATE '2026-11-04', 'Gotovinski kredit', 1080000, 48, 8.5, 9.6, 26620.17, 'Trajni nalog', 200018, 8, 3, 1, 1006);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300019, DATE '2026-11-05', 'Gotovinski kredit', 1090000, 60, 9.0, 10.1, 22626.61, 'Trajni nalog', 200019, 9, 1, 1, 1007);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300020, DATE '2026-11-06', 'Gotovinski kredit', NULL, NULL, NULL, NULL, NULL, NULL, 200020, 10, 2, 3, 1008);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300021, DATE '2026-11-07', 'Gotovinski kredit', 1360000, 36, 6.5, 7.6, 41682.64, 'Trajni nalog', 200021, 1, 3, 1, 1009);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300022, DATE '2026-11-08', 'Gotovinski kredit', 1630000, 48, 7.0, 8.1, 39032.38, 'Trajni nalog', 200022, 2, 1, 1, 1010);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300023, DATE '2026-11-09', 'Gotovinski kredit', 2140000, 60, 7.5, 8.6, 42881.21, 'Trajni nalog', 200023, 3, 2, 1, 1011);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300024, DATE '2026-11-10', 'Gotovinski kredit', 500000, 24, 8.0, 9.1, 22613.65, 'Trajni nalog', 200024, 4, 3, 2, 1012);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300025, DATE '2026-11-11', 'Gotovinski kredit', 1000000, 36, 8.5, 9.6, 31567.54, 'Trajni nalog', 200025, 5, 1, 1, 1001);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300026, DATE '2026-11-12', 'Gotovinski kredit', 780000, 48, 9.0, 10.1, 19410.33, 'Trajni nalog', 200026, 6, 2, 1, 1002);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300027, DATE '2026-11-13', 'Gotovinski kredit', 780000, 60, 9.5, 10.6, 16381.45, 'Trajni nalog', 200027, 7, 3, 1, 1003);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300028, DATE '2026-11-14', 'Gotovinski kredit', 860000, 24, 6.5, 7.6, 38309.78, 'Trajni nalog', 200028, 8, 1, 2, 1004);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300029, DATE '2026-11-01', 'Gotovinski kredit', 780000, 36, 7.0, 8.1, 24084.14, 'Trajni nalog', 200029, 9, 2, 1, 1005);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300030, DATE '2026-11-02', 'Gotovinski kredit', NULL, NULL, NULL, NULL, NULL, NULL, 200030, 10, 3, 3, 1006);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300031, DATE '2026-11-03', 'Gotovinski kredit', 1700000, 60, 8.0, 9.1, 34469.87, 'Trajni nalog', 200031, 1, 1, 1, 1007);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300032, DATE '2026-11-04', 'Gotovinski kredit', 990000, 24, 8.5, 9.6, 45001.12, 'Trajni nalog', 200032, 2, 2, 2, 1008);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300033, DATE '2026-11-05', 'Gotovinski kredit', 2230000, 36, 9.0, 10.1, 70913.4, 'Trajni nalog', 200033, 3, 3, 1, 1009);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300034, DATE '2026-11-06', 'Gotovinski kredit', 1680000, 48, 9.5, 10.6, 42206.87, 'Trajni nalog', 200034, 4, 1, 1, 1010);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300035, DATE '2026-11-07', 'Gotovinski kredit', 1830000, 60, 6.5, 7.6, 35806.05, 'Trajni nalog', 200035, 5, 2, 1, 1011);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300036, DATE '2026-11-08', 'Gotovinski kredit', 540000, 24, 7.0, 8.1, 24177.19, 'Trajni nalog', 200036, 6, 3, 2, 1012);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300037, DATE '2026-11-09', 'Gotovinski kredit', 560000, 36, 7.5, 8.6, 17419.48, 'Trajni nalog', 200037, 7, 1, 1, 1001);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300038, DATE '2026-11-10', 'Gotovinski kredit', 850000, 48, 8.0, 9.1, 20750.98, 'Trajni nalog', 200038, 8, 2, 1, 1002);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300039, DATE '2026-11-11', 'Gotovinski kredit', 1030000, 60, 8.5, 9.6, 21132.03, 'Trajni nalog', 200039, 9, 3, 1, 1003);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300040, DATE '2026-11-12', 'Gotovinski kredit', NULL, NULL, NULL, NULL, NULL, NULL, 200040, 10, 1, 3, 1004);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300041, DATE '2026-11-13', 'Gotovinski kredit', 1800000, 36, 9.5, 10.6, 57659.31, 'Trajni nalog', 200041, 1, 2, 1, 1005);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300042, DATE '2026-11-14', 'Gotovinski kredit', 1010000, 48, 6.5, 7.6, 23952.1, 'Trajni nalog', 200042, 2, 3, 1, 1006);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300043, DATE '2026-11-01', 'Gotovinski kredit', 1450000, 60, 7.0, 8.1, 28711.74, 'Trajni nalog', 200043, 3, 1, 1, 1007);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300044, DATE '2026-11-02', 'Gotovinski kredit', 1480000, 24, 7.5, 8.6, 66599.4, 'Trajni nalog', 200044, 4, 2, 2, 1008);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300045, DATE '2026-11-03', 'Gotovinski kredit', 1180000, 36, 8.0, 9.1, 36976.91, 'Trajni nalog', 200045, 5, 3, 1, 1009);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300046, DATE '2026-11-04', 'Gotovinski kredit', 1750000, 48, 8.5, 9.6, 43134.53, 'Trajni nalog', 200046, 6, 1, 1, 1010);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300047, DATE '2026-11-05', 'Gotovinski kredit', 1780000, 60, 9.0, 10.1, 36949.87, 'Trajni nalog', 200047, 7, 2, 1, 1011);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300048, DATE '2026-11-06', 'Gotovinski kredit', 490000, 24, 9.5, 10.6, 22498.1, 'Trajni nalog', 200048, 8, 3, 2, 1012);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300049, DATE '2026-11-07', 'Gotovinski kredit', 1010000, 36, 6.5, 7.6, 30955.49, 'Trajni nalog', 200049, 9, 1, 1, 1001);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300050, DATE '2026-11-08', 'Gotovinski kredit', NULL, NULL, NULL, NULL, NULL, NULL, 200050, 10, 2, 3, 1002);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300051, DATE '2026-11-09', 'Gotovinski kredit', 900000, 60, 7.5, 8.6, 18034.15, 'Trajni nalog', 200051, 1, 3, 1, 1003);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300052, DATE '2026-11-10', 'Gotovinski kredit', 890000, 24, 8.0, 9.1, 40252.29, 'Trajni nalog', 200052, 2, 1, 2, 1004);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300053, DATE '2026-11-11', 'Gotovinski kredit', 1090000, 36, 8.5, 9.6, 34408.62, 'Trajni nalog', 200053, 3, 2, 1, 1005);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300054, DATE '2026-11-12', 'Gotovinski kredit', 1220000, 48, 9.0, 10.1, 30359.75, 'Trajni nalog', 200054, 4, 3, 1, 1006);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300055, DATE '2026-11-13', 'Gotovinski kredit', 1330000, 60, 9.5, 10.6, 27932.48, 'Trajni nalog', 200055, 5, 1, 1, 1007);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300056, DATE '2026-11-14', 'Gotovinski kredit', 1250000, 24, 6.5, 7.6, 55682.81, 'Trajni nalog', 200056, 6, 2, 2, 1008);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300057, DATE '2026-11-01', 'Gotovinski kredit', 2120000, 36, 7.0, 8.1, 65459.45, 'Trajni nalog', 200057, 7, 3, 1, 1009);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300058, DATE '2026-11-02', 'Gotovinski kredit', 1280000, 48, 7.5, 8.6, 30948.99, 'Trajni nalog', 200058, 8, 1, 1, 1010);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300059, DATE '2026-11-03', 'Gotovinski kredit', 1380000, 60, 8.0, 9.1, 27981.42, 'Trajni nalog', 200059, 9, 2, 1, 1011);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300060, DATE '2026-11-04', 'Gotovinski kredit', NULL, NULL, NULL, NULL, NULL, NULL, 200060, 10, 3, 3, 1012);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300061, DATE '2026-11-05', 'Gotovinski kredit', 610000, 36, 9.0, 10.1, 19397.84, 'Trajni nalog', 200061, 1, 1, 1, 1001);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300062, DATE '2026-11-06', 'Gotovinski kredit', 730000, 48, 9.5, 10.6, 18339.89, 'Trajni nalog', 200062, 2, 2, 1, 1002);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300063, DATE '2026-11-07', 'Gotovinski kredit', 940000, 60, 6.5, 7.6, 18392.18, 'Trajni nalog', 200063, 3, 3, 1, 1003);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300064, DATE '2026-11-08', 'Gotovinski kredit', 830000, 24, 7.0, 8.1, 37161.24, 'Trajni nalog', 200064, 4, 1, 2, 1004);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300065, DATE '2026-11-09', 'Gotovinski kredit', 1740000, 36, 7.5, 8.6, 54124.82, 'Trajni nalog', 200065, 5, 2, 1, 1005);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300066, DATE '2026-11-10', 'Gotovinski kredit', 920000, 48, 8.0, 9.1, 22459.89, 'Trajni nalog', 200066, 6, 3, 1, 1006);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300067, DATE '2026-11-11', 'Gotovinski kredit', 1090000, 60, 8.5, 9.6, 22363.02, 'Trajni nalog', 200067, 7, 1, 1, 1007);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300068, DATE '2026-11-12', 'Gotovinski kredit', 1220000, 24, 9.0, 10.1, 55735.39, 'Trajni nalog', 200068, 8, 2, 2, 1008);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300069, DATE '2026-11-13', 'Gotovinski kredit', 1330000, 36, 9.5, 10.6, 42603.82, 'Trajni nalog', 200069, 9, 3, 1, 1009);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300070, DATE '2026-11-14', 'Gotovinski kredit', NULL, NULL, NULL, NULL, NULL, NULL, 200070, 10, 1, 3, 1010);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300071, DATE '2026-11-01', 'Gotovinski kredit', 1860000, 60, 7.0, 8.1, 36830.23, 'Trajni nalog', 200071, 1, 2, 1, 1011);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300072, DATE '2026-11-02', 'Gotovinski kredit', 500000, 24, 7.5, 8.6, 22499.8, 'Trajni nalog', 200072, 2, 3, 2, 1012);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300073, DATE '2026-11-03', 'Gotovinski kredit', 1000000, 36, 8.0, 9.1, 31336.37, 'Trajni nalog', 200073, 3, 1, 1, 1001);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300074, DATE '2026-11-04', 'Gotovinski kredit', 670000, 48, 8.5, 9.6, 16514.36, 'Trajni nalog', 200074, 4, 2, 1, 1002);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300075, DATE '2026-11-05', 'Gotovinski kredit', 960000, 60, 9.0, 10.1, 19928.02, 'Trajni nalog', 200075, 5, 3, 1, 1003);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300076, DATE '2026-11-06', 'Gotovinski kredit', 1000000, 24, 9.5, 10.6, 45914.49, 'Trajni nalog', 200076, 6, 1, 2, 1004);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300077, DATE '2026-11-07', 'Gotovinski kredit', 940000, 36, 6.5, 7.6, 28810.06, 'Trajni nalog', 200077, 7, 2, 1, 1005);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300078, DATE '2026-11-08', 'Gotovinski kredit', 1140000, 48, 7.0, 8.1, 27298.72, 'Trajni nalog', 200078, 8, 3, 1, 1006);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300079, DATE '2026-11-09', 'Gotovinski kredit', 1650000, 60, 7.5, 8.6, 33062.62, 'Trajni nalog', 200079, 9, 1, 1, 1007);
INSERT INTO Odluka (brojOdluke,datumOdluke,vrstaProizvoda,odobreniIznos,rokMeseci,NKS,EKS,mesecnaRata,nacinOtplate,brojZahteva,idAnaliticara,idPredsednika,idStatusa,idMesta)
VALUES (300080, DATE '2026-11-10', 'Gotovinski kredit', NULL, NULL, NULL, NULL, NULL, NULL, 200080, 10, 2, 3, 1008);

COMMIT;
SET FEEDBACK ON

SELECT 'Odluka' AS tabela,COUNT(*) AS broj_redova FROM Odluka
UNION ALL SELECT 'KreditniAnaliticar',COUNT(*) FROM KreditniAnaliticar
UNION ALL SELECT 'PredsednikKreditnogOdbora',COUNT(*) FROM PredsednikKreditnogOdbora
UNION ALL SELECT 'KonacniStatus',COUNT(*) FROM KonacniStatus;

PROMPT === Pre denormalizacije: naziv statusa citamo preko JOIN-a ===

COLUMN nazivStatusa FORMAT A40
SELECT o.brojOdluke,o.datumOdluke,o.odobreniIznos,o.idStatusa,s.nazivStatusa
FROM Odluka o JOIN KonacniStatus s ON s.idStatusa=o.idStatusa
ORDER BY o.brojOdluke
FETCH FIRST 20 ROWS ONLY;
