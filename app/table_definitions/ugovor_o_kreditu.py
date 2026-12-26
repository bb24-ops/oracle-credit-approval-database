"""Definicija tabele/pogleda UgovorOKreditu: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Ugovori o kreditu",
    "key_fields": ("brojUgovora",),
    "date_fields": ("datumZakljucenja", "pocetakRokaOtplate", "datumPocetkaUslovneNKS"),
    "columns": (
        ("brojUgovora", "Broj ugovora", 145),
        ("datumZakljucenja", "Datum zaključenja", 160),
        ("iznosKredita", "Iznos kredita", 160),
        ("idValute", "ID valute", 100),
        ("rokMeseci", "Rok otplate (meseci)", 170),
        ("pocetakRokaOtplate", "Početak roka otplate", 175),
        ("NKS", "NKS (%)", 100),
        ("datumPocetkaUslovneNKS", "Početak uslovne NKS", 180),
        ("EKSNaDanUgovora", "EKS na dan ugovora (%)", 190),
        ("brojOdluke", "Broj odluke", 140),
        ("idMesta", "ID mesta", 100),
        ("idPotpisnika", "ID potpisnika", 130),
        ("idVrsteKredita", "ID vrste kredita", 140),
        ("imePotpisnika", "Ime potpisnika", 170),
        ("prezimePotpisnika", "Prezime potpisnika", 190),
    ),
    "select": """
            SELECT brojUgovora, TO_CHAR(datumZakljucenja, 'DD.MM.YYYY') AS datumZakljucenja,
                   iznosKredita, idValute, rokMeseci,
                   TO_CHAR(pocetakRokaOtplate, 'DD.MM.YYYY') AS pocetakRokaOtplate, NKS,
                   TO_CHAR(datumPocetkaUslovneNKS, 'DD.MM.YYYY') AS datumPocetkaUslovneNKS,
                   EKSNaDanUgovora, brojOdluke, idMesta, idPotpisnika, idVrsteKredita,
                   imePotpisnika, prezimePotpisnika
              FROM UgovorOKreditu
             ORDER BY brojUgovora
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM UgovorOKreditu",
    "insert": """
            INSERT INTO UgovorOKreditu
                (brojUgovora, datumZakljucenja, iznosKredita, idValute, rokMeseci,
                 pocetakRokaOtplate, NKS, datumPocetkaUslovneNKS, EKSNaDanUgovora,
                 brojOdluke, idMesta, idPotpisnika, idVrsteKredita, imePotpisnika, prezimePotpisnika)
            VALUES
                (TO_NUMBER(:brojUgovora), TO_DATE(:datumZakljucenja, 'FXDD.MM.YYYY'),
                 TO_NUMBER(:iznosKredita), TO_NUMBER(:idValute), TO_NUMBER(:rokMeseci),
                 TO_DATE(:pocetakRokaOtplate, 'FXDD.MM.YYYY'), TO_NUMBER(:NKS),
                 TO_DATE(:datumPocetkaUslovneNKS, 'FXDD.MM.YYYY'), TO_NUMBER(:EKSNaDanUgovora),
                 TO_NUMBER(:brojOdluke), TO_NUMBER(:idMesta), TO_NUMBER(:idPotpisnika),
                 TO_NUMBER(:idVrsteKredita), :imePotpisnika, :prezimePotpisnika)
        """,
    "update": """
            UPDATE UgovorOKreditu
               SET brojUgovora = TO_NUMBER(:brojUgovora),
                   datumZakljucenja = TO_DATE(:datumZakljucenja, 'FXDD.MM.YYYY'),
                   iznosKredita = TO_NUMBER(:iznosKredita), idValute = TO_NUMBER(:idValute),
                   rokMeseci = TO_NUMBER(:rokMeseci),
                   pocetakRokaOtplate = TO_DATE(:pocetakRokaOtplate, 'FXDD.MM.YYYY'),
                   NKS = TO_NUMBER(:NKS),
                   datumPocetkaUslovneNKS = TO_DATE(:datumPocetkaUslovneNKS, 'FXDD.MM.YYYY'),
                   EKSNaDanUgovora = TO_NUMBER(:EKSNaDanUgovora),
                   brojOdluke = TO_NUMBER(:brojOdluke), idMesta = TO_NUMBER(:idMesta),
                   idVrsteKredita = TO_NUMBER(:idVrsteKredita)
                   {optional_updates}
             WHERE brojUgovora = :key_brojUgovora
        """,
    "optional_updates": {
        "idPotpisnika": "idPotpisnika = TO_NUMBER(:idPotpisnika)",
        "imePotpisnika": "imePotpisnika = :imePotpisnika",
        "prezimePotpisnika": "prezimePotpisnika = :prezimePotpisnika",
    },
    "delete": "DELETE FROM UgovorOKreditu WHERE brojUgovora = :key_brojUgovora",
}
