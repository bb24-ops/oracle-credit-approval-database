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
    SELECT COUNT(*) INTO l_broj FROM StavkaPlana;
    IF l_broj=0 THEN
        RAISE_APPLICATION_ERROR(-20978,'Tabela StavkaPlana mora da sadrzi podatke.');
    END IF;
END;
/

PROMPT === Obicna tabela za poredjenje, sa istim kolonama i ogranicenjima ===

CREATE TABLE StavkaPlana_H_Pre (
    idPlana NUMBER(10),
    period NUMBER(4),
    datumDospeca DATE NOT NULL,
    planiranaIsplataKredita NUMBER(15,2) DEFAULT 0 NOT NULL,
    drugeIsplate NUMBER(15,2) DEFAULT 0 NOT NULL,
    anuitet NUMBER(15,2) DEFAULT 0 NOT NULL,
    deoGlavnice NUMBER(15,2) DEFAULT 0 NOT NULL,
    deoKamate NUMBER(15,2) DEFAULT 0 NOT NULL,
    drugeUplate NUMBER(15,2) DEFAULT 0 NOT NULL,
    stanjeKredita NUMBER(15,2) DEFAULT 0 NOT NULL,
    tokDepozita NUMBER(15,2) DEFAULT 0 NOT NULL,
    opis VARCHAR2(200 CHAR),
    netoNovcaniTok NUMBER(15,2) NOT NULL,
    diskontovaniNetoTok NUMBER(15,2) NOT NULL,
    CONSTRAINT pk_sp_h_pre PRIMARY KEY (idPlana,period),
    CONSTRAINT fk_sp_h_pre FOREIGN KEY (idPlana) REFERENCES PlanOtplate (idPlana),
    CONSTRAINT ck_sp_h_pre CHECK (period>=0)
);

INSERT INTO StavkaPlana_H_Pre (idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,netoNovcaniTok,diskontovaniNetoTok)
SELECT idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,netoNovcaniTok,diskontovaniNetoTok 
FROM StavkaPlana;
COMMIT;

EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'STAVKAPLANA_H_PRE',cascade => TRUE);

SELECT EXTRACT(YEAR FROM datumDospeca) AS godina, COUNT(*) AS broj_stavki
FROM StavkaPlana_H_Pre
GROUP BY EXTRACT(YEAR FROM datumDospeca)
ORDER BY godina;
