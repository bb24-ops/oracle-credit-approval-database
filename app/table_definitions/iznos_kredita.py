"""Definicija tabele/pogleda IznosKredita: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Rasponi iznosa kredita",
    "key_fields": ("idIznosa",),
    "date_fields": (),
    "columns": (
        ("idIznosa", "ID raspona", 140),
        ("minIznos", "Minimalni iznos", 210),
        ("maxIznos", "Maksimalni iznos", 210),
    ),
    "select": """
            SELECT idIznosa, minIznos, maxIznos
              FROM IznosKredita
             ORDER BY idIznosa
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM IznosKredita",
    "insert": """
            INSERT INTO IznosKredita (idIznosa, minIznos, maxIznos)
            VALUES (TO_NUMBER(:idIznosa), TO_NUMBER(:minIznos), TO_NUMBER(:maxIznos))
        """,
    "update": """
            UPDATE IznosKredita
               SET idIznosa = TO_NUMBER(:idIznosa), minIznos = TO_NUMBER(:minIznos),
                   maxIznos = TO_NUMBER(:maxIznos)
             WHERE idIznosa = :key_idIznosa
        """,
    "delete": "DELETE FROM IznosKredita WHERE idIznosa = :key_idIznosa",
}
