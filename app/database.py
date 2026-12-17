import oracledb

from tables import TABLES


Error = oracledb.Error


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
