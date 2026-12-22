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

CREATE TABLE Banka (
    idBanke NUMBER(10),
    nazivBanke VARCHAR2(100 CHAR) NOT NULL,
    sifraBanke VARCHAR2(3 CHAR) NOT NULL,
    CONSTRAINT pk_banka PRIMARY KEY (idBanke),
    CONSTRAINT uq_banka_sifra UNIQUE (sifraBanke)
);

INSERT INTO Banka (idBanke,nazivBanke,sifraBanke) VALUES (1,'Raiffeisen banka','265');
INSERT INTO Banka (idBanke,nazivBanke,sifraBanke) VALUES (2,'Banca Intesa','160');
INSERT INTO Banka (idBanke,nazivBanke,sifraBanke) VALUES (3,'OTP banka Srbija','325');
INSERT INTO Banka (idBanke,nazivBanke,sifraBanke) VALUES (4,'UniCredit Bank Srbija','170');
INSERT INTO Banka (idBanke,nazivBanke,sifraBanke) VALUES (5,'Erste Bank','340');

ALTER TABLE PodatakOPrimanju ADD (
    idBanke NUMBER(10),
    racunURaiffeisen NUMBER(1),
    isplataGotovine NUMBER(1)
);

-- Postojece podatke prvo prevodimo bez promene njihovog znacenja.
UPDATE PodatakOPrimanju SET
    idBanke=CASE WHEN brojRacunaZaZaradu IS NOT NULL THEN 1 END,
    racunURaiffeisen=CASE WHEN brojRacunaZaZaradu IS NOT NULL THEN 1 ELSE 0 END,
    isplataGotovine=CASE WHEN brojRacunaZaZaradu IS NULL THEN 1 ELSE 0 END;

-- U delu izmisljenih primera menjamo samo nacin prijema zarade; racun na zahtevu ostaje isti.
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100003 AND JMBG='2507972001230';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000000682',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100006 AND JMBG='3005973006234';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000000726',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100007 AND JMBG='1009973001230';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000000814',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100008 AND JMBG='2212973006236';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000000924',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100009 AND JMBG='0404974001237';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100013 AND JMBG='2105975001230';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000001652',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100016 AND JMBG='2503976006231';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000001793',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100017 AND JMBG='0607976001232';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000001881',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100018 AND JMBG='1710976006233';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000001991',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100019 AND JMBG='2801977001234';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100023 AND JMBG='1603978001238';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000002622',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100026 AND JMBG='1901979006234';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000002763',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100027 AND JMBG='0205979001232';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000002851',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100028 AND JMBG='1308979006231';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000002961',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100029 AND JMBG='2411979001239';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100033 AND JMBG='0901981001238';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000003689',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100036 AND JMBG='1411981006236';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000003733',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100037 AND JMBG='2502982001237';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000003821',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100038 AND JMBG='0806982006230';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000003931',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100039 AND JMBG='1909982001236';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100043 AND JMBG='0511983001232';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000004659',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100046 AND JMBG='0909984006231';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000004703',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100047 AND JMBG='2112984001231';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000004888',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100048 AND JMBG='0304985006236';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000004998',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100049 AND JMBG='1507985001236';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100053 AND JMBG='3108986001235';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000005629',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100056 AND JMBG='0607987006236';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000005770',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100057 AND JMBG='1710987001233';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000005858',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100058 AND JMBG='2801988006238';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000005968',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100059 AND JMBG='1005988001231';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100063 AND JMBG='2606989001232';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000006696',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100066 AND JMBG='0105990006233';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000006740',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100067 AND JMBG='1208990001239';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000006828',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100068 AND JMBG='2311990006248';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000006938',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100069 AND JMBG='0603991001235';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100073 AND JMBG='2104992001248';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000007666',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100076 AND JMBG='2402993006236';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000007710',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100077 AND JMBG='0706993001236';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000007895',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100078 AND JMBG='1809993006235';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000007908',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100079 AND JMBG='3012993001235';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100083 AND JMBG='1502995001232';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000008636',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100086 AND JMBG='2112995006235';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000008777',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100087 AND JMBG='0204996001231';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000008865',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100088 AND JMBG='1407996006235';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000008975',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100089 AND JMBG='2510996001232';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu=NULL,idBanke=NULL,racunURaiffeisen=0,isplataGotovine=1 WHERE idPodatkaOPrimanju=100093 AND JMBG='1112997001237';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='160760000000009606',idBanke=2,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100096 AND JMBG='1610998006232';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='325760000000009747',idBanke=3,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100097 AND JMBG='2701999001233';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='170760000000009835',idBanke=4,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100098 AND JMBG='1005999006235';
UPDATE PodatakOPrimanju SET brojRacunaZaZaradu='340760000000009945',idBanke=5,racunURaiffeisen=0,isplataGotovine=0 WHERE idPodatkaOPrimanju=100099 AND JMBG='2108999001230';

COMMIT;

ALTER TABLE PodatakOPrimanju MODIFY (
    racunURaiffeisen DEFAULT 0 NOT NULL,
    isplataGotovine DEFAULT 0 NOT NULL
);

ALTER TABLE PodatakOPrimanju ADD CONSTRAINT fk_primanje_banka
FOREIGN KEY (idBanke) REFERENCES Banka (idBanke);
ALTER TABLE PodatakOPrimanju ADD CONSTRAINT ck_primanje_raiffeisen CHECK (racunURaiffeisen IN (0,1));
ALTER TABLE PodatakOPrimanju ADD CONSTRAINT ck_primanje_gotovina CHECK (isplataGotovine IN (0,1));

-- Dozvoljena su tri stanja: Raiffeisen racun, racun druge banke ili gotovina bez racuna.
ALTER TABLE PodatakOPrimanju ADD CONSTRAINT ck_primanje_isplata CHECK ((isplataGotovine=1 AND racunURaiffeisen=0 AND idBanke IS NULL AND brojRacunaZaZaradu IS NULL) OR
    (isplataGotovine=0 AND idBanke IS NOT NULL AND brojRacunaZaZaradu IS NOT NULL
     AND ((racunURaiffeisen=1 AND idBanke=1) OR (racunURaiffeisen=0 AND idBanke<>1)))
);

ALTER TABLE PodatakOPrimanju DROP COLUMN bankaZarada;

SELECT COUNT(*) AS broj_sacuvanih_podataka FROM PodatakOPrimanju;

SELECT CASE WHEN isplataGotovine=1 THEN 'Gotovina'
            WHEN racunURaiffeisen=1 THEN 'Raiffeisen racun'
            ELSE 'Racun druge banke' END AS nacin_prijema,
       COUNT(*) AS broj_redova
  FROM PodatakOPrimanju
 GROUP BY CASE WHEN isplataGotovine=1 THEN 'Gotovina'
               WHEN racunURaiffeisen=1 THEN 'Raiffeisen racun'
               ELSE 'Racun druge banke' END;

COLUMN nazivBanke FORMAT A25
SELECT p.idPodatkaOPrimanju,p.JMBG,p.brojRacunaZaZaradu, p.idBanke,b.nazivBanke,p.racunURaiffeisen,p.isplataGotovine
FROM PodatakOPrimanju p LEFT JOIN Banka b ON b.idBanke=p.idBanke
ORDER BY p.idPodatkaOPrimanju
FETCH FIRST 25 ROWS ONLY;
