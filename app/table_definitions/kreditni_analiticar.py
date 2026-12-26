"""Definicija tabele/pogleda KreditniAnaliticar: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Kreditni analitičari",
    "key_fields": ("idAnaliticara",),
    "date_fields": (),
    "columns": (
        ("idAnaliticara", "ID analitičara", 150),
        ("ime", "Ime", 220),
        ("prezime", "Prezime", 260),
    ),
    "select": """
            SELECT idAnaliticara, ime, prezime
              FROM KreditniAnaliticar
             ORDER BY idAnaliticara
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM KreditniAnaliticar",
    "insert": """
            INSERT INTO KreditniAnaliticar (idAnaliticara, ime, prezime)
            VALUES (TO_NUMBER(:idAnaliticara), :ime, :prezime)
        """,
    "update": """
            UPDATE KreditniAnaliticar
               SET idAnaliticara = TO_NUMBER(:idAnaliticara), ime = :ime, prezime = :prezime
             WHERE idAnaliticara = :key_idAnaliticara
        """,
    "delete": "DELETE FROM KreditniAnaliticar WHERE idAnaliticara = :key_idAnaliticara",
}
