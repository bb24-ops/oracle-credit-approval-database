SET DEFINE OFF
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

BEGIN
    IF USER <> 'BP3_NOVI' OR SYS_CONTEXT('USERENV','CON_NAME') <> 'FREEPDB1' THEN
        RAISE_APPLICATION_ERROR(-20001,'Izaberi BP3 Novi projekat / FREEPDB1.');
    END IF;
END;
/

PROMPT === B-tree indeks za pretragu po datumu dospeca ===

CREATE INDEX ix_stavka_dospece
ON StavkaPlana (datumDospeca);

-- Statistike
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER,'STAVKAPLANA',cascade => TRUE);

SELECT index_name, uniqueness, status
FROM user_indexes
WHERE index_name='IX_STAVKA_DOSPECE';
