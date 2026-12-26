"""Definicija tabele/pogleda ZahtevZaKredit: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Zahtevi za kredit",
    "key_fields": ("brojZahteva",),
    "date_fields": (),
    "columns": (
        ("brojZahteva", "Broj zahteva", 140),
        ("idVrsteKredita", "ID vrste kredita", 140),
        ("trazeniIznos", "Traženi iznos", 160),
        ("idValute", "ID valute", 100),
        ("rokMeseci", "Rok otplate (meseci)", 170),
        ("grejsMeseci", "Grejs period (meseci)", 170),
        ("depozitProcenat", "Depozit (%)", 130),
        ("ucesceProcenat", "Učešće (%)", 130),
        ("brojRacuna", "Broj tekućeg računa", 270),
        ("idPodatkaOPrimanju", "ID podatka o primanju", 180),
        ("JMBG", "JMBG vlasnika računa", 170),
        ("idInformacija", "ID opštih informacija", 180),
    ),
    "select": """
            SELECT brojZahteva, idVrsteKredita, trazeniIznos, idValute, rokMeseci,
                   grejsMeseci, depozitProcenat, ucesceProcenat, brojRacuna,
                   idPodatkaOPrimanju, JMBG, idInformacija
              FROM ZahtevZaKredit
             ORDER BY brojZahteva
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM ZahtevZaKredit",
    "insert": """
            INSERT INTO ZahtevZaKredit
                (brojZahteva, idVrsteKredita, trazeniIznos, idValute, rokMeseci,
                 grejsMeseci, depozitProcenat, ucesceProcenat, brojRacuna,
                 idPodatkaOPrimanju, JMBG, idInformacija)
            VALUES
                (TO_NUMBER(:brojZahteva), TO_NUMBER(:idVrsteKredita),
                 TO_NUMBER(:trazeniIznos), TO_NUMBER(:idValute), TO_NUMBER(:rokMeseci),
                 TO_NUMBER(:grejsMeseci), TO_NUMBER(:depozitProcenat),
                 TO_NUMBER(:ucesceProcenat), :brojRacuna,
                 TO_NUMBER(:idPodatkaOPrimanju), :JMBG, TO_NUMBER(:idInformacija))
        """,
    "update": """
            UPDATE ZahtevZaKredit
               SET brojZahteva = TO_NUMBER(:brojZahteva),
                   idVrsteKredita = TO_NUMBER(:idVrsteKredita),
                   trazeniIznos = TO_NUMBER(:trazeniIznos), idValute = TO_NUMBER(:idValute),
                   rokMeseci = TO_NUMBER(:rokMeseci), grejsMeseci = TO_NUMBER(:grejsMeseci),
                   depozitProcenat = TO_NUMBER(:depozitProcenat),
                   ucesceProcenat = TO_NUMBER(:ucesceProcenat),
                   idPodatkaOPrimanju = TO_NUMBER(:idPodatkaOPrimanju),
                   idInformacija = TO_NUMBER(:idInformacija)
                   {optional_updates}
             WHERE brojZahteva = :key_brojZahteva
        """,
    "optional_updates": {
        "brojRacuna": "brojRacuna = :brojRacuna",
        "JMBG": "JMBG = :JMBG",
    },
    "delete": "DELETE FROM ZahtevZaKredit WHERE brojZahteva = :key_brojZahteva",
}
