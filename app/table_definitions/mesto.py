"""Definicija tabele/pogleda Mesto: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Mesta",
    "key_fields": ("idMesta",),
    "date_fields": (),
    "columns": (
        ("idMesta", "ID mesta", 140),
        ("nazivMesta", "Naziv mesta", 340),
        ("idOpstine", "ID opštine", 150),
    ),
    "select": """
            SELECT idMesta, nazivMesta, idOpstine
              FROM Mesto
             ORDER BY idMesta
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Mesto",
    "insert": """
            INSERT INTO Mesto (idMesta, nazivMesta, idOpstine)
            VALUES (TO_NUMBER(:idMesta), :nazivMesta, TO_NUMBER(:idOpstine))
        """,
    "update": """
            UPDATE Mesto
               SET idMesta = TO_NUMBER(:idMesta), nazivMesta = :nazivMesta, idOpstine = TO_NUMBER(:idOpstine)
             WHERE idMesta = :key_idMesta
        """,
    "delete": "DELETE FROM Mesto WHERE idMesta = :key_idMesta",
}
