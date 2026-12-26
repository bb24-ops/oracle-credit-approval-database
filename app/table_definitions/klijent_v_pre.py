"""Definicija tabele/pogleda Klijent_V_Pre: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Klijenti pre vertikalnog particionisanja",
    "key_fields": ("JMBG",),
    "date_fields": ("datumRodjenja",),
    "columns": (
        ("JMBG", "JMBG", 150),
        ("ime", "Ime", 140),
        ("imeRoditelja", "Ime roditelja", 140),
        ("prezime", "Prezime", 160),
        ("datumRodjenja", "Datum rođenja", 140),
        ("pol", "Pol", 65),
        ("ulica", "Ulica", 200),
        ("broj", "Broj", 75),
        ("idMesta", "ID mesta", 90),
    ),
    "select": """
            SELECT JMBG, ime, imeRoditelja, prezime,
                   TO_CHAR(datumRodjenja, 'DD.MM.YYYY') AS datumRodjenja,
                   pol, ulica, broj, idMesta
              FROM Klijent_V_Pre
             ORDER BY JMBG
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Klijent_V_Pre",
    "insert": """
            INSERT INTO Klijent_V_Pre
                (JMBG, ime, imeRoditelja, prezime, datumRodjenja,
                 pol, ulica, broj, idMesta)
            VALUES
                (:JMBG, :ime, :imeRoditelja, :prezime,
                 TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                 :pol, :ulica, :broj, TO_NUMBER(:idMesta))
        """,
    "update": """
            UPDATE Klijent_V_Pre
               SET JMBG = :JMBG, ime = :ime, imeRoditelja = :imeRoditelja,
                   prezime = :prezime,
                   datumRodjenja = TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                   pol = :pol, ulica = :ulica, broj = :broj,
                   idMesta = TO_NUMBER(:idMesta)
             WHERE JMBG = :key_JMBG
        """,
    "delete": "DELETE FROM Klijent_V_Pre WHERE JMBG = :key_JMBG",
}
