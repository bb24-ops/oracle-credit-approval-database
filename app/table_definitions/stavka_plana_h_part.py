"""Definicija tabele/pogleda StavkaPlana_H_Part: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Particionisane stavke plana",
    "key_fields": ("idPlana", "period"),
    "date_fields": ("datumDospeca",),
    "columns": (
        ("idPlana", "ID plana", 130),
        ("period", "Period", 100),
        ("datumDospeca", "Datum dospeća", 150),
        ("planiranaIsplataKredita", "Planirana isplata kredita", 190),
        ("drugeIsplate", "Druge isplate", 145),
        ("anuitet", "Anuitet", 145),
        ("deoGlavnice", "Deo glavnice", 145),
        ("deoKamate", "Deo kamate", 145),
        ("drugeUplate", "Druge uplate", 145),
        ("stanjeKredita", "Stanje kredita", 160),
        ("tokDepozita", "Tok depozita", 145),
        ("opis", "Opis", 290),
        ("netoNovcaniTok", "Neto novčani tok", 170),
        ("diskontovaniNetoTok", "Diskontovani neto tok", 180),
    ),
    "select": """
            SELECT idPlana, period, TO_CHAR(datumDospeca, 'DD.MM.YYYY') AS datumDospeca,
                   planiranaIsplataKredita, drugeIsplate, anuitet, deoGlavnice, deoKamate,
                   drugeUplate, stanjeKredita, tokDepozita, opis, netoNovcaniTok, diskontovaniNetoTok
              FROM StavkaPlana_H_Part s
             ORDER BY s.datumDospeca, s.idPlana, s.period
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM StavkaPlana_H_Part",
    "insert": """
            INSERT INTO StavkaPlana_H_Part
                (idPlana, period, datumDospeca, planiranaIsplataKredita, drugeIsplate,
                 anuitet, deoGlavnice, deoKamate, drugeUplate, stanjeKredita, tokDepozita,
                 opis, netoNovcaniTok, diskontovaniNetoTok)
            VALUES
                (TO_NUMBER(:idPlana), TO_NUMBER(:period), TO_DATE(:datumDospeca, 'FXDD.MM.YYYY'),
                 TO_NUMBER(:planiranaIsplataKredita), TO_NUMBER(:drugeIsplate), TO_NUMBER(:anuitet),
                 TO_NUMBER(:deoGlavnice), TO_NUMBER(:deoKamate), TO_NUMBER(:drugeUplate),
                 TO_NUMBER(:stanjeKredita), TO_NUMBER(:tokDepozita), :opis,
                 TO_NUMBER(:netoNovcaniTok), TO_NUMBER(:diskontovaniNetoTok))
        """,
    "update": """
            UPDATE StavkaPlana_H_Part
               SET idPlana = TO_NUMBER(:idPlana), period = TO_NUMBER(:period),
                   datumDospeca = TO_DATE(:datumDospeca, 'FXDD.MM.YYYY'),
                   planiranaIsplataKredita = TO_NUMBER(:planiranaIsplataKredita),
                   drugeIsplate = TO_NUMBER(:drugeIsplate), anuitet = TO_NUMBER(:anuitet),
                   deoGlavnice = TO_NUMBER(:deoGlavnice), deoKamate = TO_NUMBER(:deoKamate),
                   drugeUplate = TO_NUMBER(:drugeUplate), stanjeKredita = TO_NUMBER(:stanjeKredita),
                   tokDepozita = TO_NUMBER(:tokDepozita), opis = :opis,
                   netoNovcaniTok = TO_NUMBER(:netoNovcaniTok),
                   diskontovaniNetoTok = TO_NUMBER(:diskontovaniNetoTok)
             WHERE idPlana = :key_idPlana AND period = :key_period
        """,
    "delete": "DELETE FROM StavkaPlana_H_Part WHERE idPlana = :key_idPlana AND period = :key_period",
}
