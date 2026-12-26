"""Definicija tabele/pogleda Poslodavac: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Poslodavci",
    "key_fields": ("mbPoslodavca",),
    "date_fields": ("datumOsnivanja",),
    "columns": (
        ("mbPoslodavca", "MB poslodavca", 125),
        ("PIB", "PIB", 110),
        ("naziv", "Naziv", 280),
        ("datumOsnivanja", "Datum osnivanja", 140),
        ("ulica", "Ulica", 220),
        ("broj", "Broj", 75),
        ("idMesta", "ID mesta", 90),
    ),
    "select": """
            SELECT mbPoslodavca, PIB, naziv,
                   TO_CHAR(datumOsnivanja, 'DD.MM.YYYY') AS datumOsnivanja,
                   ulica, broj, idMesta
              FROM Poslodavac
             ORDER BY mbPoslodavca
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Poslodavac",
    "insert": """
            INSERT INTO Poslodavac
                (mbPoslodavca, PIB, naziv, datumOsnivanja, ulica, broj, idMesta)
            VALUES
                (:mbPoslodavca, :PIB, :naziv,
                 TO_DATE(:datumOsnivanja, 'FXDD.MM.YYYY'), :ulica, :broj,
                 TO_NUMBER(:idMesta))
        """,
    "update": """
            UPDATE Poslodavac
               SET mbPoslodavca = :mbPoslodavca, PIB = :PIB, naziv = :naziv,
                   datumOsnivanja = TO_DATE(:datumOsnivanja, 'FXDD.MM.YYYY'),
                   ulica = :ulica, broj = :broj, idMesta = TO_NUMBER(:idMesta)
             WHERE mbPoslodavca = :key_mbPoslodavca
        """,
    "delete": "DELETE FROM Poslodavac WHERE mbPoslodavca = :key_mbPoslodavca",
}
