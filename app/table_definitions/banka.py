"""Definicija tabele/pogleda Banka: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Banke",
    "key_fields": ("idBanke",),
    "date_fields": (),
    "columns": (
        ("idBanke", "ID banke", 140),
        ("nazivBanke", "Naziv banke", 360),
        ("sifraBanke", "Šifra banke", 150),
    ),
    "select": """
            SELECT idBanke, nazivBanke, sifraBanke
              FROM Banka
             ORDER BY idBanke
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM Banka",
    "insert": """
            INSERT INTO Banka (idBanke, nazivBanke, sifraBanke)
            VALUES (TO_NUMBER(:idBanke), :nazivBanke, :sifraBanke)
        """,
    "update": """
            UPDATE Banka
               SET idBanke = TO_NUMBER(:idBanke), nazivBanke = :nazivBanke, sifraBanke = :sifraBanke
             WHERE idBanke = :key_idBanke
        """,
    "delete": "DELETE FROM Banka WHERE idBanke = :key_idBanke",
}
