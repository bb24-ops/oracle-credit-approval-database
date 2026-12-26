"""Definicija tabele/pogleda Odluka: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Odluke o kreditu",
    "key_fields": ("brojOdluke",),
    "date_fields": ("datumOdluke",),
    "columns": (
        ("brojOdluke", "Broj odluke", 140),
        ("datumOdluke", "Datum odluke", 150),
        ("odobreniIznos", "Odobreni iznos", 160),
        ("rokMeseci", "Rok otplate (meseci)", 170),
        ("NKS", "NKS (%)", 100),
        ("EKS", "EKS (%)", 100),
        ("mesecnaRata", "Mesečna rata", 150),
        ("idNacinaOtplate", "ID načina otplate", 150),
        ("brojZahteva", "Broj zahteva", 140),
        ("idAnaliticara", "ID kreditnog analitičara", 185),
        ("idPredsednika", "ID predsednika odbora", 180),
        ("idStatusa", "ID konačnog statusa", 165),
        ("idMesta", "ID mesta", 100),
        ("nazivStatusa", "Naziv konačnog statusa", 310),
    ),
    "select": """
            SELECT brojOdluke, TO_CHAR(datumOdluke, 'DD.MM.YYYY') AS datumOdluke,
                   odobreniIznos, rokMeseci, NKS, EKS, mesecnaRata, idNacinaOtplate,
                   brojZahteva, idAnaliticara, idPredsednika, idStatusa, idMesta, nazivStatusa
              FROM Odluka
             ORDER BY brojOdluke
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Odluka",
    "insert": """
            INSERT INTO Odluka
                (brojOdluke, datumOdluke, odobreniIznos, rokMeseci, NKS, EKS,
                 mesecnaRata, idNacinaOtplate, brojZahteva, idAnaliticara,
                 idPredsednika, idStatusa, idMesta, nazivStatusa)
            VALUES
                (TO_NUMBER(:brojOdluke), TO_DATE(:datumOdluke, 'FXDD.MM.YYYY'),
                 TO_NUMBER(:odobreniIznos), TO_NUMBER(:rokMeseci), TO_NUMBER(:NKS),
                 TO_NUMBER(:EKS), TO_NUMBER(:mesecnaRata), TO_NUMBER(:idNacinaOtplate),
                 TO_NUMBER(:brojZahteva), TO_NUMBER(:idAnaliticara),
                 TO_NUMBER(:idPredsednika), TO_NUMBER(:idStatusa), TO_NUMBER(:idMesta),
                 :nazivStatusa)
        """,
    "update": """
            UPDATE Odluka
               SET brojOdluke = TO_NUMBER(:brojOdluke),
                   datumOdluke = TO_DATE(:datumOdluke, 'FXDD.MM.YYYY'),
                   odobreniIznos = TO_NUMBER(:odobreniIznos), rokMeseci = TO_NUMBER(:rokMeseci),
                   NKS = TO_NUMBER(:NKS), EKS = TO_NUMBER(:EKS),
                   mesecnaRata = TO_NUMBER(:mesecnaRata), idNacinaOtplate = TO_NUMBER(:idNacinaOtplate),
                   brojZahteva = TO_NUMBER(:brojZahteva), idAnaliticara = TO_NUMBER(:idAnaliticara),
                   idPredsednika = TO_NUMBER(:idPredsednika), idMesta = TO_NUMBER(:idMesta)
                   {optional_updates}
             WHERE brojOdluke = :key_brojOdluke
        """,
    "optional_updates": {
        "idStatusa": "idStatusa = TO_NUMBER(:idStatusa)",
        "nazivStatusa": "nazivStatusa = :nazivStatusa",
    },
    "delete": "DELETE FROM Odluka WHERE brojOdluke = :key_brojOdluke",
}
