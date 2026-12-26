"""Definicija tabele/pogleda Opstina: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Opštine",
    "key_fields": ("idOpstine",),
    "date_fields": (),
    "columns": (
        ("idOpstine", "ID opštine", 150),
        ("nazivOpstine", "Naziv opštine", 430),
    ),
    "select": """
            SELECT idOpstine, nazivOpstine
              FROM Opstina
             ORDER BY idOpstine
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Opstina",
    "insert": """
            INSERT INTO Opstina (idOpstine, nazivOpstine)
            VALUES (TO_NUMBER(:idOpstine), :nazivOpstine)
        """,
    "update": """
            UPDATE Opstina
               SET idOpstine = TO_NUMBER(:idOpstine), nazivOpstine = :nazivOpstine
             WHERE idOpstine = :key_idOpstine
        """,
    "delete": "DELETE FROM Opstina WHERE idOpstine = :key_idOpstine",
}
