"""Definicija tabele/pogleda Valuta: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Valute",
    "key_fields": ("idValute",),
    "date_fields": (),
    "columns": (
        ("idValute", "ID valute", 140),
        ("oznakaValute", "Oznaka valute", 160),
        ("nazivValute", "Naziv valute", 340),
    ),
    "select": """
            SELECT idValute, oznakaValute, nazivValute
              FROM Valuta
             ORDER BY idValute
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Valuta",
    "insert": """
            INSERT INTO Valuta (idValute, oznakaValute, nazivValute)
            VALUES (TO_NUMBER(:idValute), :oznakaValute, :nazivValute)
        """,
    "update": """
            UPDATE Valuta
               SET idValute = TO_NUMBER(:idValute), oznakaValute = :oznakaValute, nazivValute = :nazivValute
             WHERE idValute = :key_idValute
        """,
    "delete": "DELETE FROM Valuta WHERE idValute = :key_idValute",
}
