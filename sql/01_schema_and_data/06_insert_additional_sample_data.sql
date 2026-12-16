SET SERVEROUTPUT ON
SET DEFINE OFF
SET FEEDBACK OFF
SET LINESIZE 220
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK


BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001, 'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

-- Opstina
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1001, 'Novi Sad');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1002, 'Subotica');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1003, 'Sombor');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1004, 'Zrenjanin');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1005, 'Pancevo');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1006, 'Kikinda');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1007, 'Vrbas');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1008, 'Backa Palanka');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1009, 'Ruma');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1010, 'Indjija');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1011, 'Stara Pazova');
INSERT INTO Opstina (idOpstine,nazivOpstine)
VALUES (1012, 'Sremska Mitrovica');

-- Mesto
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1001, 'Novi Sad', 1001);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1002, 'Subotica', 1002);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1003, 'Sombor', 1003);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1004, 'Zrenjanin', 1004);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1005, 'Pancevo', 1005);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1006, 'Kikinda', 1006);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1007, 'Vrbas', 1007);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1008, 'Backa Palanka', 1008);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1009, 'Ruma', 1009);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1010, 'Indjija', 1010);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1011, 'Stara Pazova', 1011);
INSERT INTO Mesto (idMesta,nazivMesta,idOpstine)
VALUES (1012, 'Sremska Mitrovica', 1012);

-- Poslodavac
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000001', '800000001', 'Sever Softver DOO', DATE '1995-02-07', 'Dositejeva', '8', 1001);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000002', '800000002', 'Sever Transport DOO', DATE '1995-03-16', 'Njegoseva', '15', 1002);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000003', '800000003', 'Sever Trgovina DOO', DATE '1995-04-22', 'Radnicka', '22', 1003);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000004', '800000004', 'Sever Gradnja DOO', DATE '1995-05-29', 'Kosovska', '29', 1004);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000005', '800000005', 'Sever Hrana DOO', DATE '1995-07-05', 'Jadranska', '36', 1005);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000006', '800000006', 'Sever Medika DOO', DATE '1995-08-11', 'Nikole Tesle', '43', 1006);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000007', '800000007', 'Sever Inzenjering DOO', DATE '1995-09-17', 'Branka Radicevica', '50', 1007);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000008', '800000008', 'Sever Servis DOO', DATE '1995-10-24', 'Dunavska', '57', 1008);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000009', '800000009', 'Dunav Softver DOO', DATE '1995-11-30', 'Sremska', '64', 1009);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000010', '800000010', 'Dunav Transport DOO', DATE '1996-01-06', 'Fruskogorska', '71', 1010);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000011', '800000011', 'Dunav Trgovina DOO', DATE '1996-02-12', 'Svetog Save', '78', 1011);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000012', '800000012', 'Dunav Gradnja DOO', DATE '1996-03-20', 'Zmaj Jovina', '85', 1012);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000013', '800000013', 'Dunav Hrana DOO', DATE '1996-04-26', 'Karadjordjeva', '92', 1001);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000014', '800000014', 'Dunav Medika DOO', DATE '1996-06-02', 'Zeleznicka', '99', 1002);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000015', '800000015', 'Dunav Inzenjering DOO', DATE '1996-07-09', 'Sumadijska', '106', 1003);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000016', '800000016', 'Dunav Servis DOO', DATE '1996-08-15', 'Vuka Karadzica', '113', 1004);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000017', '800000017', 'Panon Softver DOO', DATE '1996-09-21', 'Dositejeva', '120', 1005);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000018', '800000018', 'Panon Transport DOO', DATE '1996-10-28', 'Njegoseva', '127', 1006);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000019', '800000019', 'Panon Trgovina DOO', DATE '1996-12-04', 'Radnicka', '134', 1007);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000020', '800000020', 'Panon Gradnja DOO', DATE '1997-01-10', 'Kosovska', '141', 1008);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000021', '800000021', 'Panon Hrana DOO', DATE '1997-02-16', 'Jadranska', '148', 1009);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000022', '800000022', 'Panon Medika DOO', DATE '1997-03-25', 'Nikole Tesle', '155', 1010);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000023', '800000023', 'Panon Inzenjering DOO', DATE '1997-05-01', 'Branka Radicevica', '162', 1011);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000024', '800000024', 'Panon Servis DOO', DATE '1997-06-07', 'Dunavska', '169', 1012);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000025', '800000025', 'Tisa Softver DOO', DATE '1997-07-14', 'Sremska', '176', 1001);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000026', '800000026', 'Tisa Transport DOO', DATE '1997-08-20', 'Fruskogorska', '3', 1002);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000027', '800000027', 'Tisa Trgovina DOO', DATE '1997-09-26', 'Svetog Save', '10', 1003);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000028', '800000028', 'Tisa Gradnja DOO', DATE '1997-11-02', 'Zmaj Jovina', '17', 1004);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000029', '800000029', 'Tisa Hrana DOO', DATE '1997-12-09', 'Karadjordjeva', '24', 1005);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000030', '800000030', 'Tisa Medika DOO', DATE '1998-01-15', 'Zeleznicka', '31', 1006);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000031', '800000031', 'Tisa Inzenjering DOO', DATE '1998-02-21', 'Sumadijska', '38', 1007);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000032', '800000032', 'Tisa Servis DOO', DATE '1998-03-30', 'Vuka Karadzica', '45', 1008);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000033', '800000033', 'Sava Softver DOO', DATE '1998-05-06', 'Dositejeva', '52', 1009);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000034', '800000034', 'Sava Transport DOO', DATE '1998-06-12', 'Njegoseva', '59', 1010);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000035', '800000035', 'Sava Trgovina DOO', DATE '1998-07-19', 'Radnicka', '66', 1011);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000036', '800000036', 'Sava Gradnja DOO', DATE '1998-08-25', 'Kosovska', '73', 1012);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000037', '800000037', 'Sava Hrana DOO', DATE '1998-10-01', 'Jadranska', '80', 1001);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000038', '800000038', 'Sava Medika DOO', DATE '1998-11-07', 'Nikole Tesle', '87', 1002);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000039', '800000039', 'Sava Inzenjering DOO', DATE '1998-12-14', 'Branka Radicevica', '94', 1003);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000040', '800000040', 'Sava Servis DOO', DATE '1999-01-20', 'Dunavska', '101', 1004);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000041', '800000041', 'Horizont Softver DOO', DATE '1999-02-26', 'Sremska', '108', 1005);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000042', '800000042', 'Horizont Transport DOO', DATE '1999-04-04', 'Fruskogorska', '115', 1006);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000043', '800000043', 'Horizont Trgovina DOO', DATE '1999-05-11', 'Svetog Save', '122', 1007);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000044', '800000044', 'Horizont Gradnja DOO', DATE '1999-06-17', 'Zmaj Jovina', '129', 1008);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000045', '800000045', 'Horizont Hrana DOO', DATE '1999-07-24', 'Karadjordjeva', '136', 1009);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000046', '800000046', 'Horizont Medika DOO', DATE '1999-08-30', 'Zeleznicka', '143', 1010);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000047', '800000047', 'Horizont Inzenjering DOO', DATE '1999-10-06', 'Sumadijska', '150', 1011);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000048', '800000048', 'Horizont Servis DOO', DATE '1999-11-12', 'Vuka Karadzica', '157', 1012);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000049', '800000049', 'Javor Softver DOO', DATE '1999-12-19', 'Dositejeva', '164', 1001);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000050', '800000050', 'Javor Transport DOO', DATE '2000-01-25', 'Njegoseva', '171', 1002);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000051', '800000051', 'Javor Trgovina DOO', DATE '2000-03-02', 'Radnicka', '178', 1003);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000052', '800000052', 'Javor Gradnja DOO', DATE '2000-04-08', 'Kosovska', '5', 1004);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000053', '800000053', 'Javor Hrana DOO', DATE '2000-05-15', 'Jadranska', '12', 1005);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000054', '800000054', 'Javor Medika DOO', DATE '2000-06-21', 'Nikole Tesle', '19', 1006);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000055', '800000055', 'Javor Inzenjering DOO', DATE '2000-07-28', 'Branka Radicevica', '26', 1007);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000056', '800000056', 'Javor Servis DOO', DATE '2000-09-03', 'Dunavska', '33', 1008);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000057', '800000057', 'Most Softver DOO', DATE '2000-10-10', 'Sremska', '40', 1009);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000058', '800000058', 'Most Transport DOO', DATE '2000-11-16', 'Fruskogorska', '47', 1010);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000059', '800000059', 'Most Trgovina DOO', DATE '2000-12-23', 'Svetog Save', '54', 1011);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000060', '800000060', 'Most Gradnja DOO', DATE '2001-01-29', 'Zmaj Jovina', '61', 1012);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000061', '800000061', 'Most Hrana DOO', DATE '2001-03-07', 'Karadjordjeva', '68', 1001);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000062', '800000062', 'Most Medika DOO', DATE '2001-04-13', 'Zeleznicka', '75', 1002);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000063', '800000063', 'Most Inzenjering DOO', DATE '2001-05-20', 'Sumadijska', '82', 1003);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000064', '800000064', 'Most Servis DOO', DATE '2001-06-26', 'Vuka Karadzica', '89', 1004);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000065', '800000065', 'Lipa Softver DOO', DATE '2001-08-02', 'Dositejeva', '96', 1005);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000066', '800000066', 'Lipa Transport DOO', DATE '2001-09-08', 'Njegoseva', '103', 1006);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000067', '800000067', 'Lipa Trgovina DOO', DATE '2001-10-15', 'Radnicka', '110', 1007);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000068', '800000068', 'Lipa Gradnja DOO', DATE '2001-11-21', 'Kosovska', '117', 1008);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000069', '800000069', 'Lipa Hrana DOO', DATE '2001-12-28', 'Jadranska', '124', 1009);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000070', '800000070', 'Lipa Medika DOO', DATE '2002-02-03', 'Nikole Tesle', '131', 1010);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000071', '800000071', 'Lipa Inzenjering DOO', DATE '2002-03-12', 'Branka Radicevica', '138', 1011);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000072', '800000072', 'Lipa Servis DOO', DATE '2002-04-18', 'Dunavska', '145', 1012);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000073', '800000073', 'Izvor Softver DOO', DATE '2002-05-25', 'Sremska', '152', 1001);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000074', '800000074', 'Izvor Transport DOO', DATE '2002-07-01', 'Fruskogorska', '159', 1002);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000075', '800000075', 'Izvor Trgovina DOO', DATE '2002-08-07', 'Svetog Save', '166', 1003);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000076', '800000076', 'Izvor Gradnja DOO', DATE '2002-09-13', 'Zmaj Jovina', '173', 1004);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000077', '800000077', 'Izvor Hrana DOO', DATE '2002-10-20', 'Karadjordjeva', '180', 1005);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000078', '800000078', 'Izvor Medika DOO', DATE '2002-11-26', 'Zeleznicka', '7', 1006);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000079', '800000079', 'Izvor Inzenjering DOO', DATE '2003-01-02', 'Sumadijska', '14', 1007);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000080', '800000080', 'Izvor Servis DOO', DATE '2003-02-08', 'Vuka Karadzica', '21', 1008);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000081', '800000081', 'Kompas Softver DOO', DATE '2003-03-17', 'Dositejeva', '28', 1009);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000082', '800000082', 'Kompas Transport DOO', DATE '2003-04-23', 'Njegoseva', '35', 1010);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000083', '800000083', 'Kompas Trgovina DOO', DATE '2003-05-30', 'Radnicka', '42', 1011);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000084', '800000084', 'Kompas Gradnja DOO', DATE '2003-07-06', 'Kosovska', '49', 1012);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000085', '800000085', 'Kompas Hrana DOO', DATE '2003-08-12', 'Jadranska', '56', 1001);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000086', '800000086', 'Kompas Medika DOO', DATE '2003-09-18', 'Nikole Tesle', '63', 1002);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000087', '800000087', 'Kompas Inzenjering DOO', DATE '2003-10-25', 'Branka Radicevica', '70', 1003);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000088', '800000088', 'Kompas Servis DOO', DATE '2003-12-01', 'Dunavska', '77', 1004);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000089', '800000089', 'Atlas Softver DOO', DATE '2004-01-07', 'Sremska', '84', 1005);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000090', '800000090', 'Atlas Transport DOO', DATE '2004-02-13', 'Fruskogorska', '91', 1006);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000091', '800000091', 'Atlas Trgovina DOO', DATE '2004-03-21', 'Svetog Save', '98', 1007);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000092', '800000092', 'Atlas Gradnja DOO', DATE '2004-04-27', 'Zmaj Jovina', '105', 1008);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000093', '800000093', 'Atlas Hrana DOO', DATE '2004-06-03', 'Karadjordjeva', '112', 1009);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000094', '800000094', 'Atlas Medika DOO', DATE '2004-07-10', 'Zeleznicka', '119', 1010);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000095', '800000095', 'Atlas Inzenjering DOO', DATE '2004-08-16', 'Sumadijska', '126', 1011);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000096', '800000096', 'Atlas Servis DOO', DATE '2004-09-22', 'Vuka Karadzica', '133', 1012);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000097', '800000097', 'Orion Softver DOO', DATE '2004-10-29', 'Dositejeva', '140', 1001);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000098', '800000098', 'Orion Transport DOO', DATE '2004-12-05', 'Njegoseva', '147', 1002);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000099', '800000099', 'Orion Trgovina DOO', DATE '1995-01-14', 'Radnicka', '154', 1003);
INSERT INTO Poslodavac (mbPoslodavca,PIB,naziv,datumOsnivanja,ulica,broj,idMesta)
VALUES ('90000100', '800000100', 'Orion Gradnja DOO', DATE '1995-02-20', 'Kosovska', '161', 1004);

