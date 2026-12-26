"""Definicija tabele/pogleda PodatakOPrimanju: kolone, kljucevi i SQL naredbe."""

# "title": naslov prikaza; "columns": nazivi i sirine kolona.
# "select", "insert", "update", "delete": SQL koji izvrsava database.py.
CONFIG = {
    "title": "Podaci o primanjima",
    "key_fields": ("idPodatkaOPrimanju",),
    "date_fields": (),
    "columns": (
        ("idPodatkaOPrimanju", "ID podatka o primanju", 170),
        ("iznosPrimanja", "Iznos primanja", 145),
        ("brojRacunaZaZaradu", "Broj računa za zaradu", 270),
        ("idBanke", "ID banke", 90),
        ("racunURaiffeisen", "Raiffeisen račun (0/1)", 170),
        ("isplataGotovine", "Isplata gotovine (0/1)", 170),
        ("JMBG", "JMBG klijenta", 160),
        ("mbPoslodavca", "MB poslodavca", 130),
        ("prosecnaBrutoZarada", "Prosečna bruto zarada", 175),
        ("prosecnaNetoZarada", "Prosečna neto zarada", 175),
        ("poslednjiNetoIznos", "Poslednji neto iznos", 170),
    ),
    "select": """
            SELECT idPodatkaOPrimanju, iznosPrimanja, brojRacunaZaZaradu,
                   idBanke, racunURaiffeisen, isplataGotovine, JMBG, mbPoslodavca,
                   prosecnaBrutoZarada, prosecnaNetoZarada, poslednjiNetoIznos
              FROM PodatakOPrimanju
             ORDER BY idPodatkaOPrimanju
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
    "count": "SELECT COUNT(*) FROM PodatakOPrimanju",
    "insert": """
            INSERT INTO PodatakOPrimanju
                (idPodatkaOPrimanju, iznosPrimanja, brojRacunaZaZaradu,
                 idBanke, racunURaiffeisen, isplataGotovine, JMBG, mbPoslodavca,
                 prosecnaBrutoZarada, prosecnaNetoZarada, poslednjiNetoIznos)
            VALUES
                (TO_NUMBER(:idPodatkaOPrimanju), TO_NUMBER(:iznosPrimanja),
                 :brojRacunaZaZaradu, TO_NUMBER(:idBanke),
                 TO_NUMBER(:racunURaiffeisen), TO_NUMBER(:isplataGotovine),
                 :JMBG, :mbPoslodavca, TO_NUMBER(:prosecnaBrutoZarada),
                 TO_NUMBER(:prosecnaNetoZarada), TO_NUMBER(:poslednjiNetoIznos))
        """,
    "update": """
            UPDATE PodatakOPrimanju
               SET idPodatkaOPrimanju = TO_NUMBER(:idPodatkaOPrimanju),
                   iznosPrimanja = TO_NUMBER(:iznosPrimanja),
                   brojRacunaZaZaradu = :brojRacunaZaZaradu,
                   idBanke = TO_NUMBER(:idBanke),
                   racunURaiffeisen = TO_NUMBER(:racunURaiffeisen),
                   isplataGotovine = TO_NUMBER(:isplataGotovine),
                   JMBG = :JMBG, mbPoslodavca = :mbPoslodavca
                   {optional_updates}
             WHERE idPodatkaOPrimanju = :key_idPodatkaOPrimanju
        """,
    "optional_updates": {
        "prosecnaBrutoZarada": "prosecnaBrutoZarada = TO_NUMBER(:prosecnaBrutoZarada)",
        "prosecnaNetoZarada": "prosecnaNetoZarada = TO_NUMBER(:prosecnaNetoZarada)",
        "poslednjiNetoIznos": "poslednjiNetoIznos = TO_NUMBER(:poslednjiNetoIznos)",
    },
    "delete": """
            DELETE FROM PodatakOPrimanju
             WHERE idPodatkaOPrimanju = :key_idPodatkaOPrimanju
        """,
}
