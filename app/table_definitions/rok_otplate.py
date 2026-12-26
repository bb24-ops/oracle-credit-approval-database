"""Definicija tabele/pogleda RokOtplate: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Rokovi otplate",
    "key_fields": ("idRoka",),
    "date_fields": (),
    "columns": (
        ("idRoka", "ID roka", 140),
        ("minRokMeseci", "Minimalni rok (meseci)", 210),
        ("maxRokMeseci", "Maksimalni rok (meseci)", 210),
    ),
    "select": """
            SELECT idRoka, minRokMeseci, maxRokMeseci
              FROM RokOtplate
             ORDER BY idRoka
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM RokOtplate",
    "insert": """
            INSERT INTO RokOtplate (idRoka, minRokMeseci, maxRokMeseci)
            VALUES (TO_NUMBER(:idRoka), TO_NUMBER(:minRokMeseci), TO_NUMBER(:maxRokMeseci))
        """,
    "update": """
            UPDATE RokOtplate
               SET idRoka = TO_NUMBER(:idRoka), minRokMeseci = TO_NUMBER(:minRokMeseci),
                   maxRokMeseci = TO_NUMBER(:maxRokMeseci)
             WHERE idRoka = :key_idRoka
        """,
    "delete": "DELETE FROM RokOtplate WHERE idRoka = :key_idRoka",
}
