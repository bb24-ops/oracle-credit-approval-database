"""Definicija tabele/pogleda Klijent_V_Detalji: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Klijenti - detaljni podaci",
    "key_fields": ("JMBG",),
    "date_fields": ("datumRodjenja",),
    "columns": (
        ("JMBG", "JMBG", 150),
        ("imeRoditelja", "Ime roditelja", 160),
        ("datumRodjenja", "Datum rođenja", 150),
        ("pol", "Pol", 65),
        ("ulica", "Ulica", 220),
        ("broj", "Broj", 75),
        ("idMesta", "ID mesta", 100),
    ),
    "select": """
            SELECT JMBG, imeRoditelja, TO_CHAR(datumRodjenja, 'DD.MM.YYYY') AS datumRodjenja,
                   pol, ulica, broj, idMesta
              FROM Klijent_V_Detalji
             ORDER BY JMBG
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Klijent_V_Detalji",
    "insert": """
            INSERT INTO Klijent_V_Detalji
                (JMBG, imeRoditelja, datumRodjenja, pol, ulica, broj, idMesta)
            VALUES
                (:JMBG, :imeRoditelja, TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                 :pol, :ulica, :broj, TO_NUMBER(:idMesta))
        """,
    "update": """
            UPDATE Klijent_V_Detalji
               SET JMBG = :JMBG, imeRoditelja = :imeRoditelja,
                   datumRodjenja = TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                   pol = :pol, ulica = :ulica, broj = :broj, idMesta = TO_NUMBER(:idMesta)
             WHERE JMBG = :key_JMBG
        """,
    "delete": "DELETE FROM Klijent_V_Detalji WHERE JMBG = :key_JMBG",
}
