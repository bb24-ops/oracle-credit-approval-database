"""Definicija tabele/pogleda PredsednikKreditnogOdbora: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Predsednici kreditnog odbora",
    "key_fields": ("idPredsednika",),
    "date_fields": (),
    "columns": (
        ("idPredsednika", "ID predsednika", 160),
        ("ime", "Ime", 220),
        ("prezime", "Prezime", 260),
    ),
    "select": """
            SELECT idPredsednika, ime, prezime
              FROM PredsednikKreditnogOdbora
             ORDER BY idPredsednika
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM PredsednikKreditnogOdbora",
    "insert": """
            INSERT INTO PredsednikKreditnogOdbora (idPredsednika, ime, prezime)
            VALUES (TO_NUMBER(:idPredsednika), :ime, :prezime)
        """,
    "update": """
            UPDATE PredsednikKreditnogOdbora
               SET idPredsednika = TO_NUMBER(:idPredsednika), ime = :ime, prezime = :prezime
             WHERE idPredsednika = :key_idPredsednika
        """,
    "delete": "DELETE FROM PredsednikKreditnogOdbora WHERE idPredsednika = :key_idPredsednika",
}
