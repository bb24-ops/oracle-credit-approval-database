from uuid import uuid4

import oracledb

from tables import TABLES


Error = oracledb.Error


COMMON_EMPLOYERS_SQL = """
    SELECT g.pocetni_klijent, g.poslodavac, g.mb_poslodavca,
           g.povezani_klijent, g.povezani_jmbg
      FROM GRAPH_TABLE (
          graf_klijenata
          MATCH (k0 IS Klijent)-[z1 IS ZAPOSLEN_KOD]->(p IS Poslodavac)
                <-[z2 IS ZAPOSLEN_KOD]-(k1 IS Klijent)
          WHERE k0.JMBG = :jmbg AND k1.JMBG <> k0.JMBG
          COLUMNS (
              k0.ime || ' ' || k0.prezime AS pocetni_klijent,
              p.naziv AS poslodavac,
              p.mbPoslodavca AS mb_poslodavca,
              k1.ime || ' ' || k1.prezime AS povezani_klijent,
              k1.JMBG AS povezani_jmbg
          )
      ) g
"""


INDIRECT_CONNECTIONS_SQL = """
    SELECT g.pocetni_klijent, g.poslodavac_a, g.mb_poslodavca_a,
           g.posrednik, g.posrednik_jmbg, g.poslodavac_b, g.mb_poslodavca_b,
           g.povezani_klijent, g.povezani_jmbg
      FROM GRAPH_TABLE (
          graf_klijenata
          MATCH (k0 IS Klijent)-[z1 IS ZAPOSLEN_KOD]->(p1 IS Poslodavac)
                <-[z2 IS ZAPOSLEN_KOD]-(k1 IS Klijent)
                -[z3 IS ZAPOSLEN_KOD]->(p2 IS Poslodavac)
                <-[z4 IS ZAPOSLEN_KOD]-(k2 IS Klijent)
          WHERE k0.JMBG = :jmbg
            AND k1.JMBG <> k0.JMBG
            AND k2.JMBG NOT IN (k0.JMBG, k1.JMBG)
            AND p2.mbPoslodavca <> p1.mbPoslodavca
          COLUMNS (
              k0.JMBG AS pocetni_jmbg,
              k0.ime || ' ' || k0.prezime AS pocetni_klijent,
              p1.naziv AS poslodavac_a,
              p1.mbPoslodavca AS mb_poslodavca_a,
              k1.ime || ' ' || k1.prezime AS posrednik,
              k1.JMBG AS posrednik_jmbg,
              p2.naziv AS poslodavac_b,
              p2.mbPoslodavca AS mb_poslodavca_b,
              k2.ime || ' ' || k2.prezime AS povezani_klijent,
              k2.JMBG AS povezani_jmbg
          )
      ) g
     WHERE NOT EXISTS (
           SELECT 1 FROM Zaposlenje a
           JOIN Zaposlenje b ON b.mbPoslodavca = a.mbPoslodavca
            WHERE a.JMBG = g.pocetni_jmbg AND b.JMBG = g.povezani_jmbg
     )
"""


HYBRID_REQUESTS_SQL = """
    SELECT g.pocetni_klijent, g.poslodavac_a, g.mb_poslodavca_a,
           g.posrednik, g.posrednik_jmbg, g.poslodavac_b, g.mb_poslodavca_b,
           g.povezani_klijent, g.povezani_jmbg,
           z.brojZahteva, z.trazeniIznos, v.oznakaValute AS valuta
      FROM GRAPH_TABLE (
          graf_klijenata
          MATCH (k0 IS Klijent)-[z1 IS ZAPOSLEN_KOD]->(p1 IS Poslodavac)
                <-[z2 IS ZAPOSLEN_KOD]-(k1 IS Klijent)
                -[z3 IS ZAPOSLEN_KOD]->(p2 IS Poslodavac)
                <-[z4 IS ZAPOSLEN_KOD]-(k2 IS Klijent)
          WHERE k0.JMBG = :jmbg
            AND k1.JMBG <> k0.JMBG
            AND k2.JMBG NOT IN (k0.JMBG, k1.JMBG)
            AND p2.mbPoslodavca <> p1.mbPoslodavca
          COLUMNS (
              k0.JMBG AS pocetni_jmbg,
              k0.ime || ' ' || k0.prezime AS pocetni_klijent,
              p1.naziv AS poslodavac_a,
              p1.mbPoslodavca AS mb_poslodavca_a,
              k1.ime || ' ' || k1.prezime AS posrednik,
              k1.JMBG AS posrednik_jmbg,
              p2.naziv AS poslodavac_b,
              p2.mbPoslodavca AS mb_poslodavca_b,
              k2.ime || ' ' || k2.prezime AS povezani_klijent,
              k2.JMBG AS povezani_jmbg
          )
      ) g
      JOIN ZahtevZaKredit z ON z.JMBG = g.povezani_jmbg
      JOIN Valuta v ON v.idValute = z.idValute
     WHERE NOT EXISTS (
           SELECT 1 FROM Zaposlenje a
           JOIN Zaposlenje b ON b.mbPoslodavca = a.mbPoslodavca
            WHERE a.JMBG = g.pocetni_jmbg AND b.JMBG = g.povezani_jmbg
     )
"""


