"""Definicija tabele/pogleda OvlasceniPotpisnik: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Ovlašćeni potpisnici",
    "key_fields": ("idPotpisnika",),
    "date_fields": (),
    "columns": (
        ("idPotpisnika", "ID potpisnika", 150),
        ("ime", "Ime", 220),
        ("prezime", "Prezime", 260),
    ),
    "select": """
            SELECT idPotpisnika, ime, prezime
              FROM OvlasceniPotpisnik
             ORDER BY idPotpisnika
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM OvlasceniPotpisnik",
    "insert": """
            INSERT INTO OvlasceniPotpisnik (idPotpisnika, ime, prezime)
            VALUES (TO_NUMBER(:idPotpisnika), :ime, :prezime)
        """,
    "update": """
            UPDATE OvlasceniPotpisnik
               SET idPotpisnika = TO_NUMBER(:idPotpisnika), ime = :ime, prezime = :prezime
             WHERE idPotpisnika = :key_idPotpisnika
        """,
    "delete": "DELETE FROM OvlasceniPotpisnik WHERE idPotpisnika = :key_idPotpisnika",
}
