SET DEFINE OFF
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

PROMPT === Slozeni B* indeks za status i datum odluke ===

CREATE INDEX ix_odluka_status_datum
ON Odluka (idStatusa, datumOdluke);

-- Statistike pomazu optimizatoru da proceni cenu pristupa preko indeksa.
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'ODLUKA',cascade => TRUE);

SELECT index_name, uniqueness, status
FROM user_indexes
WHERE index_name='IX_ODLUKA_STATUS_DATUM';

SELECT column_name, column_position
FROM user_ind_columns
WHERE index_name='IX_ODLUKA_STATUS_DATUM'
ORDER BY column_position;