-- Klijent
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0101972001237', 'Petar', 'Milan', 'Petrovic', DATE '1972-01-01', 'M', 'Radnicka', '11', 1001);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1304972006230', 'Tamara', 'Milan', 'Vukovic', DATE '1972-04-13', 'Z', 'Fruskogorska', '54', 1002);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2507972001230', 'Bojan', 'Dejan', 'Vukovic', DATE '1972-07-25', 'M', 'Vuka Karadzica', '4', 1003);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0511972006232', 'Tamara', 'Ivan', 'Lazic', DATE '1972-11-05', 'Z', 'Sremska', '129', 1004);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1602973001233', 'Aleksandar', 'Bojan', 'Milenkovic', DATE '1973-02-16', 'M', 'Svetog Save', '65', 1005);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('3005973006234', 'Ivana', 'Ognjen', 'Ristic', DATE '1973-05-30', 'Z', 'Nikole Tesle', '162', 1006);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1009973001230', 'Luka', 'Milos', 'Petrovic', DATE '1973-09-10', 'M', 'Dunavska', '5', 1007);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2212973006236', 'Nina', 'Uros', 'Nikolic', DATE '1973-12-22', 'Z', 'Karadjordjeva', '136', 1008);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0404974001237', 'Milan', 'Jovan', 'Nikolic', DATE '1974-04-04', 'M', 'Dunavska', '151A', 1009);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1607974006230', 'Sanja', 'Uros', 'Stojanovic', DATE '1974-07-16', 'Z', 'Fruskogorska', '169', 1010);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2710974001238', 'Djordje', 'Vladimir', 'Petrovic', DATE '1974-10-27', 'M', 'Kosovska', '66', 1011);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0702975006233', 'Sara', 'Ivan', 'Milosevic', DATE '1975-02-07', 'Z', 'Sumadijska', '15', 1012);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2105975001230', 'Milan', 'Petar', 'Radovanovic', DATE '1975-05-21', 'M', 'Kosovska', '3', 1001);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0109975006230', 'Nevena', 'Jovan', 'Vasic', DATE '1975-09-01', 'Z', 'Dositejeva', '171', 1002);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1312975001232', 'Ivan', 'Vladimir', 'Djordjevic', DATE '1975-12-13', 'M', 'Zmaj Jovina', '152', 1003);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2503976006231', 'Jovana', 'Nemanja', 'Popovic', DATE '1976-03-25', 'Z', 'Zmaj Jovina', '54', 1004);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0607976001232', 'Stefan', 'Milos', 'Vukovic', DATE '1976-07-06', 'M', 'Sremska', '173', 1005);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1710976006233', 'Dragana', 'Filip', 'Mitrovic', DATE '1976-10-17', 'Z', 'Branka Radicevica', '52A', 1006);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2801977001234', 'Nikola', 'Milos', 'Ilic', DATE '1977-01-28', 'M', 'Kosovska', '16', 1007);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1105977006236', 'Jelena', 'Dejan', 'Savic', DATE '1977-05-11', 'Z', 'Njegoseva', '116', 1008);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2208977001231', 'Marko', 'Djordje', 'Dimitrijevic', DATE '1977-08-22', 'M', 'Sumadijska', '117', 1009);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0312977006238', 'Bojana', 'Milos', 'Pavlovic', DATE '1977-12-03', 'Z', 'Fruskogorska', '34', 1010);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1603978001238', 'Djordje', 'Dusan', 'Milosevic', DATE '1978-03-16', 'M', 'Zeleznicka', '130', 1011);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2706978006237', 'Aleksandra', 'Marko', 'Savic', DATE '1978-06-27', 'Z', 'Karadjordjeva', '26', 1012);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0810978001248', 'Djordje', 'Dragan', 'Djordjevic', DATE '1978-10-08', 'M', 'Branka Radicevica', '55', 1001);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1901979006234', 'Sanja', 'Petar', 'Mitrovic', DATE '1979-01-19', 'Z', 'Dositejeva', '19', 1002);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0205979001232', 'Aleksandar', 'Petar', 'Milosevic', DATE '1979-05-02', 'M', 'Nikole Tesle', '148A', 1003);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1308979006231', 'Jovana', 'Luka', 'Mitrovic', DATE '1979-08-13', 'Z', 'Vuka Karadzica', '162', 1004);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2411979001239', 'Dejan', 'Luka', 'Zivkovic', DATE '1979-11-24', 'M', 'Sremska', '155', 1005);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0603980006235', 'Marija', 'Djordje', 'Todorovic', DATE '1980-03-06', 'Z', 'Fruskogorska', '14', 1006);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1706980001230', 'Ognjen', 'Stefan', 'Ristic', DATE '1980-06-17', 'M', 'Dunavska', '143', 1007);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2809980006248', 'Maja', 'Djordje', 'Markovic', DATE '1980-09-28', 'Z', 'Njegoseva', '130', 1008);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0901981001238', 'Ivan', 'Jovan', 'Lazic', DATE '1981-01-09', 'M', 'Njegoseva', '75', 1009);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2204981006234', 'Ana', 'Luka', 'Matic', DATE '1981-04-22', 'Z', 'Dunavska', '51', 1010);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0308981001235', 'Dragan', 'Petar', 'Vasic', DATE '1981-08-03', 'M', 'Svetog Save', '77', 1011);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1411981006236', 'Aleksandra', 'Ognjen', 'Ilic', DATE '1981-11-14', 'Z', 'Dositejeva', '156A', 1012);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2502982001237', 'Stefan', 'Uros', 'Todorovic', DATE '1982-02-25', 'M', 'Zmaj Jovina', '36', 1001);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0806982006230', 'Sonja', 'Nemanja', 'Petrovic', DATE '1982-06-08', 'Z', 'Dositejeva', '103', 1002);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1909982001236', 'Petar', 'Dejan', 'Dimitrijevic', DATE '1982-09-19', 'M', 'Svetog Save', '139', 1003);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('3112982006248', 'Sara', 'Dusan', 'Stankovic', DATE '1982-12-31', 'Z', 'Fruskogorska', '148', 1004);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1304983001230', 'Nikola', 'Milan', 'Todorovic', DATE '1983-04-13', 'M', 'Sumadijska', '133', 1005);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2507983006234', 'Sara', 'Uros', 'Stevanovic', DATE '1983-07-25', 'Z', 'Dositejeva', '110', 1006);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0511983001232', 'Aleksandar', 'Uros', 'Simic', DATE '1983-11-05', 'M', 'Karadjordjeva', '44', 1007);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1602984006237', 'Teodora', 'Bojan', 'Kostic', DATE '1984-02-16', 'Z', 'Radnicka', '171', 1008);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2905984001231', 'Ivan', 'Uros', 'Stevanovic', DATE '1984-05-29', 'M', 'Vuka Karadzica', '71A', 1009);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0909984006231', 'Nina', 'Filip', 'Dimitrijevic', DATE '1984-09-09', 'Z', 'Sumadijska', '116', 1010);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2112984001231', 'Marko', 'Bojan', 'Vasic', DATE '1984-12-21', 'M', 'Radnicka', '12', 1011);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0304985006236', 'Marija', 'Luka', 'Vasic', DATE '1985-04-03', 'Z', 'Karadjordjeva', '78', 1012);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1507985001236', 'Uros', 'Djordje', 'Kovacevic', DATE '1985-07-15', 'M', 'Nikole Tesle', '100', 1001);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2610985006237', 'Andjela', 'Milan', 'Markovic', DATE '1985-10-26', 'Z', 'Njegoseva', '92', 1002);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0602986001239', 'Dragan', 'Petar', 'Ilic', DATE '1986-02-06', 'M', 'Fruskogorska', '141', 1003);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2005986006248', 'Milica', 'Milan', 'Popovic', DATE '1986-05-20', 'Z', 'Svetog Save', '69', 1004);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('3108986001235', 'Luka', 'Nemanja', 'Obradovic', DATE '1986-08-31', 'M', 'Radnicka', '41', 1005);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1212986006231', 'Nevena', 'Milan', 'Nikolic', DATE '1986-12-12', 'Z', 'Svetog Save', '85A', 1006);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2503987001231', 'Uros', 'Ivan', 'Kostic', DATE '1987-03-25', 'M', 'Dositejeva', '141', 1007);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0607987006236', 'Jovana', 'Djordje', 'Pavlovic', DATE '1987-07-06', 'Z', 'Dositejeva', '127', 1008);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1710987001233', 'Dragan', 'Milos', 'Vukovic', DATE '1987-10-17', 'M', 'Dositejeva', '128', 1009);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2801988006238', 'Andjela', 'Nikola', 'Popovic', DATE '1988-01-28', 'Z', 'Vuka Karadzica', '71', 1010);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1005988001231', 'Luka', 'Bojan', 'Ristic', DATE '1988-05-10', 'M', 'Nikole Tesle', '97', 1011);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2108988006230', 'Katarina', 'Filip', 'Zivkovic', DATE '1988-08-21', 'Z', 'Jadranska', '126', 1012);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0212988001233', 'Dragan', 'Milan', 'Obradovic', DATE '1988-12-02', 'M', 'Dunavska', '126', 1001);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1503989006237', 'Andjela', 'Jovan', 'Pavlovic', DATE '1989-03-15', 'Z', 'Njegoseva', '70', 1002);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2606989001232', 'Milos', 'Stefan', 'Vasic', DATE '1989-06-26', 'M', 'Dositejeva', '76A', 1003);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0710989006239', 'Maja', 'Filip', 'Vasic', DATE '1989-10-07', 'Z', 'Sremska', '122', 1004);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1801990001231', 'Filip', 'Bojan', 'Lazic', DATE '1990-01-18', 'M', 'Zmaj Jovina', '51', 1005);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0105990006233', 'Aleksandra', 'Marko', 'Markovic', DATE '1990-05-01', 'Z', 'Zeleznicka', '119', 1006);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1208990001239', 'Dusan', 'Bojan', 'Ilic', DATE '1990-08-12', 'M', 'Kosovska', '68', 1007);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2311990006248', 'Ivana', 'Petar', 'Djordjevic', DATE '1990-11-23', 'Z', 'Fruskogorska', '121', 1008);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0603991001235', 'Milan', 'Nikola', 'Vasic', DATE '1991-03-06', 'M', 'Sumadijska', '130', 1009);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1706991006234', 'Nevena', 'Dusan', 'Obradovic', DATE '1991-06-17', 'Z', 'Kosovska', '11', 1010);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2809991001248', 'Ivan', 'Stefan', 'Pavlovic', DATE '1991-09-28', 'M', 'Kosovska', '104', 1011);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0901992006231', 'Tamara', 'Dragan', 'Matic', DATE '1992-01-09', 'Z', 'Fruskogorska', '30A', 1012);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2104992001248', 'Petar', 'Djordje', 'Popovic', DATE '1992-04-21', 'M', 'Dositejeva', '33', 1001);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0208992006234', 'Nina', 'Vladimir', 'Simic', DATE '1992-08-02', 'Z', 'Kosovska', '134', 1002);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1311992001231', 'Dusan', 'Bojan', 'Mitrovic', DATE '1992-11-13', 'M', 'Dositejeva', '154', 1003);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2402993006236', 'Marija', 'Jovan', 'Milosevic', DATE '1993-02-24', 'Z', 'Njegoseva', '81', 1004);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0706993001236', 'Dejan', 'Petar', 'Simic', DATE '1993-06-07', 'M', 'Njegoseva', '168', 1005);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1809993006235', 'Vesna', 'Filip', 'Obradovic', DATE '1993-09-18', 'Z', 'Kosovska', '152', 1006);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('3012993001235', 'Dejan', 'Nikola', 'Markovic', DATE '1993-12-30', 'M', 'Nikole Tesle', '48', 1007);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1204994006248', 'Jelena', 'Nemanja', 'Ilic', DATE '1994-04-12', 'Z', 'Vuka Karadzica', '13', 1008);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2407994001248', 'Bojan', 'Milos', 'Ilic', DATE '1994-07-24', 'M', 'Svetog Save', '177A', 1009);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0411994006231', 'Nina', 'Milan', 'Markovic', DATE '1994-11-04', 'Z', 'Vuka Karadzica', '142', 1010);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1502995001232', 'Vladimir', 'Milos', 'Dimitrijevic', DATE '1995-02-15', 'M', 'Branka Radicevica', '144', 1011);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2905995006235', 'Andjela', 'Bojan', 'Stankovic', DATE '1995-05-29', 'Z', 'Svetog Save', '134', 1012);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0909995001231', 'Filip', 'Dragan', 'Ristic', DATE '1995-09-09', 'M', 'Branka Radicevica', '117', 1001);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2112995006235', 'Vesna', 'Djordje', 'Nikolic', DATE '1995-12-21', 'Z', 'Dunavska', '117', 1002);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0204996001231', 'Filip', 'Dragan', 'Matic', DATE '1996-04-02', 'M', 'Sremska', '37', 1003);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1407996006235', 'Ivana', 'Uros', 'Zivkovic', DATE '1996-07-14', 'Z', 'Zeleznicka', '91', 1004);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2510996001232', 'Dejan', 'Stefan', 'Ristic', DATE '1996-10-25', 'M', 'Branka Radicevica', '173', 1005);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0502997006238', 'Nina', 'Milos', 'Jovanovic', DATE '1997-02-05', 'Z', 'Vuka Karadzica', '115A', 1006);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1905997001237', 'Nikola', 'Dusan', 'Jovanovic', DATE '1997-05-19', 'M', 'Njegoseva', '148', 1007);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('3008997006234', 'Andjela', 'Stefan', 'Kostic', DATE '1997-08-30', 'Z', 'Kosovska', '64', 1008);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1112997001237', 'Marko', 'Filip', 'Jovanovic', DATE '1997-12-11', 'M', 'Svetog Save', '85', 1009);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2403998006230', 'Vesna', 'Petar', 'Dimitrijevic', DATE '1998-03-24', 'Z', 'Njegoseva', '12', 1010);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0507998001231', 'Ognjen', 'Bojan', 'Obradovic', DATE '1998-07-05', 'M', 'Jadranska', '121', 1011);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1610998006232', 'Sanja', 'Nemanja', 'Jovanovic', DATE '1998-10-16', 'Z', 'Njegoseva', '19', 1012);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2701999001233', 'Nikola', 'Filip', 'Stojanovic', DATE '1999-01-27', 'M', 'Radnicka', '36', 1001);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('1005999006235', 'Aleksandra', 'Vladimir', 'Popovic', DATE '1999-05-10', 'Z', 'Vuka Karadzica', '11', 1002);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('2108999001230', 'Bojan', 'Nemanja', 'Savic', DATE '1999-08-21', 'M', 'Zmaj Jovina', '40A', 1003);
INSERT INTO Klijent (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
VALUES ('0212999006237', 'Sanja', 'Stefan', 'Petrovic', DATE '1999-12-02', 'Z', 'Sremska', '14', 1004);

-- TekuciRacun
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000000121', 'Raiffeisen banka', '0101972001237');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000000218', 'Raiffeisen banka', '1304972006230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000000315', 'Raiffeisen banka', '2507972001230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000000412', 'Raiffeisen banka', '0511972006232');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000000509', 'Raiffeisen banka', '1602973001233');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000000606', 'Raiffeisen banka', '3005973006234');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000000703', 'Raiffeisen banka', '1009973001230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000000897', 'Raiffeisen banka', '2212973006236');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000000994', 'Raiffeisen banka', '0404974001237');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001091', 'Raiffeisen banka', '1607974006230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001188', 'Raiffeisen banka', '2710974001238');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001285', 'Raiffeisen banka', '0702975006233');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001382', 'Raiffeisen banka', '2105975001230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001479', 'Raiffeisen banka', '0109975006230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001576', 'Raiffeisen banka', '1312975001232');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001673', 'Raiffeisen banka', '2503976006231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001770', 'Raiffeisen banka', '0607976001232');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001867', 'Raiffeisen banka', '1710976006233');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000001964', 'Raiffeisen banka', '2801977001234');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002061', 'Raiffeisen banka', '1105977006236');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002158', 'Raiffeisen banka', '2208977001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002255', 'Raiffeisen banka', '0312977006238');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002352', 'Raiffeisen banka', '1603978001238');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002449', 'Raiffeisen banka', '2706978006237');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002546', 'Raiffeisen banka', '0810978001248');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002643', 'Raiffeisen banka', '1901979006234');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002740', 'Raiffeisen banka', '0205979001232');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002837', 'Raiffeisen banka', '1308979006231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000002934', 'Raiffeisen banka', '2411979001239');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003031', 'Raiffeisen banka', '0603980006235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003128', 'Raiffeisen banka', '1706980001230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003225', 'Raiffeisen banka', '2809980006248');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003322', 'Raiffeisen banka', '0901981001238');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003419', 'Raiffeisen banka', '2204981006234');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003516', 'Raiffeisen banka', '0308981001235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003613', 'Raiffeisen banka', '1411981006236');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003710', 'Raiffeisen banka', '2502982001237');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003807', 'Raiffeisen banka', '0806982006230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000003904', 'Raiffeisen banka', '1909982001236');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004098', 'Raiffeisen banka', '3112982006248');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004195', 'Raiffeisen banka', '1304983001230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004292', 'Raiffeisen banka', '2507983006234');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004389', 'Raiffeisen banka', '0511983001232');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004486', 'Raiffeisen banka', '1602984006237');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004583', 'Raiffeisen banka', '2905984001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004680', 'Raiffeisen banka', '0909984006231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004777', 'Raiffeisen banka', '2112984001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004874', 'Raiffeisen banka', '0304985006236');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000004971', 'Raiffeisen banka', '1507985001236');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005068', 'Raiffeisen banka', '2610985006237');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005165', 'Raiffeisen banka', '0602986001239');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005262', 'Raiffeisen banka', '2005986006248');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005359', 'Raiffeisen banka', '3108986001235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005456', 'Raiffeisen banka', '1212986006231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005553', 'Raiffeisen banka', '2503987001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005650', 'Raiffeisen banka', '0607987006236');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005747', 'Raiffeisen banka', '1710987001233');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005844', 'Raiffeisen banka', '2801988006238');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000005941', 'Raiffeisen banka', '1005988001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006038', 'Raiffeisen banka', '2108988006230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006135', 'Raiffeisen banka', '0212988001233');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006232', 'Raiffeisen banka', '1503989006237');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006329', 'Raiffeisen banka', '2606989001232');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006426', 'Raiffeisen banka', '0710989006239');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006523', 'Raiffeisen banka', '1801990001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006620', 'Raiffeisen banka', '0105990006233');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006717', 'Raiffeisen banka', '1208990001239');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006814', 'Raiffeisen banka', '2311990006248');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000006911', 'Raiffeisen banka', '0603991001235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007008', 'Raiffeisen banka', '1706991006234');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007105', 'Raiffeisen banka', '2809991001248');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007202', 'Raiffeisen banka', '0901992006231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007396', 'Raiffeisen banka', '2104992001248');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007493', 'Raiffeisen banka', '0208992006234');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007590', 'Raiffeisen banka', '1311992001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007687', 'Raiffeisen banka', '2402993006236');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007784', 'Raiffeisen banka', '0706993001236');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007881', 'Raiffeisen banka', '1809993006235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000007978', 'Raiffeisen banka', '3012993001235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008075', 'Raiffeisen banka', '1204994006248');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008172', 'Raiffeisen banka', '2407994001248');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008269', 'Raiffeisen banka', '0411994006231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008366', 'Raiffeisen banka', '1502995001232');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008463', 'Raiffeisen banka', '2905995006235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008560', 'Raiffeisen banka', '0909995001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008657', 'Raiffeisen banka', '2112995006235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008754', 'Raiffeisen banka', '0204996001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008851', 'Raiffeisen banka', '1407996006235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000008948', 'Raiffeisen banka', '2510996001232');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009045', 'Raiffeisen banka', '0502997006238');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009142', 'Raiffeisen banka', '1905997001237');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009239', 'Raiffeisen banka', '3008997006234');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009336', 'Raiffeisen banka', '1112997001237');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009433', 'Raiffeisen banka', '2403998006230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009530', 'Raiffeisen banka', '0507998001231');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009627', 'Raiffeisen banka', '1610998006232');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009724', 'Raiffeisen banka', '2701999001233');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009821', 'Raiffeisen banka', '1005999006235');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000009918', 'Raiffeisen banka', '2108999001230');
INSERT INTO TekuciRacun (brojRacuna,bankaRacuna,JMBG)
VALUES ('265700000000010015', 'Raiffeisen banka', '0212999006237');

