"""Definicija tabele/pogleda VrstaKredita: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Vrste kredita",
    "key_fields": ("idVrsteKredita",),
    "date_fields": (),
    "columns": (
        ("idVrsteKredita", "ID vrste kredita", 160),
        ("nazivVrsteKredita", "Naziv vrste kredita", 430),
    ),
    "select": """
            SELECT idVrsteKredita, nazivVrsteKredita
              FROM VrstaKredita
             ORDER BY idVrsteKredita
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM VrstaKredita",
    "insert": """
            INSERT INTO VrstaKredita (idVrsteKredita, nazivVrsteKredita)
            VALUES (TO_NUMBER(:idVrsteKredita), :nazivVrsteKredita)
        """,
    "update": """
            UPDATE VrstaKredita
               SET idVrsteKredita = TO_NUMBER(:idVrsteKredita), nazivVrsteKredita = :nazivVrsteKredita
             WHERE idVrsteKredita = :key_idVrsteKredita
        """,
    "delete": "DELETE FROM VrstaKredita WHERE idVrsteKredita = :key_idVrsteKredita",
}
