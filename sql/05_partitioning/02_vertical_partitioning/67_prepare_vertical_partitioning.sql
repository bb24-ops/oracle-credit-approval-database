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

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    SELECT COUNT(*) INTO l_broj FROM session_privs WHERE privilege='CREATE VIEW';
    IF l_broj=0 THEN
        RAISE_APPLICATION_ERROR(-20979,'Prvo kao SYSTEM pokreni skriptu 67a, pa se vrati na BP3 Novi projekat.');
    END IF;
END;
/

PROMPT === Obicna kopija klijenta za poredjenje ===

CREATE TABLE Klijent_V_Pre (
    JMBG VARCHAR2(13 CHAR),
    ime VARCHAR2(60 CHAR) NOT NULL,
    imeRoditelja VARCHAR2(60 CHAR),
    prezime VARCHAR2(80 CHAR) NOT NULL,
    datumRodjenja DATE NOT NULL,
    pol VARCHAR2(10 CHAR),
    ulica VARCHAR2(150 CHAR),
    broj VARCHAR2(20 CHAR),
    idMesta NUMBER(10) NOT NULL,
    CONSTRAINT pk_kl_v_pre PRIMARY KEY (JMBG),
    CONSTRAINT fk_kl_v_pre_mesto FOREIGN KEY (idMesta)
        REFERENCES Mesto (idMesta)
);

INSERT INTO Klijent_V_Pre (JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta)
SELECT JMBG,ime,imeRoditelja,prezime,datumRodjenja,pol,ulica,broj,idMesta FROM Klijent;

PROMPT === Vertikalna podela: osnovni i detaljni podaci ===

CREATE TABLE Klijent_V_Osnovni (
    JMBG VARCHAR2(13 CHAR),
    ime VARCHAR2(60 CHAR) NOT NULL,
    prezime VARCHAR2(80 CHAR) NOT NULL,
    CONSTRAINT pk_kl_v_osnovni PRIMARY KEY (JMBG)
);

CREATE TABLE Klijent_V_Detalji (
    JMBG VARCHAR2(13 CHAR),
    imeRoditelja VARCHAR2(60 CHAR),
    datumRodjenja DATE NOT NULL,
    pol VARCHAR2(10 CHAR),
    ulica VARCHAR2(150 CHAR),
    broj VARCHAR2(20 CHAR),
    idMesta NUMBER(10) NOT NULL,
    CONSTRAINT pk_kl_v_detalji PRIMARY KEY (JMBG),
    CONSTRAINT fk_kl_v_detalji_osnovni FOREIGN KEY (JMBG) REFERENCES Klijent_V_Osnovni (JMBG),
    CONSTRAINT fk_kl_v_detalji_mesto FOREIGN KEY (idMesta) REFERENCES Mesto (idMesta)
);

INSERT INTO Klijent_V_Osnovni (JMBG,ime,prezime)
SELECT JMBG,ime,prezime 
FROM Klijent_V_Pre;

INSERT INTO Klijent_V_Detalji (JMBG,imeRoditelja,datumRodjenja,pol,ulica,broj,idMesta)
SELECT JMBG,imeRoditelja,datumRodjenja,pol,ulica,broj,idMesta 
FROM Klijent_V_Pre;
COMMIT;

EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'KLIJENT_V_PRE',cascade => TRUE);
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'KLIJENT_V_OSNOVNI',cascade => TRUE);
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'KLIJENT_V_DETALJI',cascade => TRUE);

SELECT table_name,num_rows,avg_row_len FROM user_tables
WHERE table_name IN ('KLIJENT_V_PRE','KLIJENT_V_OSNOVNI','KLIJENT_V_DETALJI')
ORDER BY table_name;