-- Zaposlenje
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0101972001237', '90000038', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-01-13', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0101972001237', '90000001', 'Na neodredjeno', DATE '2024-01-14', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1304972006230', '90000039', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-01-26', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1304972006230', '90000002', 'Na neodredjeno', DATE '2024-01-27', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2507972001230', '90000040', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-02-08', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2507972001230', '90000003', 'Na neodredjeno', DATE '2024-02-09', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0511972006232', '90000041', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-02-21', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0511972006232', '90000004', 'Na odredjeno', DATE '2024-02-22', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1602973001233', '90000042', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-03-05', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1602973001233', '90000005', 'Na neodredjeno', DATE '2024-03-06', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3005973006234', '90000043', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-03-18', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3005973006234', '90000006', 'Na neodredjeno', DATE '2024-03-19', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1009973001230', '90000044', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-03-31', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1009973001230', '90000007', 'Na neodredjeno', DATE '2024-04-01', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2212973006236', '90000045', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-04-13', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2212973006236', '90000008', 'Na odredjeno', DATE '2024-04-14', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0404974001237', '90000046', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-04-26', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0404974001237', '90000009', 'Na neodredjeno', DATE '2024-04-27', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1607974006230', '90000047', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-05-09', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1607974006230', '90000010', 'Na neodredjeno', DATE '2024-05-10', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2710974001238', '90000048', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-05-22', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2710974001238', '90000011', 'Na neodredjeno', DATE '2024-05-23', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0702975006233', '90000049', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-06-04', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0702975006233', '90000012', 'Na odredjeno', DATE '2024-06-05', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2105975001230', '90000050', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-06-17', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2105975001230', '90000013', 'Na neodredjeno', DATE '2024-06-18', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0109975006230', '90000051', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-06-30', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0109975006230', '90000014', 'Na neodredjeno', DATE '2024-07-01', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1312975001232', '90000052', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-07-13', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1312975001232', '90000015', 'Na neodredjeno', DATE '2024-07-14', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2503976006231', '90000053', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-07-26', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2503976006231', '90000016', 'Na odredjeno', DATE '2024-07-27', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0607976001232', '90000054', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-08-08', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0607976001232', '90000017', 'Na neodredjeno', DATE '2024-08-09', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1710976006233', '90000055', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-08-21', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1710976006233', '90000018', 'Na neodredjeno', DATE '2024-08-22', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2801977001234', '90000056', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-09-03', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2801977001234', '90000019', 'Na neodredjeno', DATE '2024-09-04', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1105977006236', '90000057', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-09-16', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1105977006236', '90000020', 'Na odredjeno', DATE '2024-09-17', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2208977001231', '90000058', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-09-29', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2208977001231', '90000021', 'Na neodredjeno', DATE '2024-09-30', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0312977006238', '90000059', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-10-12', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0312977006238', '90000022', 'Na neodredjeno', DATE '2024-10-13', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1603978001238', '90000060', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-10-25', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1603978001238', '90000023', 'Na neodredjeno', DATE '2024-10-26', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2706978006237', '90000061', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-11-07', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2706978006237', '90000024', 'Na odredjeno', DATE '2024-11-08', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0810978001248', '90000062', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-11-20', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0810978001248', '90000025', 'Na neodredjeno', DATE '2024-11-21', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1901979006234', '90000063', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-12-03', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1901979006234', '90000026', 'Na neodredjeno', DATE '2024-12-04', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0205979001232', '90000064', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-12-16', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0205979001232', '90000027', 'Na neodredjeno', DATE '2024-12-17', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1308979006231', '90000065', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-12-29', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1308979006231', '90000028', 'Na odredjeno', DATE '2024-12-30', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2411979001239', '90000066', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-01-11', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2411979001239', '90000029', 'Na neodredjeno', DATE '2025-01-12', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0603980006235', '90000067', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-01-24', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0603980006235', '90000030', 'Na neodredjeno', DATE '2025-01-25', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1706980001230', '90000068', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-02-06', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1706980001230', '90000031', 'Na neodredjeno', DATE '2025-02-07', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2809980006248', '90000069', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-02-19', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2809980006248', '90000032', 'Na odredjeno', DATE '2025-02-20', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0901981001238', '90000070', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-03-04', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0901981001238', '90000033', 'Na neodredjeno', DATE '2025-03-05', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2204981006234', '90000071', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-03-17', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2204981006234', '90000034', 'Na neodredjeno', DATE '2025-03-18', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0308981001235', '90000072', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-03-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0308981001235', '90000035', 'Na neodredjeno', DATE '2025-03-31', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1411981006236', '90000073', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-04-12', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1411981006236', '90000036', 'Na odredjeno', DATE '2025-04-13', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2502982001237', '90000074', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-04-25', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2502982001237', '90000037', 'Na neodredjeno', DATE '2025-04-26', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0806982006230', '90000075', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-05-08', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0806982006230', '90000038', 'Na neodredjeno', DATE '2025-05-09', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1909982001236', '90000076', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-05-21', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1909982001236', '90000039', 'Na neodredjeno', DATE '2025-05-22', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3112982006248', '90000077', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-06-03', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3112982006248', '90000040', 'Na odredjeno', DATE '2025-06-04', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1304983001230', '90000078', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-06-16', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1304983001230', '90000041', 'Na neodredjeno', DATE '2025-06-17', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2507983006234', '90000079', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-06-29', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2507983006234', '90000042', 'Na neodredjeno', DATE '2025-06-30', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0511983001232', '90000080', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-07-12', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0511983001232', '90000043', 'Na neodredjeno', DATE '2025-07-13', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1602984006237', '90000081', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-07-25', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1602984006237', '90000044', 'Na odredjeno', DATE '2025-07-26', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2905984001231', '90000082', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-08-07', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2905984001231', '90000045', 'Na neodredjeno', DATE '2025-08-08', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0909984006231', '90000083', 'Na neodredjeno', DATE '2010-01-01', DATE '2025-08-20', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0909984006231', '90000046', 'Na neodredjeno', DATE '2025-08-21', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2112984001231', '90000084', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-01-11', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2112984001231', '90000047', 'Na neodredjeno', DATE '2024-01-12', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0304985006236', '90000085', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-01-24', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0304985006236', '90000048', 'Na odredjeno', DATE '2024-01-25', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1507985001236', '90000086', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-02-06', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1507985001236', '90000049', 'Na neodredjeno', DATE '2024-02-07', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2610985006237', '90000087', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-02-19', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2610985006237', '90000050', 'Na neodredjeno', DATE '2024-02-20', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0602986001239', '90000088', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-03-03', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0602986001239', '90000051', 'Na neodredjeno', DATE '2024-03-04', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2005986006248', '90000089', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-03-16', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2005986006248', '90000052', 'Na odredjeno', DATE '2024-03-17', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3108986001235', '90000090', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-03-29', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3108986001235', '90000053', 'Na neodredjeno', DATE '2024-03-30', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1212986006231', '90000091', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-04-11', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1212986006231', '90000054', 'Na neodredjeno', DATE '2024-04-12', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2503987001231', '90000092', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-04-24', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2503987001231', '90000055', 'Na neodredjeno', DATE '2024-04-25', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0607987006236', '90000093', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-05-07', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0607987006236', '90000056', 'Na odredjeno', DATE '2024-05-08', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1710987001233', '90000094', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-05-20', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1710987001233', '90000057', 'Na neodredjeno', DATE '2024-05-21', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2801988006238', '90000095', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-06-02', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2801988006238', '90000058', 'Na neodredjeno', DATE '2024-06-03', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1005988001231', '90000096', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-06-15', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1005988001231', '90000059', 'Na neodredjeno', DATE '2024-06-16', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2108988006230', '90000097', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-06-28', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2108988006230', '90000060', 'Na odredjeno', DATE '2024-06-29', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0212988001233', '90000098', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-07-11', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0212988001233', '90000061', 'Na neodredjeno', DATE '2024-07-12', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1503989006237', '90000099', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-07-24', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1503989006237', '90000062', 'Na neodredjeno', DATE '2024-07-25', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2606989001232', '90000100', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-08-06', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2606989001232', '90000063', 'Na neodredjeno', DATE '2024-08-07', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0710989006239', '90000001', 'Na neodredjeno', DATE '2010-01-01', DATE '2024-08-19', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0710989006239', '90000064', 'Na odredjeno', DATE '2024-08-20', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1801990001231', '90000002', 'Na neodredjeno', DATE '2010-01-18', DATE '2024-09-01', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1801990001231', '90000065', 'Na neodredjeno', DATE '2024-09-02', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0105990006233', '90000003', 'Na neodredjeno', DATE '2010-05-01', DATE '2024-09-14', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0105990006233', '90000066', 'Na neodredjeno', DATE '2024-09-15', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1208990001239', '90000004', 'Na neodredjeno', DATE '2010-08-12', DATE '2024-09-27', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1208990001239', '90000067', 'Na neodredjeno', DATE '2024-09-28', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2311990006248', '90000005', 'Na neodredjeno', DATE '2010-11-23', DATE '2024-10-10', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2311990006248', '90000068', 'Na odredjeno', DATE '2024-10-11', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0603991001235', '90000006', 'Na neodredjeno', DATE '2011-03-06', DATE '2024-10-23', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0603991001235', '90000069', 'Na neodredjeno', DATE '2024-10-24', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1706991006234', '90000007', 'Na neodredjeno', DATE '2011-06-17', DATE '2024-11-05', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1706991006234', '90000070', 'Na neodredjeno', DATE '2024-11-06', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2809991001248', '90000008', 'Na neodredjeno', DATE '2011-09-28', DATE '2024-11-18', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2809991001248', '90000071', 'Na neodredjeno', DATE '2024-11-19', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0901992006231', '90000009', 'Na neodredjeno', DATE '2012-01-09', DATE '2024-12-01', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0901992006231', '90000072', 'Na odredjeno', DATE '2024-12-02', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2104992001248', '90000010', 'Na neodredjeno', DATE '2012-04-21', DATE '2024-12-14', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2104992001248', '90000073', 'Na neodredjeno', DATE '2024-12-15', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0208992006234', '90000011', 'Na neodredjeno', DATE '2012-08-02', DATE '2024-12-27', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0208992006234', '90000074', 'Na neodredjeno', DATE '2024-12-28', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1311992001231', '90000012', 'Na neodredjeno', DATE '2012-11-13', DATE '2025-01-09', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1311992001231', '90000075', 'Na neodredjeno', DATE '2025-01-10', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2402993006236', '90000013', 'Na neodredjeno', DATE '2013-02-24', DATE '2025-01-22', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2402993006236', '90000076', 'Na odredjeno', DATE '2025-01-23', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0706993001236', '90000014', 'Na neodredjeno', DATE '2013-06-07', DATE '2025-02-04', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0706993001236', '90000077', 'Na neodredjeno', DATE '2025-02-05', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1809993006235', '90000015', 'Na neodredjeno', DATE '2013-09-18', DATE '2025-02-17', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1809993006235', '90000078', 'Na neodredjeno', DATE '2025-02-18', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3012993001235', '90000016', 'Na neodredjeno', DATE '2013-12-30', DATE '2025-03-02', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3012993001235', '90000079', 'Na neodredjeno', DATE '2025-03-03', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1204994006248', '90000017', 'Na neodredjeno', DATE '2014-04-12', DATE '2025-03-15', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1204994006248', '90000080', 'Na odredjeno', DATE '2025-03-16', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2407994001248', '90000018', 'Na neodredjeno', DATE '2014-07-24', DATE '2025-03-28', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2407994001248', '90000081', 'Na neodredjeno', DATE '2025-03-29', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0411994006231', '90000019', 'Na neodredjeno', DATE '2014-11-04', DATE '2025-04-10', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0411994006231', '90000082', 'Na neodredjeno', DATE '2025-04-11', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1502995001232', '90000020', 'Na neodredjeno', DATE '2015-02-15', DATE '2025-04-23', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1502995001232', '90000083', 'Na neodredjeno', DATE '2025-04-24', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2905995006235', '90000021', 'Na neodredjeno', DATE '2015-05-29', DATE '2025-05-06', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2905995006235', '90000084', 'Na odredjeno', DATE '2025-05-07', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0909995001231', '90000022', 'Na neodredjeno', DATE '2015-09-09', DATE '2025-05-19', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0909995001231', '90000085', 'Na neodredjeno', DATE '2025-05-20', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2112995006235', '90000023', 'Na neodredjeno', DATE '2015-12-21', DATE '2025-06-01', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2112995006235', '90000086', 'Na neodredjeno', DATE '2025-06-02', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0204996001231', '90000024', 'Na neodredjeno', DATE '2016-04-02', DATE '2025-06-14', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0204996001231', '90000087', 'Na neodredjeno', DATE '2025-06-15', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1407996006235', '90000025', 'Na neodredjeno', DATE '2016-07-14', DATE '2025-06-27', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1407996006235', '90000088', 'Na odredjeno', DATE '2025-06-28', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2510996001232', '90000026', 'Na neodredjeno', DATE '2016-10-25', DATE '2025-07-10', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2510996001232', '90000089', 'Na neodredjeno', DATE '2025-07-11', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0502997006238', '90000027', 'Na neodredjeno', DATE '2017-02-05', DATE '2025-07-23', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0502997006238', '90000090', 'Na neodredjeno', DATE '2025-07-24', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1905997001237', '90000028', 'Na neodredjeno', DATE '2017-05-19', DATE '2025-08-05', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1905997001237', '90000091', 'Na neodredjeno', DATE '2025-08-06', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3008997006234', '90000029', 'Na neodredjeno', DATE '2017-08-30', DATE '2025-08-18', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('3008997006234', '90000092', 'Na odredjeno', DATE '2025-08-19', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1112997001237', '90000030', 'Na neodredjeno', DATE '2017-12-11', DATE '2024-01-09', 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1112997001237', '90000093', 'Na neodredjeno', DATE '2024-01-10', NULL, 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2403998006230', '90000031', 'Na neodredjeno', DATE '2018-03-24', DATE '2024-01-22', 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2403998006230', '90000094', 'Na neodredjeno', DATE '2024-01-23', NULL, 'Medicinski tehnicar', 'Medicinski tehnicar');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0507998001231', '90000032', 'Na neodredjeno', DATE '2018-07-05', DATE '2024-02-04', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0507998001231', '90000095', 'Na neodredjeno', DATE '2024-02-05', NULL, 'Masinski inzenjer', 'Projektant');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1610998006232', '90000033', 'Na neodredjeno', DATE '2018-10-16', DATE '2024-02-17', 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1610998006232', '90000096', 'Na odredjeno', DATE '2024-02-18', DATE '2027-06-30', 'Elektrotehnicar', 'Serviser');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2701999001233', '90000034', 'Na neodredjeno', DATE '2019-01-27', DATE '2024-03-01', 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2701999001233', '90000097', 'Na neodredjeno', DATE '2024-03-02', NULL, 'Softverski inzenjer', 'Programer');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1005999006235', '90000035', 'Na neodredjeno', DATE '2019-05-10', DATE '2024-03-14', 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('1005999006235', '90000098', 'Na neodredjeno', DATE '2024-03-15', NULL, 'Vozac', 'Vozac dostave');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2108999001230', '90000036', 'Na neodredjeno', DATE '2019-08-21', DATE '2024-03-27', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('2108999001230', '90000099', 'Na neodredjeno', DATE '2024-03-28', NULL, 'Komercijalista', 'Prodajni savetnik');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0212999006237', '90000037', 'Na neodredjeno', DATE '2019-12-02', DATE '2024-04-09', 'Prehrambeni tehnicar', 'Kontrolor kvaliteta');
INSERT INTO Zaposlenje (JMBG,mbPoslodavca,vrstaRadnogOdnosa,pocetakRadnogOdnosa,istekRadnogOdnosa,zanimanje,pozicija)
VALUES ('0212999006237', '90000100', 'Na odredjeno', DATE '2024-04-10', DATE '2027-06-30', 'Gradjevinski tehnicar', 'Tehnicar na gradilistu');

