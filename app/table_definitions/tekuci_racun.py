"""Definicija tabele/pogleda TekuciRacun: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Tekući računi",
    "key_fields": ("brojRacuna",),
    "date_fields": ("datumOtvaranja", "datumZatvaranja"),
    "columns": (
        ("brojRacuna", "Broj računa", 270),
        ("datumOtvaranja", "Datum otvaranja", 150),
        ("datumZatvaranja", "Datum zatvaranja", 150),
        ("statusRacuna", "Status računa", 150),
        ("JMBG", "JMBG vlasnika", 160),
    ),
    "select": """
            SELECT brojRacuna,
                   TO_CHAR(datumOtvaranja, 'DD.MM.YYYY') AS datumOtvaranja,
                   TO_CHAR(datumZatvaranja, 'DD.MM.YYYY') AS datumZatvaranja,
                   statusRacuna, JMBG
              FROM TekuciRacun
             ORDER BY brojRacuna
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM TekuciRacun",
    "insert": """
            INSERT INTO TekuciRacun
                (brojRacuna, datumOtvaranja, datumZatvaranja, statusRacuna, JMBG)
            VALUES
                (:brojRacuna,
                 TO_DATE(:datumOtvaranja, 'FXDD.MM.YYYY'),
                 TO_DATE(:datumZatvaranja, 'FXDD.MM.YYYY'),
                 :statusRacuna, :JMBG)
        """,
    "update": """
            UPDATE TekuciRacun
               SET brojRacuna = :brojRacuna,
                   datumOtvaranja = TO_DATE(:datumOtvaranja, 'FXDD.MM.YYYY'),
                   datumZatvaranja = TO_DATE(:datumZatvaranja, 'FXDD.MM.YYYY'),
                   statusRacuna = :statusRacuna,
                   JMBG = :JMBG
             WHERE brojRacuna = :key_brojRacuna
        """,
    "delete": "DELETE FROM TekuciRacun WHERE brojRacuna = :key_brojRacuna",
}
