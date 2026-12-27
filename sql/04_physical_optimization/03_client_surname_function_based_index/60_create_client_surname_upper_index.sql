SET DEFINE OFF
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

PROMPT === Funkcijski indeks za prezime bez razlikovanja velikih i malih slova ===

CREATE INDEX ix_klijent_prezime_upper
ON Klijent (UPPER(prezime));

-- Statistike pomazu optimizatoru da proceni cenu pristupa preko indeksa.
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'KLIJENT',cascade => TRUE);

SELECT index_name, index_type, uniqueness, status
FROM user_indexes
WHERE index_name='IX_KLIJENT_PREZIME_UPPER';

SELECT column_expression
FROM user_ind_expressions
WHERE index_name='IX_KLIJENT_PREZIME_UPPER'
ORDER BY column_position;
