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

PROMPT === Vremenska dimenzija: mesec i godina ===

CREATE OR REPLACE ATTRIBUTE DIMENSION naplata_vreme_ad
DIMENSION TYPE TIME
USING v_naplata_periodi
ATTRIBUTES (mesec_id,nazivMeseca,godina,nazivGodine)
LEVEL godina
    LEVEL TYPE YEARS
    KEY godina
    MEMBER NAME nazivGodine
    ORDER BY godina
LEVEL mesec
    LEVEL TYPE MONTHS
    KEY mesec_id
    MEMBER NAME nazivMeseca
    ORDER BY mesec_id
    -- Svaki mesec pripada jednoj godini.
    DETERMINES (godina);

CREATE OR REPLACE HIERARCHY naplata_vreme_h
USING naplata_vreme_ad
(mesec CHILD OF godina);

PROMPT === Analiticki pogled: naplata u RSD po mesecima i godinama ===

CREATE OR REPLACE ANALYTIC VIEW naplata_av
USING v_naplata_stavke
DIMENSION BY (
    naplata_vreme_ad
        KEY mesec_id REFERENCES mesec_id
        HIERARCHIES (naplata_vreme_h DEFAULT)
)
MEASURES (
    -- Brojimo stavke rata i sabiramo njihove iznose.
    broj_rata FACT period AGGREGATE BY COUNT,
    ukupno_anuiteta FACT anuitet AGGREGATE BY SUM,
    ukupno_glavnice FACT deoGlavnice AGGREGATE BY SUM,
    ukupno_kamate FACT deoKamate AGGREGATE BY SUM
)
DEFAULT MEASURE ukupno_anuiteta;
