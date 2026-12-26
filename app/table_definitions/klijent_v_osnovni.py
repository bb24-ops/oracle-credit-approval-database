"""Definicija tabele/pogleda Klijent_V_Osnovni: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Klijenti - osnovni podaci",
    "key_fields": ("JMBG",),
    "date_fields": (),
    "columns": (
        ("JMBG", "JMBG", 150),
        ("ime", "Ime", 220),
        ("prezime", "Prezime", 260),
    ),
    "select": """
            SELECT JMBG, ime, prezime
              FROM Klijent_V_Osnovni
             ORDER BY JMBG
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Klijent_V_Osnovni",
    "insert": """
            INSERT INTO Klijent_V_Osnovni (JMBG, ime, prezime)
            VALUES (:JMBG, :ime, :prezime)
        """,
    "update": """
            UPDATE Klijent_V_Osnovni
               SET JMBG = :JMBG, ime = :ime, prezime = :prezime
             WHERE JMBG = :key_JMBG
        """,
    "delete": "DELETE FROM Klijent_V_Osnovni WHERE JMBG = :key_JMBG",
}
