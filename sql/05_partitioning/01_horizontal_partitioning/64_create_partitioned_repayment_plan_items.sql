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

PROMPT === RANGE particionisanje po datumu dospeca ===

CREATE TABLE StavkaPlana_H_Part (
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
    CONSTRAINT pk_sp_h_part PRIMARY KEY (idPlana,period),
    CONSTRAINT fk_sp_h_part FOREIGN KEY (idPlana) REFERENCES PlanOtplate (idPlana),
    CONSTRAINT ck_sp_h_part CHECK (period>=0)
)
PARTITION BY RANGE (datumDospeca) (
    PARTITION p_do_2026 VALUES LESS THAN (DATE '2027-01-01'),
    PARTITION p_2027 VALUES LESS THAN (DATE '2028-01-01'),
    PARTITION p_2028 VALUES LESS THAN (DATE '2029-01-01'),
    PARTITION p_2029 VALUES LESS THAN (DATE '2030-01-01'),
    PARTITION p_2030 VALUES LESS THAN (DATE '2031-01-01'),
    PARTITION p_2031 VALUES LESS THAN (DATE '2032-01-01'),
    PARTITION p_ostalo VALUES LESS THAN (MAXVALUE)
);

-- Kopiramo iste podatake koje koristi obicna tabela.
INSERT INTO StavkaPlana_H_Part (idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,netoNovcaniTok,diskontovaniNetoTok)
SELECT idPlana,period,datumDospeca,planiranaIsplataKredita,drugeIsplate,anuitet,deoGlavnice,deoKamate,drugeUplate,stanjeKredita,tokDepozita,opis,netoNovcaniTok,diskontovaniNetoTok FROM StavkaPlana_H_Pre;
COMMIT;

EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'STAVKAPLANA_H_PART',granularity => 'ALL',cascade => TRUE);

SELECT table_name, partitioned 
FROM user_tables
WHERE table_name IN ('STAVKAPLANA_H_PRE','STAVKAPLANA_H_PART');

SELECT partition_name, partition_position, num_rows
FROM user_tab_partitions
WHERE table_name='STAVKAPLANA_H_PART'
ORDER BY partition_position;
