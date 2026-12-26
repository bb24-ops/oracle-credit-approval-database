"""Definicija tabele/pogleda MesecnoPrimanje: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Mesečna primanja",
    "key_fields": ("idPodatkaOPrimanju", "godina", "mesec"),
    "date_fields": (),
    "columns": (
        ("idPodatkaOPrimanju", "ID podatka o primanju", 190),
        ("godina", "Godina", 100),
        ("mesec", "Mesec", 100),
        ("brutoIznos", "Bruto iznos", 170),
        ("netoIznos", "Neto iznos", 170),
    ),
    "select": """
            SELECT idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos
              FROM MesecnoPrimanje
             ORDER BY idPodatkaOPrimanju, godina, mesec
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM MesecnoPrimanje",
    "insert": """
            INSERT INTO MesecnoPrimanje
                (idPodatkaOPrimanju, godina, mesec, brutoIznos, netoIznos)
            VALUES
                (TO_NUMBER(:idPodatkaOPrimanju), TO_NUMBER(:godina),
                 TO_NUMBER(:mesec), TO_NUMBER(:brutoIznos), TO_NUMBER(:netoIznos))
        """,
    "update": """
            UPDATE MesecnoPrimanje
               SET idPodatkaOPrimanju = TO_NUMBER(:idPodatkaOPrimanju),
                   godina = TO_NUMBER(:godina), mesec = TO_NUMBER(:mesec),
                   brutoIznos = TO_NUMBER(:brutoIznos), netoIznos = TO_NUMBER(:netoIznos)
             WHERE idPodatkaOPrimanju = :key_idPodatkaOPrimanju
               AND godina = :key_godina AND mesec = :key_mesec
        """,
    "delete": """
            DELETE FROM MesecnoPrimanje
             WHERE idPodatkaOPrimanju = :key_idPodatkaOPrimanju
               AND godina = :key_godina AND mesec = :key_mesec
        """,
}
