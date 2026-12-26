"""Definicija tabele/pogleda OpsteInformacije: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Opšte informacije o kreditu",
    "key_fields": ("idInformacija",),
    "date_fields": (),
    "columns": (
        ("idInformacija", "ID informacija", 140),
        ("kategorijaKorisnika", "Kategorija korisnika", 290),
        ("NKS", "NKS (%)", 100),
        ("interkalarnaStopa", "Interkalarna stopa (%)", 180),
        ("idVrsteKredita", "ID vrste kredita", 150),
        ("idValute", "ID valute", 110),
        ("idRoka", "ID roka otplate", 150),
        ("idIznosa", "ID raspona iznosa", 170),
        ("minRokMeseci", "Minimalni rok (kopija)", 190),
        ("maxRokMeseci", "Maksimalni rok (kopija)", 190),
    ),
    "select": """
            SELECT idInformacija, kategorijaKorisnika, NKS, interkalarnaStopa,
                   idVrsteKredita, idValute, idRoka, idIznosa, minRokMeseci, maxRokMeseci
              FROM OpsteInformacije
             ORDER BY idInformacija
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM OpsteInformacije",
    "insert": """
            INSERT INTO OpsteInformacije
                (idInformacija, kategorijaKorisnika, NKS, interkalarnaStopa,
                 idVrsteKredita, idValute, idRoka, idIznosa, minRokMeseci, maxRokMeseci)
            VALUES
                (TO_NUMBER(:idInformacija), :kategorijaKorisnika, TO_NUMBER(:NKS),
                 TO_NUMBER(:interkalarnaStopa), TO_NUMBER(:idVrsteKredita), TO_NUMBER(:idValute),
                 TO_NUMBER(:idRoka), TO_NUMBER(:idIznosa), TO_NUMBER(:minRokMeseci),
                 TO_NUMBER(:maxRokMeseci))
        """,
    "update": """
            UPDATE OpsteInformacije
               SET idInformacija = TO_NUMBER(:idInformacija), kategorijaKorisnika = :kategorijaKorisnika,
                   NKS = TO_NUMBER(:NKS), interkalarnaStopa = TO_NUMBER(:interkalarnaStopa),
                   idVrsteKredita = TO_NUMBER(:idVrsteKredita), idValute = TO_NUMBER(:idValute),
                   idIznosa = TO_NUMBER(:idIznosa)
                   {optional_updates}
             WHERE idInformacija = :key_idInformacija
        """,
    "optional_updates": {
        "idRoka": "idRoka = TO_NUMBER(:idRoka)",
        "minRokMeseci": "minRokMeseci = TO_NUMBER(:minRokMeseci)",
        "maxRokMeseci": "maxRokMeseci = TO_NUMBER(:maxRokMeseci)",
    },
    "delete": "DELETE FROM OpsteInformacije WHERE idInformacija = :key_idInformacija",
}
