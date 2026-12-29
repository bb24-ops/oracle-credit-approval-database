SET SERVEROUTPUT ON
SET DEFINE OFF
SET LINESIZE 180
SET PAGESIZE 100
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

DECLARE
    l_broj PLS_INTEGER;
BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat');
    END IF;
END;
/

PROMPT === Graf klijenata i poslodavaca nad postojecim tabelama ===

CREATE OR REPLACE PROPERTY GRAPH graf_klijenata
VERTEX TABLES (
    -- Svaki red tabele Klijent predstavlja jedan cvor.
    Klijent
        KEY (JMBG)
        LABEL Klijent
        PROPERTIES (JMBG,ime,prezime),
    Poslodavac
        KEY (mbPoslodavca)
        LABEL Poslodavac
        PROPERTIES (mbPoslodavca,naziv)
)
EDGE TABLES (
    -- Svako zaposlenje je usmerena veza Klijent -> Poslodavac.
    Zaposlenje
        KEY (JMBG,mbPoslodavca)
        SOURCE KEY (JMBG) REFERENCES Klijent (JMBG)
        DESTINATION KEY (mbPoslodavca) REFERENCES Poslodavac (mbPoslodavca)
        LABEL ZAPOSLEN_KOD
        PROPERTIES (pocetakRadnogOdnosa,istekRadnogOdnosa,vrstaRadnogOdnosa,pozicija)
);

PROMPT === Ocekivani objekat: GRAF_KLIJENATA, PROPERTY GRAPH, VALID ===

COLUMN object_name FORMAT A25
COLUMN object_type FORMAT A20
COLUMN status FORMAT A10

SELECT object_name,object_type,status
FROM user_objects
WHERE object_name='GRAF_KLIJENATA' AND object_type='PROPERTY GRAPH';