-- PodatakOPrimanju
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100001, 174500, '265700000000000121', 'Raiffeisen banka', '0101972001237', '90000001');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100002, 112500, '265700000000000218', 'Raiffeisen banka', '1304972006230', '90000002');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100003, 106000, '265700000000000315', 'Raiffeisen banka', '2507972001230', '90000003');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100004, 132500, '265700000000000412', 'Raiffeisen banka', '0511972006232', '90000004');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100005, 96000, '265700000000000509', 'Raiffeisen banka', '1602973001233', '90000005');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100006, 113500, '265700000000000606', 'Raiffeisen banka', '3005973006234', '90000006');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100007, 109500, '265700000000000703', 'Raiffeisen banka', '1009973001230', '90000007');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100008, 81000, '265700000000000897', 'Raiffeisen banka', '2212973006236', '90000008');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100009, 142500, '265700000000000994', 'Raiffeisen banka', '0404974001237', '90000009');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100010, 108000, '265700000000001091', 'Raiffeisen banka', '1607974006230', '90000010');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100011, 111000, '265700000000001188', 'Raiffeisen banka', '2710974001238', '90000011');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100012, 101500, '265700000000001285', 'Raiffeisen banka', '0702975006233', '90000012');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100013, 101000, '265700000000001382', 'Raiffeisen banka', '2105975001230', '90000013');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100014, 123500, '265700000000001479', 'Raiffeisen banka', '0109975006230', '90000014');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100015, 142000, '265700000000001576', 'Raiffeisen banka', '1312975001232', '90000015');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100016, 91000, '265700000000001673', 'Raiffeisen banka', '2503976006231', '90000016');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100017, 174000, '265700000000001770', 'Raiffeisen banka', '0607976001232', '90000017');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100018, 98500, '265700000000001867', 'Raiffeisen banka', '1710976006233', '90000018');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100019, 91000, '265700000000001964', 'Raiffeisen banka', '2801977001234', '90000019');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100020, 104500, '265700000000002061', 'Raiffeisen banka', '1105977006236', '90000020');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100021, 97000, '265700000000002158', 'Raiffeisen banka', '2208977001231', '90000021');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100022, 108500, '265700000000002255', 'Raiffeisen banka', '0312977006238', '90000022');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100023, 134000, '265700000000002352', 'Raiffeisen banka', '1603978001238', '90000023');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100024, 109500, '265700000000002449', 'Raiffeisen banka', '2706978006237', '90000024');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100025, 166500, '265700000000002546', 'Raiffeisen banka', '0810978001248', '90000025');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100026, 112000, '265700000000002643', 'Raiffeisen banka', '1901979006234', '90000026');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100027, 97500, '265700000000002740', 'Raiffeisen banka', '0205979001232', '90000027');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100028, 107000, '265700000000002837', 'Raiffeisen banka', '1308979006231', '90000028');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100029, 77500, '265700000000002934', 'Raiffeisen banka', '2411979001239', '90000029');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100030, 105000, '265700000000003031', 'Raiffeisen banka', '0603980006235', '90000030');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100031, 142000, '265700000000003128', 'Raiffeisen banka', '1706980001230', '90000031');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100032, 85000, '265700000000003225', 'Raiffeisen banka', '2809980006248', '90000032');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100033, 159000, '265700000000003322', 'Raiffeisen banka', '0901981001238', '90000033');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100034, 112000, '265700000000003419', 'Raiffeisen banka', '2204981006234', '90000034');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100035, 114500, '265700000000003516', 'Raiffeisen banka', '0308981001235', '90000035');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100036, 120500, '265700000000003613', 'Raiffeisen banka', '1411981006236', '90000036');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100037, 93500, '265700000000003710', 'Raiffeisen banka', '2502982001237', '90000037');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100038, 121000, '265700000000003807', 'Raiffeisen banka', '0806982006230', '90000038');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100039, 128500, '265700000000003904', 'Raiffeisen banka', '1909982001236', '90000039');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100040, 94500, '265700000000004098', 'Raiffeisen banka', '3112982006248', '90000040');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100041, 179500, '265700000000004195', 'Raiffeisen banka', '1304983001230', '90000041');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100042, 91500, '265700000000004292', 'Raiffeisen banka', '2507983006234', '90000042');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100043, 121000, '265700000000004389', 'Raiffeisen banka', '0511983001232', '90000043');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100044, 126500, '265700000000004486', 'Raiffeisen banka', '1602984006237', '90000044');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100045, 84500, '265700000000004583', 'Raiffeisen banka', '2905984001231', '90000045');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100046, 116500, '265700000000004680', 'Raiffeisen banka', '0909984006231', '90000046');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100047, 111500, '265700000000004777', 'Raiffeisen banka', '2112984001231', '90000047');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100048, 109000, '265700000000004874', 'Raiffeisen banka', '0304985006236', '90000048');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100049, 168000, '265700000000004971', 'Raiffeisen banka', '1507985001236', '90000049');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100050, 100500, '265700000000005068', 'Raiffeisen banka', '2610985006237', '90000050');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100051, 112000, '265700000000005165', 'Raiffeisen banka', '0602986001239', '90000051');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100052, 110500, '265700000000005262', 'Raiffeisen banka', '2005986006248', '90000052');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100053, 109000, '265700000000005359', 'Raiffeisen banka', '3108986001235', '90000053');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100054, 111000, '265700000000005456', 'Raiffeisen banka', '1212986006231', '90000054');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100055, 111000, '265700000000005553', 'Raiffeisen banka', '2503987001231', '90000055');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100056, 107000, '265700000000005650', 'Raiffeisen banka', '0607987006236', '90000056');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100057, 151500, '265700000000005747', 'Raiffeisen banka', '1710987001233', '90000057');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100058, 85000, '265700000000005844', 'Raiffeisen banka', '2801988006238', '90000058');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100059, 86000, '265700000000005941', 'Raiffeisen banka', '1005988001231', '90000059');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100060, 114000, '265700000000006038', 'Raiffeisen banka', '2108988006230', '90000060');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100061, 101500, '265700000000006135', 'Raiffeisen banka', '0212988001233', '90000061');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100062, 104000, '265700000000006232', 'Raiffeisen banka', '1503989006237', '90000062');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100063, 117500, '265700000000006329', 'Raiffeisen banka', '2606989001232', '90000063');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100064, 102500, '265700000000006426', 'Raiffeisen banka', '0710989006239', '90000064');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100065, 174000, '265700000000006523', 'Raiffeisen banka', '1801990001231', '90000065');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100066, 84000, '265700000000006620', 'Raiffeisen banka', '0105990006233', '90000066');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100067, 90500, '265700000000006717', 'Raiffeisen banka', '1208990001239', '90000067');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100068, 103500, '265700000000006814', 'Raiffeisen banka', '2311990006248', '90000068');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100069, 95000, '265700000000006911', 'Raiffeisen banka', '0603991001235', '90000069');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100070, 117000, '265700000000007008', 'Raiffeisen banka', '1706991006234', '90000070');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100071, 116500, '265700000000007105', 'Raiffeisen banka', '2809991001248', '90000071');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100072, 111500, '265700000000007202', 'Raiffeisen banka', '0901992006231', '90000072');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100073, 167000, '265700000000007396', 'Raiffeisen banka', '2104992001248', '90000073');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100074, 95500, '265700000000007493', 'Raiffeisen banka', '0208992006234', '90000074');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100075, 120000, '265700000000007590', 'Raiffeisen banka', '1311992001231', '90000075');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100076, 123000, '265700000000007687', 'Raiffeisen banka', '2402993006236', '90000076');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100077, 94000, '265700000000007784', 'Raiffeisen banka', '0706993001236', '90000077');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100078, 104000, '265700000000007881', 'Raiffeisen banka', '1809993006235', '90000078');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100079, 137500, '265700000000007978', 'Raiffeisen banka', '3012993001235', '90000079');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100080, 94000, '265700000000008075', 'Raiffeisen banka', '1204994006248', '90000080');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100081, 163500, '265700000000008172', 'Raiffeisen banka', '2407994001248', '90000081');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100082, 111000, '265700000000008269', 'Raiffeisen banka', '0411994006231', '90000082');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100083, 120000, '265700000000008366', 'Raiffeisen banka', '1502995001232', '90000083');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100084, 132000, '265700000000008463', 'Raiffeisen banka', '2905995006235', '90000084');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100085, 90500, '265700000000008560', 'Raiffeisen banka', '0909995001231', '90000085');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100086, 106000, '265700000000008657', 'Raiffeisen banka', '2112995006235', '90000086');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100087, 136500, '265700000000008754', 'Raiffeisen banka', '0204996001231', '90000087');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100088, 117500, '265700000000008851', 'Raiffeisen banka', '1407996006235', '90000088');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100089, 176000, '265700000000008948', 'Raiffeisen banka', '2510996001232', '90000089');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100090, 89500, '265700000000009045', 'Raiffeisen banka', '0502997006238', '90000090');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100091, 115000, '265700000000009142', 'Raiffeisen banka', '1905997001237', '90000091');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100092, 118500, '265700000000009239', 'Raiffeisen banka', '3008997006234', '90000092');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100093, 106000, '265700000000009336', 'Raiffeisen banka', '1112997001237', '90000093');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100094, 111000, '265700000000009433', 'Raiffeisen banka', '2403998006230', '90000094');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100095, 135500, '265700000000009530', 'Raiffeisen banka', '0507998001231', '90000095');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100096, 83000, '265700000000009627', 'Raiffeisen banka', '1610998006232', '90000096');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100097, 173500, '265700000000009724', 'Raiffeisen banka', '2701999001233', '90000097');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100098, 82500, '265700000000009821', 'Raiffeisen banka', '1005999006235', '90000098');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100099, 123500, '265700000000009918', 'Raiffeisen banka', '2108999001230', '90000099');
INSERT INTO PodatakOPrimanju (idPodatkaOPrimanju,iznosPrimanja,brojRacunaZaZaradu,bankaZarada,JMBG,mbPoslodavca)
VALUES (100100, 110000, '265700000000010015', 'Raiffeisen banka', '0212999006237', '90000100');

