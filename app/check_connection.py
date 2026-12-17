import getpass
import sys

import oracledb


def main():
    dsn = input("Konekcija [localhost:1521/FREEPDB1]: ").strip()
    username = input("Korisnik [BP3_NOVI]: ").strip()
    password = getpass.getpass("Lozinka: ")

    try:
        with oracledb.connect(
            user=username or "BP3_NOVI",
            password=password,
            dsn=dsn or "localhost:1521/FREEPDB1",
        ) as connection:
            with connection.cursor() as cursor:
                cursor.execute(
                    """
                    SELECT USER,
                           SYS_CONTEXT('USERENV', 'SERVICE_NAME'),
                           SYS_CONTEXT('USERENV', 'CON_NAME')
                      FROM dual
                    """
                )
                db_user, service, container = cursor.fetchone()

                print("\nPovezivanje sa bazom je uspesno.")
                print("Korisnik:", db_user)
                print("Servis:", service)
                print("Kontejner:", container)
                print("Oracle verzija:", connection.version)

                cursor.execute("SELECT COUNT(*) FROM user_tables")
                print("Broj tabela u semi:", cursor.fetchone()[0])

        return 0
    except oracledb.Error as error:
        print("\nPoruka Oracle baze ili drajvera:", file=sys.stderr)
        print(str(error), file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