HYBRID_INCOME_SQL = """
    SELECT g.pocetni_klijent, g.poslodavac, g.mb_poslodavca,
           g.povezani_klijent, g.povezani_jmbg, po.idPodatkaOPrimanju,
           po.mbPoslodavca AS mb_poslodavca_primanja,
           COUNT(m.netoIznos) AS broj_iznosa,
           ROUND(AVG(m.netoIznos), 2) AS prosek_evidentiranih
      FROM GRAPH_TABLE (
          graf_klijenata
          MATCH (k0 IS Klijent)-[z1 IS ZAPOSLEN_KOD]->(p IS Poslodavac)
                <-[z2 IS ZAPOSLEN_KOD]-(k1 IS Klijent)
          WHERE k0.JMBG = :jmbg AND k1.JMBG <> k0.JMBG
          COLUMNS (
              k0.ime || ' ' || k0.prezime AS pocetni_klijent,
              p.naziv AS poslodavac,
              p.mbPoslodavca AS mb_poslodavca,
              k1.ime || ' ' || k1.prezime AS povezani_klijent,
              k1.JMBG AS povezani_jmbg
          )
      ) g
      JOIN PodatakOPrimanju po ON po.JMBG = g.povezani_jmbg
      JOIN MesecnoPrimanje m ON m.idPodatkaOPrimanju = po.idPodatkaOPrimanju
     GROUP BY g.pocetni_klijent, g.povezani_jmbg, g.povezani_klijent,
              g.mb_poslodavca, g.poslodavac, po.idPodatkaOPrimanju, po.mbPoslodavca
"""


MONTHLY_COLLECTION_SQL = """
    SELECT naplata_vreme_h.member_name AS mesec,
           broj_rata, ukupno_anuiteta, ukupno_glavnice, ukupno_kamate
      FROM naplata_av HIERARCHIES (naplata_vreme_h)
     WHERE naplata_vreme_h.level_name = 'MESEC'
       AND naplata_vreme_h.godina = TO_NUMBER(:godina)
       AND broj_rata > 0
     ORDER BY naplata_vreme_h.member_name
"""


YEARLY_COLLECTION_SQL = """
    SELECT naplata_vreme_h.member_name AS godina,
           broj_rata, ukupno_anuiteta, ukupno_glavnice, ukupno_kamate
      FROM naplata_av HIERARCHIES (naplata_vreme_h)
     WHERE naplata_vreme_h.level_name = 'GODINA'
       AND naplata_vreme_h.godina = TO_NUMBER(:godina)
       AND broj_rata > 0
     ORDER BY naplata_vreme_h.member_name
"""


TOP_MONTHS_COLLECTION_SQL = """
    SELECT naplata_vreme_h.member_name AS mesec,
           broj_rata, ukupno_anuiteta, ukupno_glavnice, ukupno_kamate,
           ROUND(100 * ukupno_kamate / NULLIF(ukupno_anuiteta, 0), 2) AS udeo_kamate_pct
      FROM naplata_av HIERARCHIES (naplata_vreme_h)
     WHERE naplata_vreme_h.level_name = 'MESEC'
       AND naplata_vreme_h.godina = TO_NUMBER(:godina)
     ORDER BY ukupno_anuiteta DESC, naplata_vreme_h.member_name
     FETCH FIRST 3 ROWS ONLY
"""


def connect(user, password, dsn):
    return oracledb.connect(
        user=user, password=password, dsn=dsn, tcp_connect_timeout=5
    )


