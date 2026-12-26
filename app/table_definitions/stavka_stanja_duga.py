"""Definicija tabele/pogleda StavkaStanjaDuga: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Stavke stanja duga",
    "key_fields": ("idPlana", "rbStavkeDuga"),
    "date_fields": (),
    "columns": (
        ("idPlana", "ID plana", 140),
        ("rbStavkeDuga", "Redni broj stavke duga", 180),
        ("iznosDuga", "Iznos duga", 170),
        ("idVrsteDuga", "ID vrste duga", 145),
        ("nazivVrsteDuga", "Naziv vrste duga", 290),
    ),
    "select": """
            SELECT idPlana, rbStavkeDuga, iznosDuga, idVrsteDuga, nazivVrsteDuga
              FROM StavkaStanjaDuga
             ORDER BY idPlana, rbStavkeDuga
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM StavkaStanjaDuga",
    "insert": """
            INSERT INTO StavkaStanjaDuga
                (idPlana, rbStavkeDuga, iznosDuga, idVrsteDuga, nazivVrsteDuga)
            VALUES
                (TO_NUMBER(:idPlana), TO_NUMBER(:rbStavkeDuga), TO_NUMBER(:iznosDuga),
                 TO_NUMBER(:idVrsteDuga), :nazivVrsteDuga)
        """,
    "update": """
            UPDATE StavkaStanjaDuga
               SET idPlana = TO_NUMBER(:idPlana), rbStavkeDuga = TO_NUMBER(:rbStavkeDuga),
                   iznosDuga = TO_NUMBER(:iznosDuga)
                   {optional_updates}
             WHERE idPlana = :key_idPlana AND rbStavkeDuga = :key_rbStavkeDuga
        """,
    "optional_updates": {
        "idVrsteDuga": "idVrsteDuga = TO_NUMBER(:idVrsteDuga)",
        "nazivVrsteDuga": "nazivVrsteDuga = :nazivVrsteDuga",
    },
    "delete": "DELETE FROM StavkaStanjaDuga WHERE idPlana = :key_idPlana AND rbStavkeDuga = :key_rbStavkeDuga",
}
