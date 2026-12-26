"""Definicija tabele/pogleda VrstaDuga: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Vrste duga",
    "key_fields": ("idVrsteDuga",),
    "date_fields": (),
    "columns": (
        ("idVrsteDuga", "ID vrste duga", 150),
        ("nazivVrsteDuga", "Naziv vrste duga", 400),
    ),
    "select": """
            SELECT idVrsteDuga, nazivVrsteDuga
              FROM VrstaDuga
             ORDER BY idVrsteDuga
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM VrstaDuga",
    "insert": """
            INSERT INTO VrstaDuga (idVrsteDuga, nazivVrsteDuga)
            VALUES (TO_NUMBER(:idVrsteDuga), :nazivVrsteDuga)
        """,
    "update": """
            UPDATE VrstaDuga
               SET idVrsteDuga = TO_NUMBER(:idVrsteDuga), nazivVrsteDuga = :nazivVrsteDuga
             WHERE idVrsteDuga = :key_idVrsteDuga
        """,
    "delete": "DELETE FROM VrstaDuga WHERE idVrsteDuga = :key_idVrsteDuga",
}