def fetch_page(connection, table_name, page, page_size):
    config = TABLES[table_name]
    with connection.cursor() as cursor:
        cursor.execute(config["count"])
        total = cursor.fetchone()[0]
        page_count = max(1, (total + page_size - 1) // page_size)
        page = min(page, page_count - 1)
        # Ogranicavamo prikaz po strani, dok svi redovi ostaju dostupni.
        cursor.execute(
            config["select"],
            {"offset_rows": page * page_size, "page_size": page_size},
        )
        rows = cursor.fetchall()
    return rows, total, page, page_count


def fetch_plan_partitions(connection):
    with connection.cursor() as cursor:
        cursor.execute("""
            SELECT partition_name
              FROM user_tab_partitions
             WHERE table_name = 'STAVKAPLANA_H_PART'
             ORDER BY partition_position
        """)
        return [row[0] for row in cursor.fetchall()]


def fetch_partition_items_page(connection, partition_name, plan_id, period, page, page_size):
    # Oracle does not accept a bind for a partition identifier. Quote its exact
    # name and escape embedded quotes; all search values remain bind parameters.
    quoted_partition = '"' + partition_name.replace('"', '""') + '"'
    source = f"StavkaPlana_H_Part PARTITION ({quoted_partition}) s"
    conditions = []
    parameters = {}
    if plan_id != "":
        conditions.append("s.idPlana = TO_NUMBER(:idPlana)")
        parameters["idPlana"] = plan_id
    if period != "":
        conditions.append("s.period = TO_NUMBER(:period)")
        parameters["period"] = period
    where = " WHERE " + " AND ".join(conditions) if conditions else ""

    with connection.cursor() as cursor:
        cursor.execute("SELECT COUNT(*) FROM " + source + where, parameters)
        total = cursor.fetchone()[0]
        page_count = max(1, (total + page_size - 1) // page_size)
        page = min(page, page_count - 1)
        cursor.execute(
            """
                SELECT :partition_name AS particija,
                       s.idPlana, s.period,
                       TO_CHAR(s.datumDospeca, 'DD.MM.YYYY') AS datumDospeca,
                       s.planiranaIsplataKredita, s.drugeIsplate, s.anuitet,
                       s.deoGlavnice, s.deoKamate, s.drugeUplate,
                       s.stanjeKredita, s.tokDepozita, s.opis,
                       s.netoNovcaniTok, s.diskontovaniNetoTok
                  FROM
            """ + source + where + """
                 ORDER BY s.datumDospeca, s.idPlana, s.period
                 OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
            """,
            {**parameters, "partition_name": partition_name,
             "offset_rows": page * page_size, "page_size": page_size},
        )
        rows = cursor.fetchall()
    return rows, total, page, page_count


def fetch_common_employers_page(connection, jmbg, page, page_size):
    with connection.cursor() as cursor:
        cursor.execute(
            "SELECT COUNT(*) FROM (" + COMMON_EMPLOYERS_SQL + ")",
            {"jmbg": jmbg},
        )
        total = cursor.fetchone()[0]
        page_count = max(1, (total + page_size - 1) // page_size)
        page = min(page, page_count - 1)
        cursor.execute(
            COMMON_EMPLOYERS_SQL + """
                ORDER BY g.povezani_jmbg, g.mb_poslodavca
                OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
            """,
            {"jmbg": jmbg, "offset_rows": page * page_size, "page_size": page_size},
        )
        rows = cursor.fetchall()
    return rows, total, page, page_count


def fetch_indirect_connections_page(connection, jmbg, page, page_size):
    with connection.cursor() as cursor:
        cursor.execute(
            "SELECT COUNT(*) FROM (" + INDIRECT_CONNECTIONS_SQL + ")",
            {"jmbg": jmbg},
        )
        total = cursor.fetchone()[0]
        page_count = max(1, (total + page_size - 1) // page_size)
        page = min(page, page_count - 1)
        cursor.execute(
            INDIRECT_CONNECTIONS_SQL + """
                ORDER BY g.povezani_jmbg, g.mb_poslodavca_a,
                         g.posrednik_jmbg, g.mb_poslodavca_b
                OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
            """,
            {"jmbg": jmbg, "offset_rows": page * page_size, "page_size": page_size},
        )
        rows = cursor.fetchall()
    return rows, total, page, page_count


def fetch_hybrid_requests_page(connection, jmbg, page, page_size):
    with connection.cursor() as cursor:
        cursor.execute(
            "SELECT COUNT(*) FROM (" + HYBRID_REQUESTS_SQL + ")",
            {"jmbg": jmbg},
        )
        total = cursor.fetchone()[0]
        page_count = max(1, (total + page_size - 1) // page_size)
        page = min(page, page_count - 1)
        cursor.execute(
            HYBRID_REQUESTS_SQL + """
                ORDER BY g.povezani_jmbg, z.brojZahteva, g.mb_poslodavca_a,
                         g.posrednik_jmbg, g.mb_poslodavca_b
                OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
            """,
            {"jmbg": jmbg, "offset_rows": page * page_size, "page_size": page_size},
        )
        rows = cursor.fetchall()
    return rows, total, page, page_count


def fetch_hybrid_income_page(connection, jmbg, page, page_size):
    with connection.cursor() as cursor:
        cursor.execute(
            "SELECT COUNT(*) FROM (" + HYBRID_INCOME_SQL + ")",
            {"jmbg": jmbg},
        )
        total = cursor.fetchone()[0]
        page_count = max(1, (total + page_size - 1) // page_size)
        page = min(page, page_count - 1)
        cursor.execute(
            HYBRID_INCOME_SQL + """
                ORDER BY g.povezani_jmbg, g.mb_poslodavca, po.idPodatkaOPrimanju
                OFFSET :offset_rows ROWS FETCH NEXT :page_size ROWS ONLY
            """,
            {"jmbg": jmbg, "offset_rows": page * page_size, "page_size": page_size},
        )
        rows = cursor.fetchall()
    return rows, total, page, page_count


def fetch_monthly_collection(connection, year):
    with connection.cursor() as cursor:
        cursor.execute(MONTHLY_COLLECTION_SQL, {"godina": year})
        return cursor.fetchall()


def fetch_yearly_collection(connection, year):
    with connection.cursor() as cursor:
        cursor.execute(YEARLY_COLLECTION_SQL, {"godina": year})
        return cursor.fetchall()


def fetch_top_months_collection(connection, year):
    with connection.cursor() as cursor:
        cursor.execute(TOP_MONTHS_COLLECTION_SQL, {"godina": year})
        return cursor.fetchall()


def fetch_places(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT idMesta, nazivMesta FROM Mesto ORDER BY nazivMesta, idMesta")
        return cursor.fetchall()


def fetch_employers(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT mbPoslodavca, naziv FROM Poslodavac ORDER BY naziv, mbPoslodavca")
        return cursor.fetchall()


def fetch_banks(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT idBanke, nazivBanke FROM Banka ORDER BY nazivBanke, idBanke")
        return cursor.fetchall()


def fetch_request_lookups(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT idVrsteKredita, nazivVrsteKredita FROM VrstaKredita ORDER BY nazivVrsteKredita, idVrsteKredita")
        loan_types = cursor.fetchall()
        cursor.execute("SELECT idValute, oznakaValute, nazivValute FROM Valuta ORDER BY oznakaValute, idValute")
        currencies = cursor.fetchall()
        cursor.execute("SELECT idInformacija, kategorijaKorisnika FROM OpsteInformacije ORDER BY kategorijaKorisnika, idInformacija")
        profiles = cursor.fetchall()
    return {"idVrsteKredita": loan_types, "idValute": currencies, "idInformacija": profiles}


def fetch_decision_lookups(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT idNacinaOtplate, nazivNacinaOtplate FROM NacinOtplate ORDER BY nazivNacinaOtplate, idNacinaOtplate")
        methods = cursor.fetchall()
        cursor.execute("SELECT idAnaliticara, ime, prezime FROM KreditniAnaliticar ORDER BY prezime, ime, idAnaliticara")
        analysts = cursor.fetchall()
        cursor.execute("SELECT idPredsednika, ime, prezime FROM PredsednikKreditnogOdbora ORDER BY prezime, ime, idPredsednika")
        chairs = cursor.fetchall()
        cursor.execute("SELECT idStatusa, nazivStatusa FROM KonacniStatus ORDER BY nazivStatusa, idStatusa")
        statuses = cursor.fetchall()
    return {
        "idNacinaOtplate": methods,
        "idAnaliticara": analysts,
        "idPredsednika": chairs,
        "idStatusa": statuses,
        "idMesta": fetch_places(connection),
    }


def fetch_contract_lookups(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT idValute, oznakaValute, nazivValute FROM Valuta ORDER BY oznakaValute, idValute")
        currencies = cursor.fetchall()
        cursor.execute("SELECT idPotpisnika, ime, prezime FROM OvlasceniPotpisnik ORDER BY prezime, ime, idPotpisnika")
        signers = cursor.fetchall()
        cursor.execute("SELECT idVrsteKredita, nazivVrsteKredita FROM VrstaKredita ORDER BY nazivVrsteKredita, idVrsteKredita")
        loan_types = cursor.fetchall()
    return {
        "idValute": currencies,
        "idMesta": fetch_places(connection),
        "idPotpisnika": signers,
        "idVrsteKredita": loan_types,
    }


def fetch_plan_lookups(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT idPotpisnika, ime, prezime FROM OvlasceniPotpisnik ORDER BY prezime, ime, idPotpisnika")
        signers = cursor.fetchall()
        cursor.execute("SELECT idValute, oznakaValute, nazivValute FROM Valuta ORDER BY oznakaValute, idValute")
        currencies = cursor.fetchall()
    return {"idPotpisnika": signers, "idValute": currencies}


def fetch_debt_types(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT idVrsteDuga, nazivVrsteDuga FROM VrstaDuga ORDER BY nazivVrsteDuga, idVrsteDuga")
        return cursor.fetchall()


def fetch_municipalities(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT idOpstine, nazivOpstine FROM Opstina ORDER BY nazivOpstine, idOpstine")
        return cursor.fetchall()


def fetch_general_information_lookups(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT idVrsteKredita, nazivVrsteKredita FROM VrstaKredita ORDER BY nazivVrsteKredita, idVrsteKredita")
        loan_types = cursor.fetchall()
        cursor.execute("SELECT idValute, oznakaValute, nazivValute FROM Valuta ORDER BY oznakaValute, idValute")
        currencies = cursor.fetchall()
        cursor.execute("SELECT idRoka, minRokMeseci, maxRokMeseci FROM RokOtplate ORDER BY minRokMeseci, maxRokMeseci, idRoka")
        terms = cursor.fetchall()
        cursor.execute("SELECT idIznosa, minIznos, maxIznos FROM IznosKredita ORDER BY minIznos, maxIznos, idIznosa")
        amounts = cursor.fetchall()
        cursor.execute("SELECT DISTINCT kategorijaKorisnika FROM OpsteInformacije ORDER BY kategorijaKorisnika")
        categories = [row[0] for row in cursor.fetchall()]
    return {
        "idVrsteKredita": loan_types, "idValute": currencies,
        "idRoka": terms, "idIznosa": amounts, "kategorijaKorisnika": categories,
    }


def refresh_income_averages(connection, income_id):
    parameters = {"idPodatkaOPrimanju": income_id}
    with connection.cursor() as cursor:
        cursor.execute(
            "BEGIN osvezi_proseke_primanja(TO_NUMBER(:idPodatkaOPrimanju)); END;",
            parameters,
        )
        cursor.execute(
            """
            SELECT idPodatkaOPrimanju, prosecnaBrutoZarada, prosecnaNetoZarada
              FROM PodatakOPrimanju
             WHERE idPodatkaOPrimanju = TO_NUMBER(:idPodatkaOPrimanju)
            """,
            parameters,
        )
        row = cursor.fetchone()
    connection.commit()
    return row


def refresh_latest_income(connection, income_id):
    parameters = {"idPodatkaOPrimanju": income_id}
    with connection.cursor() as cursor:
        cursor.execute(
            "BEGIN osvezi_poslednje_primanje(TO_NUMBER(:idPodatkaOPrimanju)); END;",
            parameters,
        )
        cursor.execute(
            """
            SELECT idPodatkaOPrimanju, poslednjiNetoIznos
              FROM PodatakOPrimanju
             WHERE idPodatkaOPrimanju = TO_NUMBER(:idPodatkaOPrimanju)
            """,
            parameters,
        )
        row = cursor.fetchone()
    connection.commit()
    return row


def fetch_due_date_index(connection):
    with connection.cursor() as cursor:
        cursor.execute("""
            SELECT index_name, index_type, uniqueness, status, visibility
              FROM user_indexes
             WHERE table_name = 'STAVKAPLANA' AND index_name = 'IX_STAVKA_DOSPECE'
        """)
        return cursor.fetchone()


def analyze_due_date_index(connection, date_from, date_to, *, measure=False, access_mode="FULL"):
    # Oracle validates the free input. Only dates returned by Oracle become
    # SQL literals, so EXPLAIN and the benchmark see the same concrete values.
    with connection.cursor() as cursor:
        cursor.execute("""
            SELECT TO_DATE(:date_from, 'FXDD.MM.YYYY'),
                   TO_DATE(:date_to, 'FXDD.MM.YYYY') FROM dual
        """, {"date_from": date_from, "date_to": date_to})
        first, last = cursor.fetchone()

    def date_literal(value):
        if value is None:
            return "CAST(NULL AS DATE)"
        return f"DATE '{value.year:04d}-{value.month:02d}-{value.day:02d}'"

    access_hints = {"FULL": "FULL(s)", "INDEX": "INDEX_ASC(s IX_STAVKA_DOSPECE)"}
    sql = (
        f"SELECT /*+ {access_hints[access_mode]} NO_PARALLEL(s) NO_RESULT_CACHE */ COUNT(*)\n"
        "FROM StavkaPlana s\n"
        f"WHERE s.datumDospeca >= {date_literal(first)}\n"
        f"  AND s.datumDospeca < {date_literal(last)}"
    )
    index = fetch_due_date_index(connection)
    identifier = "BP3UI_" + uuid4().hex[:24]
    with connection.cursor() as cursor:
        # EXPLAIN is DML. A scoped rollback removes only this temporary plan,
        # preserving any earlier work on the shared connection.
        cursor.execute(f"SAVEPOINT {identifier}")
        try:
            cursor.execute(f"EXPLAIN PLAN SET STATEMENT_ID = '{identifier}' FOR\n{sql}")
            cursor.execute(
                "SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL, :statement_id, 'TYPICAL'))",
                {"statement_id": identifier},
            )
            plan = [row[0] or "" for row in cursor.fetchall()]
            cursor.execute("""
                SELECT operation, options, object_name FROM PLAN_TABLE
                 WHERE statement_id = :statement_id ORDER BY id
            """, {"statement_id": identifier})
            operations = cursor.fetchall()
            full_scan = any(operation == "TABLE ACCESS" and options == "FULL" and name == "STAVKAPLANA"
                            for operation, options, name in operations)
            index_range = any(operation == "INDEX" and options in ("RANGE SCAN", "RANGE SCAN DESCENDING")
                              and name == "IX_STAVKA_DOSPECE" for operation, options, name in operations)
            verified = full_scan if access_mode == "FULL" else index_range and not full_scan
            result = {
                "sql": sql, "plan": plan, "index": index, "measurement": None,
                "access_mode": access_mode, "access_verified": verified, "period": (first, last),
            }
            # Hints can be ignored. Never label another access path as the
            # requested experiment or time it as if the hint had been honored.
            if measure and verified:
                outputs = {name: cursor.var(oracledb.DB_TYPE_NUMBER)
                           for name in ("matched_rows", "checksum", "total_ms", "average_ms")}
                count_into = sql.replace("COUNT(*)", "COUNT(*) INTO l_broj", 1)
                cursor.execute(f"""
                    DECLARE
                        l_ponavljanja CONSTANT PLS_INTEGER := 500;
                        l_broj NUMBER;
                        l_zbir NUMBER := 0;
                        l_pocetak NUMBER;
                        l_trajanje NUMBER;
                    BEGIN
                        FOR i IN 1..5 LOOP
                            {count_into};
                        END LOOP;
                        l_pocetak := DBMS_UTILITY.GET_TIME;
                        FOR i IN 1..l_ponavljanja LOOP
                            {count_into};
                            l_zbir := l_zbir + l_broj;
                        END LOOP;
                        l_trajanje := MOD(DBMS_UTILITY.GET_TIME - l_pocetak + 4294967296, 4294967296);
                        :matched_rows := l_broj;
                        :checksum := l_zbir;
                        :total_ms := l_trajanje * 10;
                        :average_ms := ROUND(l_trajanje * 10 / l_ponavljanja, 4);
                    END;
                """, outputs)
                result["measurement"] = {name: variable.getvalue() for name, variable in outputs.items()}
                result["measurement"]["repetitions"] = 500
        except Exception as error:
            try:
                cursor.execute(f"ROLLBACK TO SAVEPOINT {identifier}")
            except oracledb.Error as cleanup_error:
                # Keep the original error visible if scoped cleanup also fails.
                raise error from cleanup_error
            raise
        cursor.execute(f"ROLLBACK TO SAVEPOINT {identifier}")
    return result


def execute_change(connection, sql, parameters):
    with connection.cursor() as cursor:
        cursor.execute(sql, parameters)
        changed = cursor.rowcount
    # COMMIT obuhvata i rad postojecih trigera u istoj transakciji.
    connection.commit()
    return changed


def rollback(connection):
    connection.rollback()


def close(connection):
    connection.close()
