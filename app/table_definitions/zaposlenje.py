"""Definicija tabele/pogleda Zaposlenje: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Zaposlenja",
    "key_fields": ("JMBG", "mbPoslodavca"),
    "date_fields": ("pocetakRadnogOdnosa", "istekRadnogOdnosa"),
    "columns": (
        ("JMBG", "JMBG klijenta", 160),
        ("mbPoslodavca", "MB poslodavca", 130),
        ("vrstaRadnogOdnosa", "Vrsta radnog odnosa", 180),
        ("pocetakRadnogOdnosa", "Početak radnog odnosa", 170),
        ("istekRadnogOdnosa", "Istek radnog odnosa", 170),
        ("zanimanje", "Zanimanje", 180),
        ("pozicija", "Pozicija", 180),
        ("nazivPoslodavca", "Naziv poslodavca", 270),
    ),
    "select": """
            SELECT JMBG, mbPoslodavca, vrstaRadnogOdnosa,
                   TO_CHAR(pocetakRadnogOdnosa, 'DD.MM.YYYY') AS pocetakRadnogOdnosa,
                   TO_CHAR(istekRadnogOdnosa, 'DD.MM.YYYY') AS istekRadnogOdnosa,
                   zanimanje, pozicija, nazivPoslodavca
              FROM Zaposlenje
             ORDER BY JMBG, mbPoslodavca
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Zaposlenje",
    "insert": """
            INSERT INTO Zaposlenje
                (JMBG, mbPoslodavca, vrstaRadnogOdnosa, pocetakRadnogOdnosa,
                 istekRadnogOdnosa, zanimanje, pozicija, nazivPoslodavca)
            VALUES
                (:JMBG, :mbPoslodavca, :vrstaRadnogOdnosa,
                 TO_DATE(:pocetakRadnogOdnosa, 'FXDD.MM.YYYY'),
                 TO_DATE(:istekRadnogOdnosa, 'FXDD.MM.YYYY'),
                 :zanimanje, :pozicija, :nazivPoslodavca)
        """,
    "update": """
            UPDATE Zaposlenje
               SET JMBG = :JMBG, mbPoslodavca = :mbPoslodavca,
                   vrstaRadnogOdnosa = :vrstaRadnogOdnosa,
                   pocetakRadnogOdnosa = TO_DATE(:pocetakRadnogOdnosa, 'FXDD.MM.YYYY'),
                   istekRadnogOdnosa = TO_DATE(:istekRadnogOdnosa, 'FXDD.MM.YYYY'),
                   zanimanje = :zanimanje, pozicija = :pozicija,
                   nazivPoslodavca = :nazivPoslodavca
             WHERE JMBG = :key_JMBG AND mbPoslodavca = :key_mbPoslodavca
        """,
    "delete": """
            DELETE FROM Zaposlenje
             WHERE JMBG = :key_JMBG AND mbPoslodavca = :key_mbPoslodavca
        """,
}