-- MesecnoPrimanje
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100001, 2026, 9, 242200.0, 173000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100001, 2026, 10, 246400.0, 176000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100002, 2026, 9, 155400.0, 111000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100002, 2026, 10, 159600.0, 114000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100003, 2026, 9, 146300.0, 104500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100003, 2026, 10, 150500.0, 107500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100004, 2026, 9, 183400.0, 131000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100004, 2026, 10, 187600.0, 134000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100005, 2026, 9, 132300.0, 94500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100005, 2026, 10, 136500.0, 97500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100006, 2026, 9, 156800.0, 112000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100006, 2026, 10, 161000.0, 115000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100007, 2026, 9, 151200.0, 108000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100007, 2026, 10, 155400.0, 111000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100008, 2026, 9, 111300.0, 79500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100008, 2026, 10, 115500.0, 82500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100009, 2026, 9, 197400.0, 141000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100009, 2026, 10, 201600.0, 144000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100010, 2026, 9, 149100.0, 106500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100010, 2026, 10, 153300.0, 109500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100011, 2026, 9, 153300.0, 109500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100011, 2026, 10, 157500.0, 112500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100012, 2026, 9, 140000.0, 100000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100012, 2026, 10, 144200.0, 103000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100013, 2026, 9, 139300.0, 99500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100013, 2026, 10, 143500.0, 102500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100014, 2026, 9, 170800.0, 122000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100014, 2026, 10, 175000.0, 125000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100015, 2026, 9, 196700.0, 140500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100015, 2026, 10, 200900.0, 143500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100016, 2026, 9, 125300.0, 89500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100016, 2026, 10, 129500.0, 92500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100017, 2026, 9, 241500.0, 172500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100017, 2026, 10, 245700.0, 175500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100018, 2026, 9, 135800.0, 97000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100018, 2026, 10, 140000.0, 100000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100019, 2026, 9, 125300.0, 89500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100019, 2026, 10, 129500.0, 92500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100020, 2026, 9, 144200.0, 103000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100020, 2026, 10, 148400.0, 106000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100021, 2026, 9, 133700.0, 95500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100021, 2026, 10, 137900.0, 98500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100022, 2026, 9, 149800.0, 107000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100022, 2026, 10, 154000.0, 110000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100023, 2026, 9, 185500.0, 132500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100023, 2026, 10, 189700.0, 135500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100024, 2026, 9, 151200.0, 108000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100024, 2026, 10, 155400.0, 111000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100025, 2026, 9, 231000.0, 165000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100025, 2026, 10, 235200.0, 168000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100026, 2026, 9, 154700.0, 110500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100026, 2026, 10, 158900.0, 113500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100027, 2026, 9, 134400.0, 96000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100027, 2026, 10, 138600.0, 99000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100028, 2026, 9, 147700.0, 105500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100028, 2026, 10, 151900.0, 108500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100029, 2026, 9, 106400.0, 76000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100029, 2026, 10, 110600.0, 79000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100030, 2026, 9, 144900.0, 103500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100030, 2026, 10, 149100.0, 106500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100031, 2026, 9, 196700.0, 140500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100031, 2026, 10, 200900.0, 143500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100032, 2026, 9, 116900.0, 83500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100032, 2026, 10, 121100.0, 86500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100033, 2026, 9, 220500.0, 157500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100033, 2026, 10, 224700.0, 160500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100034, 2026, 9, 154700.0, 110500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100034, 2026, 10, 158900.0, 113500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100035, 2026, 9, 158200.0, 113000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100035, 2026, 10, 162400.0, 116000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100036, 2026, 9, 166600.0, 119000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100036, 2026, 10, 170800.0, 122000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100037, 2026, 9, 128800.0, 92000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100037, 2026, 10, 133000.0, 95000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100038, 2026, 9, 167300.0, 119500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100038, 2026, 10, 171500.0, 122500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100039, 2026, 9, 177800.0, 127000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100039, 2026, 10, 182000.0, 130000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100040, 2026, 9, 130200.0, 93000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100040, 2026, 10, 134400.0, 96000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100041, 2026, 9, 249200.0, 178000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100041, 2026, 10, 253400.0, 181000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100042, 2026, 9, 126000.0, 90000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100042, 2026, 10, 130200.0, 93000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100043, 2026, 9, 167300.0, 119500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100043, 2026, 10, 171500.0, 122500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100044, 2026, 9, 175000.0, 125000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100044, 2026, 10, 179200.0, 128000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100045, 2026, 9, 116200.0, 83000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100045, 2026, 10, 120400.0, 86000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100046, 2026, 9, 161000.0, 115000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100046, 2026, 10, 165200.0, 118000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100047, 2026, 9, 154000.0, 110000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100047, 2026, 10, 158200.0, 113000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100048, 2026, 9, 150500.0, 107500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100048, 2026, 10, 154700.0, 110500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100049, 2026, 9, 233100.0, 166500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100049, 2026, 10, 237300.0, 169500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100050, 2026, 9, 138600.0, 99000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100050, 2026, 10, 142800.0, 102000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100051, 2026, 9, 154700.0, 110500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100051, 2026, 10, 158900.0, 113500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100052, 2026, 9, 152600.0, 109000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100052, 2026, 10, 156800.0, 112000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100053, 2026, 9, 150500.0, 107500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100053, 2026, 10, 154700.0, 110500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100054, 2026, 9, 153300.0, 109500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100054, 2026, 10, 157500.0, 112500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100055, 2026, 9, 153300.0, 109500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100055, 2026, 10, 157500.0, 112500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100056, 2026, 9, 147700.0, 105500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100056, 2026, 10, 151900.0, 108500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100057, 2026, 9, 210000.0, 150000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100057, 2026, 10, 214200.0, 153000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100058, 2026, 9, 116900.0, 83500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100058, 2026, 10, 121100.0, 86500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100059, 2026, 9, 118300.0, 84500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100059, 2026, 10, 122500.0, 87500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100060, 2026, 9, 157500.0, 112500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100060, 2026, 10, 161700.0, 115500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100061, 2026, 9, 140000.0, 100000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100061, 2026, 10, 144200.0, 103000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100062, 2026, 9, 143500.0, 102500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100062, 2026, 10, 147700.0, 105500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100063, 2026, 9, 162400.0, 116000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100063, 2026, 10, 166600.0, 119000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100064, 2026, 9, 141400.0, 101000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100064, 2026, 10, 145600.0, 104000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100065, 2026, 9, 241500.0, 172500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100065, 2026, 10, 245700.0, 175500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100066, 2026, 9, 115500.0, 82500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100066, 2026, 10, 119700.0, 85500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100067, 2026, 9, 124600.0, 89000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100067, 2026, 10, 128800.0, 92000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100068, 2026, 9, 142800.0, 102000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100068, 2026, 10, 147000.0, 105000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100069, 2026, 9, 130900.0, 93500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100069, 2026, 10, 135100.0, 96500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100070, 2026, 9, 161700.0, 115500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100070, 2026, 10, 165900.0, 118500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100071, 2026, 9, 161000.0, 115000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100071, 2026, 10, 165200.0, 118000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100072, 2026, 9, 154000.0, 110000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100072, 2026, 10, 158200.0, 113000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100073, 2026, 9, 231700.0, 165500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100073, 2026, 10, 235900.0, 168500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100074, 2026, 9, 131600.0, 94000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100074, 2026, 10, 135800.0, 97000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100075, 2026, 9, 165900.0, 118500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100075, 2026, 10, 170100.0, 121500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100076, 2026, 9, 170100.0, 121500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100076, 2026, 10, 174300.0, 124500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100077, 2026, 9, 129500.0, 92500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100077, 2026, 10, 133700.0, 95500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100078, 2026, 9, 143500.0, 102500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100078, 2026, 10, 147700.0, 105500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100079, 2026, 9, 190400.0, 136000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100079, 2026, 10, 194600.0, 139000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100080, 2026, 9, 129500.0, 92500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100080, 2026, 10, 133700.0, 95500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100081, 2026, 9, 226800.0, 162000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100081, 2026, 10, 231000.0, 165000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100082, 2026, 9, 153300.0, 109500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100082, 2026, 10, 157500.0, 112500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100083, 2026, 9, 165900.0, 118500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100083, 2026, 10, 170100.0, 121500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100084, 2026, 9, 182700.0, 130500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100084, 2026, 10, 186900.0, 133500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100085, 2026, 9, 124600.0, 89000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100085, 2026, 10, 128800.0, 92000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100086, 2026, 9, 146300.0, 104500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100086, 2026, 10, 150500.0, 107500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100087, 2026, 9, 189000.0, 135000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100087, 2026, 10, 193200.0, 138000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100088, 2026, 9, 162400.0, 116000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100088, 2026, 10, 166600.0, 119000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100089, 2026, 9, 244300.0, 174500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100089, 2026, 10, 248500.0, 177500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100090, 2026, 9, 123200.0, 88000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100090, 2026, 10, 127400.0, 91000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100091, 2026, 9, 158900.0, 113500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100091, 2026, 10, 163100.0, 116500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100092, 2026, 9, 163800.0, 117000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100092, 2026, 10, 168000.0, 120000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100093, 2026, 9, 146300.0, 104500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100093, 2026, 10, 150500.0, 107500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100094, 2026, 9, 153300.0, 109500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100094, 2026, 10, 157500.0, 112500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100095, 2026, 9, 187600.0, 134000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100095, 2026, 10, 191800.0, 137000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100096, 2026, 9, 114100.0, 81500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100096, 2026, 10, 118300.0, 84500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100097, 2026, 9, 240800.0, 172000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100097, 2026, 10, 245000.0, 175000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100098, 2026, 9, 113400.0, 81000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100098, 2026, 10, 117600.0, 84000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100099, 2026, 9, 170800.0, 122000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100099, 2026, 10, 175000.0, 125000);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100100, 2026, 9, 151900.0, 108500);
INSERT INTO MesecnoPrimanje (idPodatkaOPrimanju,godina,mesec,brutoIznos,netoIznos)
VALUES (100100, 2026, 10, 156100.0, 111500);

