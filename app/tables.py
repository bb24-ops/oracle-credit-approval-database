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
    "ZahtevZaKredit": {
        "title": "Zahtevi za kredit",
        "key_fields": ("brojZahteva",),
        "date_fields": (),
        "columns": (
            ("brojZahteva", "Broj zahteva", 140),
            ("idVrsteKredita", "ID vrste kredita", 140),
            ("trazeniIznos", "Traženi iznos", 160),
            ("idValute", "ID valute", 100),
            ("rokMeseci", "Rok otplate (meseci)", 170),
            ("grejsMeseci", "Grejs period (meseci)", 170),
            ("depozitProcenat", "Depozit (%)", 130),
            ("ucesceProcenat", "Učešće (%)", 130),
            ("brojRacuna", "Broj tekućeg računa", 270),
            ("idPodatkaOPrimanju", "ID podatka o primanju", 180),
            ("JMBG", "JMBG vlasnika računa", 170),
            ("idInformacija", "ID opštih informacija", 180),
        ),
        "select": """
            SELECT brojZahteva, idVrsteKredita, trazeniIznos, idValute, rokMeseci,
                   grejsMeseci, depozitProcenat, ucesceProcenat, brojRacuna,
                   idPodatkaOPrimanju, JMBG, idInformacija
              FROM ZahtevZaKredit
             ORDER BY brojZahteva
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM ZahtevZaKredit",
        "insert": """
            INSERT INTO ZahtevZaKredit
                (brojZahteva, idVrsteKredita, trazeniIznos, idValute, rokMeseci,
                 grejsMeseci, depozitProcenat, ucesceProcenat, brojRacuna,
                 idPodatkaOPrimanju, JMBG, idInformacija)
            VALUES
                (TO_NUMBER(:brojZahteva), TO_NUMBER(:idVrsteKredita),
                 TO_NUMBER(:trazeniIznos), TO_NUMBER(:idValute), TO_NUMBER(:rokMeseci),
                 TO_NUMBER(:grejsMeseci), TO_NUMBER(:depozitProcenat),
                 TO_NUMBER(:ucesceProcenat), :brojRacuna,
                 TO_NUMBER(:idPodatkaOPrimanju), :JMBG, TO_NUMBER(:idInformacija))
        """,
        "update": """
            UPDATE ZahtevZaKredit
               SET brojZahteva = TO_NUMBER(:brojZahteva),
                   idVrsteKredita = TO_NUMBER(:idVrsteKredita),
                   trazeniIznos = TO_NUMBER(:trazeniIznos), idValute = TO_NUMBER(:idValute),
                   rokMeseci = TO_NUMBER(:rokMeseci), grejsMeseci = TO_NUMBER(:grejsMeseci),
                   depozitProcenat = TO_NUMBER(:depozitProcenat),
                   ucesceProcenat = TO_NUMBER(:ucesceProcenat),
                   idPodatkaOPrimanju = TO_NUMBER(:idPodatkaOPrimanju),
                   idInformacija = TO_NUMBER(:idInformacija)
                   {optional_updates}
             WHERE brojZahteva = :key_brojZahteva
        """,
        "optional_updates": {
            "brojRacuna": "brojRacuna = :brojRacuna",
            "JMBG": "JMBG = :JMBG",
        },
        "delete": "DELETE FROM ZahtevZaKredit WHERE brojZahteva = :key_brojZahteva",
    },
    "Odluka": {
        "title": "Odluke o kreditu",
        "key_fields": ("brojOdluke",),
        "date_fields": ("datumOdluke",),
        "columns": (
            ("brojOdluke", "Broj odluke", 140),
            ("datumOdluke", "Datum odluke", 150),
            ("odobreniIznos", "Odobreni iznos", 160),
            ("rokMeseci", "Rok otplate (meseci)", 170),
            ("NKS", "NKS (%)", 100),
            ("EKS", "EKS (%)", 100),
            ("mesecnaRata", "Mesečna rata", 150),
            ("idNacinaOtplate", "ID načina otplate", 150),
            ("brojZahteva", "Broj zahteva", 140),
            ("idAnaliticara", "ID kreditnog analitičara", 185),
            ("idPredsednika", "ID predsednika odbora", 180),
            ("idStatusa", "ID konačnog statusa", 165),
            ("idMesta", "ID mesta", 100),
            ("nazivStatusa", "Naziv konačnog statusa", 310),
        ),
        "select": """
            SELECT brojOdluke, TO_CHAR(datumOdluke, 'DD.MM.YYYY') AS datumOdluke,
                   odobreniIznos, rokMeseci, NKS, EKS, mesecnaRata, idNacinaOtplate,
                   brojZahteva, idAnaliticara, idPredsednika, idStatusa, idMesta, nazivStatusa
              FROM Odluka
             ORDER BY brojOdluke
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Odluka",
        "insert": """
            INSERT INTO Odluka
                (brojOdluke, datumOdluke, odobreniIznos, rokMeseci, NKS, EKS,
                 mesecnaRata, idNacinaOtplate, brojZahteva, idAnaliticara,
                 idPredsednika, idStatusa, idMesta, nazivStatusa)
            VALUES
                (TO_NUMBER(:brojOdluke), TO_DATE(:datumOdluke, 'FXDD.MM.YYYY'),
                 TO_NUMBER(:odobreniIznos), TO_NUMBER(:rokMeseci), TO_NUMBER(:NKS),
                 TO_NUMBER(:EKS), TO_NUMBER(:mesecnaRata), TO_NUMBER(:idNacinaOtplate),
                 TO_NUMBER(:brojZahteva), TO_NUMBER(:idAnaliticara),
                 TO_NUMBER(:idPredsednika), TO_NUMBER(:idStatusa), TO_NUMBER(:idMesta),
                 :nazivStatusa)
        """,
        "update": """
            UPDATE Odluka
               SET brojOdluke = TO_NUMBER(:brojOdluke),
                   datumOdluke = TO_DATE(:datumOdluke, 'FXDD.MM.YYYY'),
                   odobreniIznos = TO_NUMBER(:odobreniIznos), rokMeseci = TO_NUMBER(:rokMeseci),
                   NKS = TO_NUMBER(:NKS), EKS = TO_NUMBER(:EKS),
                   mesecnaRata = TO_NUMBER(:mesecnaRata), idNacinaOtplate = TO_NUMBER(:idNacinaOtplate),
                   brojZahteva = TO_NUMBER(:brojZahteva), idAnaliticara = TO_NUMBER(:idAnaliticara),
                   idPredsednika = TO_NUMBER(:idPredsednika), idMesta = TO_NUMBER(:idMesta)
                   {optional_updates}
             WHERE brojOdluke = :key_brojOdluke
        """,
        "optional_updates": {
            "idStatusa": "idStatusa = TO_NUMBER(:idStatusa)",
            "nazivStatusa": "nazivStatusa = :nazivStatusa",
        },
        "delete": "DELETE FROM Odluka WHERE brojOdluke = :key_brojOdluke",
    },
    "UgovorOKreditu": {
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
    },
    "PlanOtplate": {
        "title": "Planovi otplate",
        "key_fields": ("idPlana",),
        "date_fields": ("datumIzradePlana",),
        "columns": (
            ("idPlana", "ID plana", 130),
            ("datumIzradePlana", "Datum izrade plana", 170),
            ("iznosKreditaUPlanu", "Iznos kredita u planu", 175),
            ("brojRataCelogKredita", "Broj rata celog kredita", 180),
            ("anuitet", "Anuitet", 150),
            ("NKS", "NKS (%)", 100),
            ("EKS", "EKS (%)", 100),
            ("trajanjeVazenjaMeseci", "Trajanje važenja (meseci)", 195),
            ("brojUgovora", "Broj ugovora", 145),
            ("idPotpisnika", "ID potpisnika", 130),
            ("idValute", "ID valute", 100),
        ),
        "select": """
            SELECT idPlana, TO_CHAR(datumIzradePlana, 'DD.MM.YYYY') AS datumIzradePlana,
                   iznosKreditaUPlanu, brojRataCelogKredita, anuitet, NKS, EKS,
                   trajanjeVazenjaMeseci, brojUgovora, idPotpisnika, idValute
              FROM PlanOtplate
             ORDER BY idPlana
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM PlanOtplate",
        "insert": """
            INSERT INTO PlanOtplate
                (idPlana, datumIzradePlana, iznosKreditaUPlanu, brojRataCelogKredita,
                 anuitet, NKS, EKS, trajanjeVazenjaMeseci, brojUgovora, idPotpisnika, idValute)
            VALUES
                (TO_NUMBER(:idPlana), TO_DATE(:datumIzradePlana, 'FXDD.MM.YYYY'),
                 TO_NUMBER(:iznosKreditaUPlanu), TO_NUMBER(:brojRataCelogKredita),
                 TO_NUMBER(:anuitet), TO_NUMBER(:NKS), TO_NUMBER(:EKS),
                 TO_NUMBER(:trajanjeVazenjaMeseci), TO_NUMBER(:brojUgovora),
                 TO_NUMBER(:idPotpisnika), TO_NUMBER(:idValute))
        """,
        "update": """
            UPDATE PlanOtplate
               SET idPlana = TO_NUMBER(:idPlana),
                   datumIzradePlana = TO_DATE(:datumIzradePlana, 'FXDD.MM.YYYY'),
                   iznosKreditaUPlanu = TO_NUMBER(:iznosKreditaUPlanu),
                   brojRataCelogKredita = TO_NUMBER(:brojRataCelogKredita),
                   anuitet = TO_NUMBER(:anuitet), NKS = TO_NUMBER(:NKS), EKS = TO_NUMBER(:EKS),
                   trajanjeVazenjaMeseci = TO_NUMBER(:trajanjeVazenjaMeseci),
                   brojUgovora = TO_NUMBER(:brojUgovora), idPotpisnika = TO_NUMBER(:idPotpisnika),
                   idValute = TO_NUMBER(:idValute)
             WHERE idPlana = :key_idPlana
        """,
        "delete": "DELETE FROM PlanOtplate WHERE idPlana = :key_idPlana",
    },
    "StavkaPlana": {
        "title": "Stavke plana otplate",
        "key_fields": ("idPlana", "period"),
        "date_fields": ("datumDospeca",),
        "sql_calculated_fields": ("deoKamate",),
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
              FROM StavkaPlana
             ORDER BY idPlana, period
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM StavkaPlana",
        "insert": """
            INSERT INTO StavkaPlana
                (idPlana, period, datumDospeca, planiranaIsplataKredita, drugeIsplate,
                 anuitet, deoGlavnice, deoKamate, drugeUplate, stanjeKredita, tokDepozita,
                 opis, netoNovcaniTok, diskontovaniNetoTok)
            VALUES
                (TO_NUMBER(:idPlana), TO_NUMBER(:period), TO_DATE(:datumDospeca, 'FXDD.MM.YYYY'),
                 TO_NUMBER(:planiranaIsplataKredita), TO_NUMBER(:drugeIsplate), TO_NUMBER(:anuitet),
                 TO_NUMBER(:deoGlavnice),
                 ROUND(TO_NUMBER(:anuitet), 2) - ROUND(TO_NUMBER(:deoGlavnice), 2),
                 TO_NUMBER(:drugeUplate),
                 TO_NUMBER(:stanjeKredita), TO_NUMBER(:tokDepozita), :opis,
                 TO_NUMBER(:netoNovcaniTok), TO_NUMBER(:diskontovaniNetoTok))
        """,
        "update": """
            UPDATE StavkaPlana
               SET idPlana = TO_NUMBER(:idPlana), period = TO_NUMBER(:period),
                   datumDospeca = TO_DATE(:datumDospeca, 'FXDD.MM.YYYY'),
                   planiranaIsplataKredita = TO_NUMBER(:planiranaIsplataKredita),
                   drugeIsplate = TO_NUMBER(:drugeIsplate), anuitet = TO_NUMBER(:anuitet),
                   deoGlavnice = TO_NUMBER(:deoGlavnice),
                   deoKamate = ROUND(TO_NUMBER(:anuitet), 2) - ROUND(TO_NUMBER(:deoGlavnice), 2),
                   drugeUplate = TO_NUMBER(:drugeUplate), stanjeKredita = TO_NUMBER(:stanjeKredita),
                   tokDepozita = TO_NUMBER(:tokDepozita), opis = :opis,
                   netoNovcaniTok = TO_NUMBER(:netoNovcaniTok),
                   diskontovaniNetoTok = TO_NUMBER(:diskontovaniNetoTok)
             WHERE idPlana = :key_idPlana AND period = :key_period
        """,
        "delete": "DELETE FROM StavkaPlana WHERE idPlana = :key_idPlana AND period = :key_period",
    },
    "StavkaStanjaDuga": {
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
    },
    "VrstaDuga": {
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
    },
    "OvlasceniPotpisnik": {
        "title": "Ovlašćeni potpisnici",
        "key_fields": ("idPotpisnika",),
        "date_fields": (),
        "columns": (
            ("idPotpisnika", "ID potpisnika", 150),
            ("ime", "Ime", 220),
            ("prezime", "Prezime", 260),
        ),
        "select": """
            SELECT idPotpisnika, ime, prezime
              FROM OvlasceniPotpisnik
             ORDER BY idPotpisnika
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM OvlasceniPotpisnik",
        "insert": """
            INSERT INTO OvlasceniPotpisnik (idPotpisnika, ime, prezime)
            VALUES (TO_NUMBER(:idPotpisnika), :ime, :prezime)
        """,
        "update": """
            UPDATE OvlasceniPotpisnik
               SET idPotpisnika = TO_NUMBER(:idPotpisnika), ime = :ime, prezime = :prezime
             WHERE idPotpisnika = :key_idPotpisnika
        """,
        "delete": "DELETE FROM OvlasceniPotpisnik WHERE idPotpisnika = :key_idPotpisnika",
    },
    "KonacniStatus": {
        "title": "Konačni statusi",
        "key_fields": ("idStatusa",),
        "date_fields": (),
        "columns": (
            ("idStatusa", "ID statusa", 150),
            ("nazivStatusa", "Naziv statusa", 430),
        ),
        "select": """
            SELECT idStatusa, nazivStatusa
              FROM KonacniStatus
             ORDER BY idStatusa
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM KonacniStatus",
        "insert": """
            INSERT INTO KonacniStatus (idStatusa, nazivStatusa)
            VALUES (TO_NUMBER(:idStatusa), :nazivStatusa)
        """,
        "update": """
            UPDATE KonacniStatus
               SET idStatusa = TO_NUMBER(:idStatusa), nazivStatusa = :nazivStatusa
             WHERE idStatusa = :key_idStatusa
        """,
        "delete": "DELETE FROM KonacniStatus WHERE idStatusa = :key_idStatusa",
    },
    "NacinOtplate": {
        "title": "Načini otplate",
        "key_fields": ("idNacinaOtplate",),
        "date_fields": (),
        "columns": (
            ("idNacinaOtplate", "ID načina otplate", 170),
            ("nazivNacinaOtplate", "Naziv načina otplate", 430),
        ),
        "select": """
            SELECT idNacinaOtplate, nazivNacinaOtplate
              FROM NacinOtplate
             ORDER BY idNacinaOtplate
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM NacinOtplate",
        "insert": """
            INSERT INTO NacinOtplate (idNacinaOtplate, nazivNacinaOtplate)
            VALUES (TO_NUMBER(:idNacinaOtplate), :nazivNacinaOtplate)
        """,
        "update": """
            UPDATE NacinOtplate
               SET idNacinaOtplate = TO_NUMBER(:idNacinaOtplate), nazivNacinaOtplate = :nazivNacinaOtplate
             WHERE idNacinaOtplate = :key_idNacinaOtplate
        """,
        "delete": "DELETE FROM NacinOtplate WHERE idNacinaOtplate = :key_idNacinaOtplate",
    },
    "KreditniAnaliticar": {
        "title": "Kreditni analitičari",
        "key_fields": ("idAnaliticara",),
        "date_fields": (),
        "columns": (
            ("idAnaliticara", "ID analitičara", 150),
            ("ime", "Ime", 220),
            ("prezime", "Prezime", 260),
        ),
        "select": """
            SELECT idAnaliticara, ime, prezime
              FROM KreditniAnaliticar
             ORDER BY idAnaliticara
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM KreditniAnaliticar",
        "insert": """
            INSERT INTO KreditniAnaliticar (idAnaliticara, ime, prezime)
            VALUES (TO_NUMBER(:idAnaliticara), :ime, :prezime)
        """,
        "update": """
            UPDATE KreditniAnaliticar
               SET idAnaliticara = TO_NUMBER(:idAnaliticara), ime = :ime, prezime = :prezime
             WHERE idAnaliticara = :key_idAnaliticara
        """,
        "delete": "DELETE FROM KreditniAnaliticar WHERE idAnaliticara = :key_idAnaliticara",
    },
    "PredsednikKreditnogOdbora": {
        "title": "Predsednici kreditnog odbora",
        "key_fields": ("idPredsednika",),
        "date_fields": (),
        "columns": (
            ("idPredsednika", "ID predsednika", 160),
            ("ime", "Ime", 220),
            ("prezime", "Prezime", 260),
        ),
        "select": """
            SELECT idPredsednika, ime, prezime
              FROM PredsednikKreditnogOdbora
             ORDER BY idPredsednika
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM PredsednikKreditnogOdbora",
        "insert": """
            INSERT INTO PredsednikKreditnogOdbora (idPredsednika, ime, prezime)
            VALUES (TO_NUMBER(:idPredsednika), :ime, :prezime)
        """,
        "update": """
            UPDATE PredsednikKreditnogOdbora
               SET idPredsednika = TO_NUMBER(:idPredsednika), ime = :ime, prezime = :prezime
             WHERE idPredsednika = :key_idPredsednika
        """,
        "delete": "DELETE FROM PredsednikKreditnogOdbora WHERE idPredsednika = :key_idPredsednika",
    },
    "VrstaKredita": {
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
    },
    "Valuta": {
        "title": "Valute",
        "key_fields": ("idValute",),
        "date_fields": (),
        "columns": (
            ("idValute", "ID valute", 140),
            ("oznakaValute", "Oznaka valute", 160),
            ("nazivValute", "Naziv valute", 340),
        ),
        "select": """
            SELECT idValute, oznakaValute, nazivValute
              FROM Valuta
             ORDER BY idValute
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Valuta",
        "insert": """
            INSERT INTO Valuta (idValute, oznakaValute, nazivValute)
            VALUES (TO_NUMBER(:idValute), :oznakaValute, :nazivValute)
        """,
        "update": """
            UPDATE Valuta
               SET idValute = TO_NUMBER(:idValute), oznakaValute = :oznakaValute, nazivValute = :nazivValute
             WHERE idValute = :key_idValute
        """,
        "delete": "DELETE FROM Valuta WHERE idValute = :key_idValute",
    },
    "Banka": {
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
    },
    "Mesto": {
        "title": "Mesta",
        "key_fields": ("idMesta",),
        "date_fields": (),
        "columns": (
            ("idMesta", "ID mesta", 140),
            ("nazivMesta", "Naziv mesta", 340),
            ("idOpstine", "ID opštine", 150),
        ),
        "select": """
            SELECT idMesta, nazivMesta, idOpstine
              FROM Mesto
             ORDER BY idMesta
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Mesto",
        "insert": """
            INSERT INTO Mesto (idMesta, nazivMesta, idOpstine)
            VALUES (TO_NUMBER(:idMesta), :nazivMesta, TO_NUMBER(:idOpstine))
        """,
        "update": """
            UPDATE Mesto
               SET idMesta = TO_NUMBER(:idMesta), nazivMesta = :nazivMesta, idOpstine = TO_NUMBER(:idOpstine)
             WHERE idMesta = :key_idMesta
        """,
        "delete": "DELETE FROM Mesto WHERE idMesta = :key_idMesta",
    },
    "Opstina": {
        "title": "Opštine",
        "key_fields": ("idOpstine",),
        "date_fields": (),
        "columns": (
            ("idOpstine", "ID opštine", 150),
            ("nazivOpstine", "Naziv opštine", 430),
        ),
        "select": """
            SELECT idOpstine, nazivOpstine
              FROM Opstina
             ORDER BY idOpstine
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Opstina",
        "insert": """
            INSERT INTO Opstina (idOpstine, nazivOpstine)
            VALUES (TO_NUMBER(:idOpstine), :nazivOpstine)
        """,
        "update": """
            UPDATE Opstina
               SET idOpstine = TO_NUMBER(:idOpstine), nazivOpstine = :nazivOpstine
             WHERE idOpstine = :key_idOpstine
        """,
        "delete": "DELETE FROM Opstina WHERE idOpstine = :key_idOpstine",
    },
    "RokOtplate": {
        "title": "Rokovi otplate",
        "key_fields": ("idRoka",),
        "date_fields": (),
        "columns": (
            ("idRoka", "ID roka", 140),
            ("minRokMeseci", "Minimalni rok (meseci)", 210),
            ("maxRokMeseci", "Maksimalni rok (meseci)", 210),
        ),
        "select": """
            SELECT idRoka, minRokMeseci, maxRokMeseci
              FROM RokOtplate
             ORDER BY idRoka
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM RokOtplate",
        "insert": """
            INSERT INTO RokOtplate (idRoka, minRokMeseci, maxRokMeseci)
            VALUES (TO_NUMBER(:idRoka), TO_NUMBER(:minRokMeseci), TO_NUMBER(:maxRokMeseci))
        """,
        "update": """
            UPDATE RokOtplate
               SET idRoka = TO_NUMBER(:idRoka), minRokMeseci = TO_NUMBER(:minRokMeseci),
                   maxRokMeseci = TO_NUMBER(:maxRokMeseci)
             WHERE idRoka = :key_idRoka
        """,
        "delete": "DELETE FROM RokOtplate WHERE idRoka = :key_idRoka",
    },
    "IznosKredita": {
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
    },
    "OpsteInformacije": {
        "title": "Opšte informacije o kreditu",
        "key_fields": ("idInformacija",),
        "date_fields": (),
        "columns": (
            ("idInformacija", "ID informacija", 140),
            ("kategorijaKorisnika", "Kategorija korisnika", 290),
            ("NKS", "NKS (%)", 100),
            ("interkalarnaStopa", "Interkalarna stopa (%)", 180),
            ("idVrsteKredita", "ID vrste kredita", 150),
            ("idValute", "ID valute", 110),
            ("idRoka", "ID roka otplate", 150),
            ("idIznosa", "ID raspona iznosa", 170),
            ("minRokMeseci", "Minimalni rok (kopija)", 190),
            ("maxRokMeseci", "Maksimalni rok (kopija)", 190),
        ),
        "select": """
            SELECT idInformacija, kategorijaKorisnika, NKS, interkalarnaStopa,
                   idVrsteKredita, idValute, idRoka, idIznosa, minRokMeseci, maxRokMeseci
              FROM OpsteInformacije
             ORDER BY idInformacija
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM OpsteInformacije",
        "insert": """
            INSERT INTO OpsteInformacije
                (idInformacija, kategorijaKorisnika, NKS, interkalarnaStopa,
                 idVrsteKredita, idValute, idRoka, idIznosa, minRokMeseci, maxRokMeseci)
            VALUES
                (TO_NUMBER(:idInformacija), :kategorijaKorisnika, TO_NUMBER(:NKS),
                 TO_NUMBER(:interkalarnaStopa), TO_NUMBER(:idVrsteKredita), TO_NUMBER(:idValute),
                 TO_NUMBER(:idRoka), TO_NUMBER(:idIznosa), TO_NUMBER(:minRokMeseci),
                 TO_NUMBER(:maxRokMeseci))
        """,
        "update": """
            UPDATE OpsteInformacije
               SET idInformacija = TO_NUMBER(:idInformacija), kategorijaKorisnika = :kategorijaKorisnika,
                   NKS = TO_NUMBER(:NKS), interkalarnaStopa = TO_NUMBER(:interkalarnaStopa),
                   idVrsteKredita = TO_NUMBER(:idVrsteKredita), idValute = TO_NUMBER(:idValute),
                   idIznosa = TO_NUMBER(:idIznosa)
                   {optional_updates}
             WHERE idInformacija = :key_idInformacija
        """,
        "optional_updates": {
            "idRoka": "idRoka = TO_NUMBER(:idRoka)",
            "minRokMeseci": "minRokMeseci = TO_NUMBER(:minRokMeseci)",
            "maxRokMeseci": "maxRokMeseci = TO_NUMBER(:maxRokMeseci)",
        },
        "delete": "DELETE FROM OpsteInformacije WHERE idInformacija = :key_idInformacija",
    },
    "StavkaPlana_H_Pre": {
        "title": "Stavke plana pre particionisanja",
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
              FROM StavkaPlana_H_Pre
             ORDER BY idPlana, period
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM StavkaPlana_H_Pre",
        "insert": """
            INSERT INTO StavkaPlana_H_Pre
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
            UPDATE StavkaPlana_H_Pre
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
        "delete": "DELETE FROM StavkaPlana_H_Pre WHERE idPlana = :key_idPlana AND period = :key_period",
    },
    "StavkaPlana_H_Part": {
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
              FROM StavkaPlana_H_Part
             ORDER BY idPlana, period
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
    },
    "Klijent_V_Pre": {
        "title": "Klijenti pre vertikalnog particionisanja",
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
              FROM Klijent_V_Pre
             ORDER BY JMBG
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Klijent_V_Pre",
        "insert": """
            INSERT INTO Klijent_V_Pre
                (JMBG, ime, imeRoditelja, prezime, datumRodjenja,
                 pol, ulica, broj, idMesta)
            VALUES
                (:JMBG, :ime, :imeRoditelja, :prezime,
                 TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                 :pol, :ulica, :broj, TO_NUMBER(:idMesta))
        """,
        "update": """
            UPDATE Klijent_V_Pre
               SET JMBG = :JMBG, ime = :ime, imeRoditelja = :imeRoditelja,
                   prezime = :prezime,
                   datumRodjenja = TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                   pol = :pol, ulica = :ulica, broj = :broj,
                   idMesta = TO_NUMBER(:idMesta)
             WHERE JMBG = :key_JMBG
        """,
        "delete": "DELETE FROM Klijent_V_Pre WHERE JMBG = :key_JMBG",
    },
    "Klijent_V_Osnovni": {
        "title": "Klijenti - osnovni podaci",
        "key_fields": ("JMBG",),
        "date_fields": (),
        "columns": (
            ("JMBG", "JMBG", 150),
            ("ime", "Ime", 220),
            ("prezime", "Prezime", 260),
        ),
        "select": """
            SELECT JMBG, ime, prezime
              FROM Klijent_V_Osnovni
             ORDER BY JMBG
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Klijent_V_Osnovni",
        "insert": """
            INSERT INTO Klijent_V_Osnovni (JMBG, ime, prezime)
            VALUES (:JMBG, :ime, :prezime)
        """,
        "update": """
            UPDATE Klijent_V_Osnovni
               SET JMBG = :JMBG, ime = :ime, prezime = :prezime
             WHERE JMBG = :key_JMBG
        """,
        "delete": "DELETE FROM Klijent_V_Osnovni WHERE JMBG = :key_JMBG",
    },
    "Klijent_V_Detalji": {
        "title": "Klijenti - detaljni podaci",
        "key_fields": ("JMBG",),
        "date_fields": ("datumRodjenja",),
        "columns": (
            ("JMBG", "JMBG", 150),
            ("imeRoditelja", "Ime roditelja", 160),
            ("datumRodjenja", "Datum rođenja", 150),
            ("pol", "Pol", 65),
            ("ulica", "Ulica", 220),
            ("broj", "Broj", 75),
            ("idMesta", "ID mesta", 100),
        ),
        "select": """
            SELECT JMBG, imeRoditelja, TO_CHAR(datumRodjenja, 'DD.MM.YYYY') AS datumRodjenja,
                   pol, ulica, broj, idMesta
              FROM Klijent_V_Detalji
             ORDER BY JMBG
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Klijent_V_Detalji",
        "insert": """
            INSERT INTO Klijent_V_Detalji
                (JMBG, imeRoditelja, datumRodjenja, pol, ulica, broj, idMesta)
            VALUES
                (:JMBG, :imeRoditelja, TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                 :pol, :ulica, :broj, TO_NUMBER(:idMesta))
        """,
        "update": """
            UPDATE Klijent_V_Detalji
               SET JMBG = :JMBG, imeRoditelja = :imeRoditelja,
                   datumRodjenja = TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                   pol = :pol, ulica = :ulica, broj = :broj, idMesta = TO_NUMBER(:idMesta)
             WHERE JMBG = :key_JMBG
        """,
        "delete": "DELETE FROM Klijent_V_Detalji WHERE JMBG = :key_JMBG",
    },
    "Klijent_V_Pun": {
        "title": "Klijenti - pun pogled",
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
              FROM Klijent_V_Pun
             ORDER BY JMBG
             OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
        """,
        "count": "SELECT COUNT(*) FROM Klijent_V_Pun",
        "insert": """
            INSERT INTO Klijent_V_Pun
                (JMBG, ime, imeRoditelja, prezime, datumRodjenja,
                 pol, ulica, broj, idMesta)
            VALUES
                (:JMBG, :ime, :imeRoditelja, :prezime,
                 TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                 :pol, :ulica, :broj, TO_NUMBER(:idMesta))
        """,
        "update": """
            UPDATE Klijent_V_Pun
               SET JMBG = :JMBG, ime = :ime, imeRoditelja = :imeRoditelja,
                   prezime = :prezime,
                   datumRodjenja = TO_DATE(:datumRodjenja, 'FXDD.MM.YYYY'),
                   pol = :pol, ulica = :ulica, broj = :broj,
                   idMesta = TO_NUMBER(:idMesta)
             WHERE JMBG = :key_JMBG
        """,
        "delete": "DELETE FROM Klijent_V_Pun WHERE JMBG = :key_JMBG",
    },
}
