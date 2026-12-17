TABLES = {
    "Poslodavac": {
        "title": "Poslodavci",
        "key_fields": ("mbPoslodavca",),
        "date_fields": ("datumOsnivanja",),
        "columns": (
            ("mbPoslodavca", "MB poslodavca", 125),
            ("PIB", "PIB", 110),
            ("naziv", "Naziv", 280),
            ("datumOsnivanja", "Datum osnivanja", 140),
            ("ulica", "Ulica", 220),
            ("broj", "Broj", 75),
            ("idMesta", "ID mesta", 90),
        ),
        "select": """
            SELECT mbPoslodavca, PIB, naziv,
                   TO_CHAR(datumOsnivanja, 'DD.MM.YYYY') AS datumOsnivanja,
                   ulica, broj, idMesta
              FROM Poslodavac
             ORDER BY mbPoslodavca
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Poslodavac",
        "insert": """
            INSERT INTO Poslodavac
                (mbPoslodavca, PIB, naziv, datumOsnivanja, ulica, broj, idMesta)
            VALUES
                (:mbPoslodavca, :PIB, :naziv,
                 TO_DATE(:datumOsnivanja, 'FXDD.MM.YYYY'), :ulica, :broj,
                 TO_NUMBER(:idMesta))
        """,
        "update": """
            UPDATE Poslodavac
               SET mbPoslodavca = :mbPoslodavca, PIB = :PIB, naziv = :naziv,
                   datumOsnivanja = TO_DATE(:datumOsnivanja, 'FXDD.MM.YYYY'),
                   ulica = :ulica, broj = :broj, idMesta = TO_NUMBER(:idMesta)
             WHERE mbPoslodavca = :key_mbPoslodavca
        """,
        "delete": "DELETE FROM Poslodavac WHERE mbPoslodavca = :key_mbPoslodavca",
    },
    "Klijent": {
        "title": "Klijenti",
        "key_fields": ("JMBG",),
        "date_fields": ("datumRodjenja",),
        "columns": (
            ("JMBG", "JMBG", 150),
            ("ime", "Ime", 140),
            ("imeRoditelja", "Ime roditelja", 140),
            ("prezime", "Prezime", 160),
            ("datumRodjenja", "Datum rođenja", 140),
            ("pol", "Pol", 65),
            ("ulica", "Ulica", 200),
            ("broj", "Broj", 75),
            ("idMesta", "ID mesta", 90),
        ),
        "select": """
            SELECT JMBG, ime, imeRoditelja, prezime,
                   TO_CHAR(datumRodjenja, 'DD.MM.YYYY') AS datumRodjenja,
                   pol, ulica, broj, idMesta
              FROM Klijent
             ORDER BY JMBG
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Klijent",
        "insert": """
            INSERT INTO Klijent
                (JMBG, ime, imeRoditelja, prezime, datumRodjenja,
                 pol, ulica, broj, idMesta)
            VALUES
                (:JMBG, :ime, :imeRoditelja, :prezime,
                 TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                 :pol, :ulica, :broj, TO_NUMBER(:idMesta))
        """,
        "update": """
            UPDATE Klijent
               SET JMBG = :JMBG, ime = :ime, imeRoditelja = :imeRoditelja,
                   prezime = :prezime,
                   datumRodjenja = TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                   pol = :pol, ulica = :ulica, broj = :broj,
                   idMesta = TO_NUMBER(:idMesta)
             WHERE JMBG = :key_JMBG
        """,
        "delete": "DELETE FROM Klijent WHERE JMBG = :key_JMBG",
    },
    "TekuciRacun": {
        "title": "Tekući računi",
        "key_fields": ("brojRacuna",),
        "date_fields": ("datumOtvaranja", "datumZatvaranja"),
        "columns": (
            ("brojRacuna", "Broj računa", 270),
            ("datumOtvaranja", "Datum otvaranja", 150),
            ("datumZatvaranja", "Datum zatvaranja", 150),
            ("statusRacuna", "Status računa", 150),
            ("JMBG", "JMBG vlasnika", 160),
        ),
        "select": """
            SELECT brojRacuna,
                   TO_CHAR(datumOtvaranja, 'DD.MM.YYYY') AS datumOtvaranja,
                   TO_CHAR(datumZatvaranja, 'DD.MM.YYYY') AS datumZatvaranja,
                   statusRacuna, JMBG
              FROM TekuciRacun
             ORDER BY brojRacuna
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM TekuciRacun",
        "insert": """
            INSERT INTO TekuciRacun
                (brojRacuna, datumOtvaranja, datumZatvaranja, statusRacuna, JMBG)
            VALUES
                (:brojRacuna,
                 TO_DATE(:datumOtvaranja, 'FXDD.MM.YYYY'),
                 TO_DATE(:datumZatvaranja, 'FXDD.MM.YYYY'),
                 :statusRacuna, :JMBG)
        """,
        "update": """
            UPDATE TekuciRacun
               SET brojRacuna = :brojRacuna,
                   datumOtvaranja = TO_DATE(:datumOtvaranja, 'FXDD.MM.YYYY'),
                   datumZatvaranja = TO_DATE(:datumZatvaranja, 'FXDD.MM.YYYY'),
                   statusRacuna = :statusRacuna,
                   JMBG = :JMBG
             WHERE brojRacuna = :key_brojRacuna
        """,
        "delete": "DELETE FROM TekuciRacun WHERE brojRacuna = :key_brojRacuna",
    },
    "Zaposlenje": {
        "title": "Zaposlenja",
        "key_fields": ("JMBG", "mbPoslodavca"),
        "readonly_on_edit": ("JMBG", "mbPoslodavca"),
        "date_fields": ("pocetakRadnogOdnosa", "istekRadnogOdnosa"),
        "columns": (
            ("JMBG", "JMBG klijenta", 160),
            ("mbPoslodavca", "MB poslodavca", 130),
            ("vrstaRadnogOdnosa", "Vrsta radnog odnosa", 180),
            ("pocetakRadnogOdnosa", "Početak radnog odnosa", 170),
            ("istekRadnogOdnosa", "Istek radnog odnosa", 170),
            ("zanimanje", "Zanimanje", 180),
            ("pozicija", "Pozicija", 180),
            ("nazivPoslodavca", "Naziv poslodavca", 270),
        ),
        "select": """
            SELECT JMBG, mbPoslodavca, vrstaRadnogOdnosa,
                   TO_CHAR(pocetakRadnogOdnosa, 'DD.MM.YYYY') AS pocetakRadnogOdnosa,
                   TO_CHAR(istekRadnogOdnosa, 'DD.MM.YYYY') AS istekRadnogOdnosa,
                   zanimanje, pozicija, nazivPoslodavca
              FROM Zaposlenje
             ORDER BY JMBG, mbPoslodavca
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Zaposlenje",
        "insert": """
            INSERT INTO Zaposlenje
                (JMBG, mbPoslodavca, vrstaRadnogOdnosa, pocetakRadnogOdnosa,
                 istekRadnogOdnosa, zanimanje, pozicija, nazivPoslodavca)
            VALUES
                (:JMBG, :mbPoslodavca, :vrstaRadnogOdnosa,
                 TO_DATE(:pocetakRadnogOdnosa, 'FXDD.MM.YYYY'),
                 TO_DATE(:istekRadnogOdnosa, 'FXDD.MM.YYYY'),
                 :zanimanje, :pozicija, :nazivPoslodavca)
        """,
        "update": """
            UPDATE Zaposlenje
               SET JMBG = :JMBG, mbPoslodavca = :mbPoslodavca,
                   vrstaRadnogOdnosa = :vrstaRadnogOdnosa,
                   pocetakRadnogOdnosa = TO_DATE(:pocetakRadnogOdnosa, 'FXDD.MM.YYYY'),
                   istekRadnogOdnosa = TO_DATE(:istekRadnogOdnosa, 'FXDD.MM.YYYY'),
                   zanimanje = :zanimanje, pozicija = :pozicija,
                   nazivPoslodavca = :nazivPoslodavca
             WHERE JMBG = :key_JMBG AND mbPoslodavca = :key_mbPoslodavca
        """,
        "delete": """
            DELETE FROM Zaposlenje
             WHERE JMBG = :key_JMBG AND mbPoslodavca = :key_mbPoslodavca
        """,
    },
    "PodatakOPrimanju": {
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
    },
    "MesecnoPrimanje": {
        "title": "Mesečna primanja",
        "key_fields": ("idPodatkaOPrimanju", "godina", "mesec"),
        "readonly_on_edit": ("idPodatkaOPrimanju", "godina", "mesec"),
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
    },
}