-- ZahtevZaKredit
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200001, 'Gotovinski', 1050000, 'RSD', 36, 0, 0, 0, '265700000000000121', 100001);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200002, 'Gotovinski', 790000, 'RSD', 48, 0, 0, 0, '265700000000000218', 100002);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200003, 'Gotovinski', 850000, 'RSD', 60, 0, 0, 0, '265700000000000315', 100003);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200004, 'Gotovinski', 1190000, 'RSD', 24, 0, 0, 0, '265700000000000412', 100004);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200005, 'Gotovinski', 960000, 'RSD', 36, 0, 0, 0, '265700000000000509', 100005);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200006, 'Gotovinski', 1250000, 'RSD', 48, 0, 0, 0, '265700000000000606', 100006);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200007, 'Gotovinski', 1310000, 'RSD', 60, 0, 0, 0, '265700000000000703', 100007);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200008, 'Gotovinski', 1050000, 'RSD', 24, 0, 0, 0, '265700000000000897', 100008);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200009, 'Gotovinski', 2000000, 'RSD', 36, 0, 0, 0, '265700000000000994', 100009);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200010, 'Gotovinski', 1620000, 'RSD', 48, 0, 0, 0, '265700000000001091', 100010);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200011, 'Gotovinski', 1780000, 'RSD', 60, 0, 0, 0, '265700000000001188', 100011);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200012, 'Gotovinski', 510000, 'RSD', 24, 0, 0, 0, '265700000000001285', 100012);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200013, 'Gotovinski', 610000, 'RSD', 36, 0, 0, 0, '265700000000001382', 100013);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200014, 'Gotovinski', 860000, 'RSD', 48, 0, 0, 0, '265700000000001479', 100014);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200015, 'Gotovinski', 1140000, 'RSD', 60, 0, 0, 0, '265700000000001576', 100015);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200016, 'Gotovinski', 820000, 'RSD', 24, 0, 0, 0, '265700000000001673', 100016);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200017, 'Gotovinski', 1740000, 'RSD', 36, 0, 0, 0, '265700000000001770', 100017);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200018, 'Gotovinski', 1080000, 'RSD', 48, 0, 0, 0, '265700000000001867', 100018);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200019, 'Gotovinski', 1090000, 'RSD', 60, 0, 0, 0, '265700000000001964', 100019);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200020, 'Gotovinski', 1360000, 'RSD', 24, 0, 0, 0, '265700000000002061', 100020);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200021, 'Gotovinski', 1360000, 'RSD', 36, 0, 0, 0, '265700000000002158', 100021);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200022, 'Gotovinski', 1630000, 'RSD', 48, 0, 0, 0, '265700000000002255', 100022);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200023, 'Gotovinski', 2140000, 'RSD', 60, 0, 0, 0, '265700000000002352', 100023);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200024, 'Gotovinski', 550000, 'RSD', 24, 0, 0, 0, '265700000000002449', 100024);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200025, 'Gotovinski', 1000000, 'RSD', 36, 0, 0, 0, '265700000000002546', 100025);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200026, 'Gotovinski', 780000, 'RSD', 48, 0, 0, 0, '265700000000002643', 100026);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200027, 'Gotovinski', 780000, 'RSD', 60, 0, 0, 0, '265700000000002740', 100027);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200028, 'Gotovinski', 960000, 'RSD', 24, 0, 0, 0, '265700000000002837', 100028);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200029, 'Gotovinski', 780000, 'RSD', 36, 0, 0, 0, '265700000000002934', 100029);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200030, 'Gotovinski', 1160000, 'RSD', 48, 0, 0, 0, '265700000000003031', 100030);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200031, 'Gotovinski', 1700000, 'RSD', 60, 0, 0, 0, '265700000000003128', 100031);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200032, 'Gotovinski', 1100000, 'RSD', 24, 0, 0, 0, '265700000000003225', 100032);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200033, 'Gotovinski', 2230000, 'RSD', 36, 0, 0, 0, '265700000000003322', 100033);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200034, 'Gotovinski', 1680000, 'RSD', 48, 0, 0, 0, '265700000000003419', 100034);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200035, 'Gotovinski', 1830000, 'RSD', 60, 0, 0, 0, '265700000000003516', 100035);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200036, 'Gotovinski', 600000, 'RSD', 24, 0, 0, 0, '265700000000003613', 100036);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200037, 'Gotovinski', 560000, 'RSD', 36, 0, 0, 0, '265700000000003710', 100037);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200038, 'Gotovinski', 850000, 'RSD', 48, 0, 0, 0, '265700000000003807', 100038);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200039, 'Gotovinski', 1030000, 'RSD', 60, 0, 0, 0, '265700000000003904', 100039);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200040, 'Gotovinski', 850000, 'RSD', 24, 0, 0, 0, '265700000000004098', 100040);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200041, 'Gotovinski', 1800000, 'RSD', 36, 0, 0, 0, '265700000000004195', 100041);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200042, 'Gotovinski', 1010000, 'RSD', 48, 0, 0, 0, '265700000000004292', 100042);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200043, 'Gotovinski', 1450000, 'RSD', 60, 0, 0, 0, '265700000000004389', 100043);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200044, 'Gotovinski', 1640000, 'RSD', 24, 0, 0, 0, '265700000000004486', 100044);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200045, 'Gotovinski', 1180000, 'RSD', 36, 0, 0, 0, '265700000000004583', 100045);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200046, 'Gotovinski', 1750000, 'RSD', 48, 0, 0, 0, '265700000000004680', 100046);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200047, 'Gotovinski', 1780000, 'RSD', 60, 0, 0, 0, '265700000000004777', 100047);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200048, 'Gotovinski', 540000, 'RSD', 24, 0, 0, 0, '265700000000004874', 100048);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200049, 'Gotovinski', 1010000, 'RSD', 36, 0, 0, 0, '265700000000004971', 100049);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200050, 'Gotovinski', 700000, 'RSD', 48, 0, 0, 0, '265700000000005068', 100050);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200051, 'Gotovinski', 900000, 'RSD', 60, 0, 0, 0, '265700000000005165', 100051);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200052, 'Gotovinski', 990000, 'RSD', 24, 0, 0, 0, '265700000000005262', 100052);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200053, 'Gotovinski', 1090000, 'RSD', 36, 0, 0, 0, '265700000000005359', 100053);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200054, 'Gotovinski', 1220000, 'RSD', 48, 0, 0, 0, '265700000000005456', 100054);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200055, 'Gotovinski', 1330000, 'RSD', 60, 0, 0, 0, '265700000000005553', 100055);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200056, 'Gotovinski', 1390000, 'RSD', 24, 0, 0, 0, '265700000000005650', 100056);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200057, 'Gotovinski', 2120000, 'RSD', 36, 0, 0, 0, '265700000000005747', 100057);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200058, 'Gotovinski', 1280000, 'RSD', 48, 0, 0, 0, '265700000000005844', 100058);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200059, 'Gotovinski', 1380000, 'RSD', 60, 0, 0, 0, '265700000000005941', 100059);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200060, 'Gotovinski', 570000, 'RSD', 24, 0, 0, 0, '265700000000006038', 100060);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200061, 'Gotovinski', 610000, 'RSD', 36, 0, 0, 0, '265700000000006135', 100061);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200062, 'Gotovinski', 730000, 'RSD', 48, 0, 0, 0, '265700000000006232', 100062);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200063, 'Gotovinski', 940000, 'RSD', 60, 0, 0, 0, '265700000000006329', 100063);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200064, 'Gotovinski', 920000, 'RSD', 24, 0, 0, 0, '265700000000006426', 100064);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200065, 'Gotovinski', 1740000, 'RSD', 36, 0, 0, 0, '265700000000006523', 100065);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200066, 'Gotovinski', 920000, 'RSD', 48, 0, 0, 0, '265700000000006620', 100066);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200067, 'Gotovinski', 1090000, 'RSD', 60, 0, 0, 0, '265700000000006717', 100067);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200068, 'Gotovinski', 1350000, 'RSD', 24, 0, 0, 0, '265700000000006814', 100068);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200069, 'Gotovinski', 1330000, 'RSD', 36, 0, 0, 0, '265700000000006911', 100069);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200070, 'Gotovinski', 1760000, 'RSD', 48, 0, 0, 0, '265700000000007008', 100070);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200071, 'Gotovinski', 1860000, 'RSD', 60, 0, 0, 0, '265700000000007105', 100071);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200072, 'Gotovinski', 560000, 'RSD', 24, 0, 0, 0, '265700000000007202', 100072);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200073, 'Gotovinski', 1000000, 'RSD', 36, 0, 0, 0, '265700000000007396', 100073);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200074, 'Gotovinski', 670000, 'RSD', 48, 0, 0, 0, '265700000000007493', 100074);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200075, 'Gotovinski', 960000, 'RSD', 60, 0, 0, 0, '265700000000007590', 100075);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200076, 'Gotovinski', 1110000, 'RSD', 24, 0, 0, 0, '265700000000007687', 100076);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200077, 'Gotovinski', 940000, 'RSD', 36, 0, 0, 0, '265700000000007784', 100077);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200078, 'Gotovinski', 1140000, 'RSD', 48, 0, 0, 0, '265700000000007881', 100078);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200079, 'Gotovinski', 1650000, 'RSD', 60, 0, 0, 0, '265700000000007978', 100079);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200080, 'Gotovinski', 1220000, 'RSD', 24, 0, 0, 0, '265700000000008075', 100080);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200081, 'Gotovinski', 2290000, 'RSD', 36, 0, 0, 0, '265700000000008172', 100081);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200082, 'Gotovinski', 1660000, 'RSD', 48, 0, 0, 0, '265700000000008269', 100082);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200083, 'Gotovinski', 1920000, 'RSD', 60, 0, 0, 0, '265700000000008366', 100083);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200084, 'Gotovinski', 660000, 'RSD', 24, 0, 0, 0, '265700000000008463', 100084);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200085, 'Gotovinski', 540000, 'RSD', 36, 0, 0, 0, '265700000000008560', 100085);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200086, 'Gotovinski', 740000, 'RSD', 48, 0, 0, 0, '265700000000008657', 100086);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200087, 'Gotovinski', 1090000, 'RSD', 60, 0, 0, 0, '265700000000008754', 100087);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200088, 'Gotovinski', 1060000, 'RSD', 24, 0, 0, 0, '265700000000008851', 100088);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200089, 'Gotovinski', 1760000, 'RSD', 36, 0, 0, 0, '265700000000008948', 100089);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200090, 'Gotovinski', 980000, 'RSD', 48, 0, 0, 0, '265700000000009045', 100090);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200091, 'Gotovinski', 1380000, 'RSD', 60, 0, 0, 0, '265700000000009142', 100091);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200092, 'Gotovinski', 1540000, 'RSD', 24, 0, 0, 0, '265700000000009239', 100092);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200093, 'Gotovinski', 1480000, 'RSD', 36, 0, 0, 0, '265700000000009336', 100093);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200094, 'Gotovinski', 1660000, 'RSD', 48, 0, 0, 0, '265700000000009433', 100094);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200095, 'Gotovinski', 2170000, 'RSD', 60, 0, 0, 0, '265700000000009530', 100095);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200096, 'Gotovinski', 420000, 'RSD', 24, 0, 0, 0, '265700000000009627', 100096);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200097, 'Gotovinski', 1040000, 'RSD', 36, 0, 0, 0, '265700000000009724', 100097);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200098, 'Gotovinski', 580000, 'RSD', 48, 0, 0, 0, '265700000000009821', 100098);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200099, 'Gotovinski', 990000, 'RSD', 60, 0, 0, 0, '265700000000009918', 100099);
INSERT INTO ZahtevZaKredit (brojZahteva,vrstaKredita,trazeniIznos,valuta,rokMeseci,grejsMeseci,depozitProcenat,ucesceProcenat,brojRacuna,idPodatkaOPrimanju)
VALUES (200100, 'Gotovinski', 990000, 'RSD', 24, 0, 0, 0, '265700000000010015', 100100);

