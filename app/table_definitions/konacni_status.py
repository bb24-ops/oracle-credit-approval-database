"""Definicija tabele/pogleda KonacniStatus: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Konačni statusi",
    "key_fields": ("idStatusa",),
    "date_fields": (),
    "columns": (
        ("idStatusa", "ID statusa", 150),
        ("nazivStatusa", "Naziv statusa", 430),
    ),
    "select": """
            SELECT idStatusa, nazivStatusa
              FROM KonacniStatus
             ORDER BY idStatusa
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM KonacniStatus",
    "insert": """
            INSERT INTO KonacniStatus (idStatusa, nazivStatusa)
            VALUES (TO_NUMBER(:idStatusa), :nazivStatusa)
        """,
    "update": """
            UPDATE KonacniStatus
               SET idStatusa = TO_NUMBER(:idStatusa), nazivStatusa = :nazivStatusa
             WHERE idStatusa = :key_idStatusa
        """,
    "delete": "DELETE FROM KonacniStatus WHERE idStatusa = :key_idStatusa",
}
