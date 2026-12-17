TABLES = {
    "Poslodavac": {
        "title": "Poslodavci",
        "key": "mbPoslodavca",
        "date_field": "datumOsnivanja",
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
             WHERE mbPoslodavca = :original_key
        """,
        "delete": "DELETE FROM Poslodavac WHERE mbPoslodavca = :record_key",
    },
    "Klijent": {
        "title": "Klijenti",
        "key": "JMBG",
        "date_field": "datumRodjenja",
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
              FROM Klijent
             ORDER BY JMBG
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Klijent",
        "insert": """
            INSERT INTO Klijent
                (JMBG, ime, imeRoditelja, prezime, datumRodjenja,
                 pol, ulica, broj, idMesta)
            VALUES
                (:JMBG, :ime, :imeRoditelja, :prezime,
                 TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                 :pol, :ulica, :broj, TO_NUMBER(:idMesta))
        """,
        "update": """
            UPDATE Klijent
               SET JMBG = :JMBG, ime = :ime, imeRoditelja = :imeRoditelja,
                   prezime = :prezime,
                   datumRodjenja = TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                   pol = :pol, ulica = :ulica, broj = :broj,
                   idMesta = TO_NUMBER(:idMesta)
             WHERE JMBG = :original_key
        """,
        "delete": "DELETE FROM Klijent WHERE JMBG = :record_key",
    },
}