COMMIT;
SET FEEDBACK ON

PROMPT === Dodati su manji, medjusobno povezani primeri. Pocetni testni redovi su sacuvani. ===

SELECT 'Klijent' AS tabela,COUNT(*) AS broj_redova FROM Klijent
UNION ALL SELECT 'Poslodavac',COUNT(*) FROM Poslodavac
UNION ALL SELECT 'Zaposlenje',COUNT(*) FROM Zaposlenje
UNION ALL SELECT 'TekuciRacun',COUNT(*) FROM TekuciRacun
UNION ALL SELECT 'PodatakOPrimanju',COUNT(*) FROM PodatakOPrimanju
UNION ALL SELECT 'MesecnoPrimanje',COUNT(*) FROM MesecnoPrimanje
UNION ALL SELECT 'ZahtevZaKredit',COUNT(*) FROM ZahtevZaKredit
UNION ALL SELECT 'Mesto',COUNT(*) FROM Mesto
UNION ALL SELECT 'Opstina',COUNT(*) FROM Opstina;

COLUMN ime FORMAT A12
COLUMN prezime FORMAT A17
COLUMN ulica FORMAT A22
COLUMN nazivMesta FORMAT A19
COLUMN poslodavac FORMAT A30

SELECT k.JMBG,k.ime,k.prezime,k.ulica,k.broj,m.nazivMesta,f.naziv AS poslodavac,p.iznosPrimanja,p.brojRacunaZaZaradu
FROM PodatakOPrimanju p
JOIN Klijent k ON k.JMBG=p.JMBG
JOIN Mesto m ON m.idMesta=k.idMesta
JOIN Poslodavac f ON f.mbPoslodavca=p.mbPoslodavca
WHERE p.idPodatkaOPrimanju BETWEEN 100001 AND 100100
ORDER BY p.idPodatkaOPrimanju;
