"""Definicija tabele/pogleda NacinOtplate: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Načini otplate",
    "key_fields": ("idNacinaOtplate",),
    "date_fields": (),
    "columns": (
        ("idNacinaOtplate", "ID načina otplate", 170),
        ("nazivNacinaOtplate", "Naziv načina otplate", 430),
    ),
    "select": """
            SELECT idNacinaOtplate, nazivNacinaOtplate
              FROM NacinOtplate
             ORDER BY idNacinaOtplate
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM NacinOtplate",
    "insert": """
            INSERT INTO NacinOtplate (idNacinaOtplate, nazivNacinaOtplate)
            VALUES (TO_NUMBER(:idNacinaOtplate), :nazivNacinaOtplate)
        """,
    "update": """
            UPDATE NacinOtplate
               SET idNacinaOtplate = TO_NUMBER(:idNacinaOtplate), nazivNacinaOtplate = :nazivNacinaOtplate
             WHERE idNacinaOtplate = :key_idNacinaOtplate
        """,
    "delete": "DELETE FROM NacinOtplate WHERE idNacinaOtplate = :key_idNacinaOtplate",
}
