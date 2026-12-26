"""Definicija tabele/pogleda PlanOtplate: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Planovi otplate",
    "key_fields": ("idPlana",),
    "date_fields": ("datumIzradePlana",),
    "columns": (
        ("idPlana", "ID plana", 130),
        ("datumIzradePlana", "Datum izrade plana", 170),
        ("iznosKreditaUPlanu", "Iznos kredita u planu", 175),
        ("brojRataCelogKredita", "Broj rata celog kredita", 180),
        ("anuitet", "Anuitet", 150),
        ("NKS", "NKS (%)", 100),
        ("EKS", "EKS (%)", 100),
        ("trajanjeVazenjaMeseci", "Trajanje važenja (meseci)", 195),
        ("brojUgovora", "Broj ugovora", 145),
        ("idPotpisnika", "ID potpisnika", 130),
        ("idValute", "ID valute", 100),
    ),
    "select": """
            SELECT idPlana, TO_CHAR(datumIzradePlana, 'DD.MM.YYYY') AS datumIzradePlana,
                   iznosKreditaUPlanu, brojRataCelogKredita, anuitet, NKS, EKS,
                   trajanjeVazenjaMeseci, brojUgovora, idPotpisnika, idValute
              FROM PlanOtplate
             ORDER BY idPlana
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM PlanOtplate",
    "insert": """
            INSERT INTO PlanOtplate
                (idPlana, datumIzradePlana, iznosKreditaUPlanu, brojRataCelogKredita,
                 anuitet, NKS, EKS, trajanjeVazenjaMeseci, brojUgovora, idPotpisnika, idValute)
            VALUES
                (TO_NUMBER(:idPlana), TO_DATE(:datumIzradePlana, 'FXDD.MM.YYYY'),
                 TO_NUMBER(:iznosKreditaUPlanu), TO_NUMBER(:brojRataCelogKredita),
                 TO_NUMBER(:anuitet), TO_NUMBER(:NKS), TO_NUMBER(:EKS),
                 TO_NUMBER(:trajanjeVazenjaMeseci), TO_NUMBER(:brojUgovora),
                 TO_NUMBER(:idPotpisnika), TO_NUMBER(:idValute))
        """,
    "update": """
            UPDATE PlanOtplate
               SET idPlana = TO_NUMBER(:idPlana),
                   datumIzradePlana = TO_DATE(:datumIzradePlana, 'FXDD.MM.YYYY'),
                   iznosKreditaUPlanu = TO_NUMBER(:iznosKreditaUPlanu),
                   brojRataCelogKredita = TO_NUMBER(:brojRataCelogKredita),
                   anuitet = TO_NUMBER(:anuitet), NKS = TO_NUMBER(:NKS), EKS = TO_NUMBER(:EKS),
                   trajanjeVazenjaMeseci = TO_NUMBER(:trajanjeVazenjaMeseci),
                   brojUgovora = TO_NUMBER(:brojUgovora), idPotpisnika = TO_NUMBER(:idPotpisnika),
                   idValute = TO_NUMBER(:idValute)
             WHERE idPlana = :key_idPlana
        """,
    "delete": "DELETE FROM PlanOtplate WHERE idPlana = :key_idPlana",
}
