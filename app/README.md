# Oracle Application - Tables and CRUD

Python/Tkinter application for the existing Oracle BP3 database. It supports viewing, inserting, updating and deleting employers and clients. SQL is written explicitly in `tables.py` and executed through `python-oracledb`, without an ORM.

## Source layout

| File | Responsibility |
| --- | --- |
| `main.py` | Creates the main window, starts `DatabaseApp` and enters the event loop. |
| `ui.py` | Login screen, menu, table display, forms, navigation and original database error messages. |
| `database.py` | Opens/closes the connection, fetches pages, executes SQL and provides commit/rollback operations. |
| `tables.py` | The `TABLES` dictionary with column definitions and manually written SQL for both tables. |
| `check_connection.py` | Independent command-line connection check from the first development step. |

The four application modules must remain together in the `app` directory. The UI requests database operations and displays their results; database helpers do not create windows or dialogs. On a write error, the UI requests rollback through the database module and displays the original message.

## Requirements and setup

- Python 3.14 with pip and Tcl/Tk.
- The existing Oracle instance and listener must be running.
- Connection details from the working SQL Developer connection.

For a new checkout, open a terminal in `app` and run:

```powershell
py -3.14 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

Existing application environments can be reused. This update adds no dependencies and requires no schema changes or data reloads.

## Run

```powershell
.\.venv\Scripts\python.exe main.py
```

Enter the connection details and click **Poveži se**. Defaults are `localhost:1521/FREEPDB1` and `BP3_NOVI`. Enter the password of that Oracle user. The password is not saved and its input field is cleared after each connection attempt.

The command-line connection check is still available:

```powershell
.\.venv\Scripts\python.exe check_connection.py
```

## Table menu

Choose **Tabele** in the menu bar:

| Menu entry | Columns |
| --- | --- |
| `Poslodavac` | Employer registration number, PIB, name, establishment date, street, number, place ID. |
| `Klijent` | JMBG, first name, parent's name, surname, birth date, sex, street, number, place ID. |

The application initially displays employers. Switching tables changes the headings, displayed data and SQL statements used by the form. Client operations target the original `Klijent` table. The independent `Klijent_V_Pun` partitioning demonstration is a separate database object and is not synchronized by this application.

The `TABLES` dictionary contains column labels and manually written SQL statements. It configures the interface and does not generate SQL from entity classes.

## Operations

- **Dodaj:** opens an empty form for the selected table.
- **Izmeni:** opens the selected record. All fields, including its primary key, are editable.
- **Obriši:** asks for confirmation and sends a parameterized `DELETE`.
- **Osveži / F5:** reloads the current page from Oracle.
- **Prethodna / Sledeća:** navigates through pages of 200 records, sorted by the primary key. The footer shows the current page and total record count.

All records remain accessible through paging. A save refreshes the current page; the record's primary key determines its position in the sorted results. Deleting the last record on the last page moves the display to a valid page.

Dates are entered as `DD.MM.YYYY`. Oracle converts them using `TO_DATE`; place IDs are converted using `TO_NUMBER`. Empty text is treated as NULL by Oracle. The application does not check field lengths, required values, JMBG formats, sex values or foreign key existence before sending SQL. Existing database constraints and triggers decide whether each operation is allowed.

Each successful save or delete is committed. On a database/driver error, the application attempts a rollback and displays the original message. A rejected save leaves the form open with its input. Updates affecting zero rows are reported separately. Raw row values are kept separately from their display text, preserving the difference between a database NULL and the literal text `NULL`.

Updates identify the record using its original primary key. Forms keep their own target table, so changing the active view cannot redirect a pending save to another table. The application does not update related tables itself; any propagation is performed by existing Oracle triggers in the same transaction.

## Oracle demonstration checks

1. Add, edit and delete a fictional client with an unused JMBG and an existing place ID.
2. Attempt a duplicate JMBG, an empty required field, an invalid date and a nonexistent place ID; verify Oracle's original errors.
3. Attempt deletion or primary key modification of a client with related accounts/employment; existing foreign keys should reject it.
4. Switch back to `Poslodavac` and verify its existing CRUD operations.
5. With the relevant denormalization triggers enabled, verify that source name changes propagate as specified in the database model.

## Verification

The project owner confirmed the initial connection and employer viewer against Oracle Database `23.26.3.0.0`, using `BP3_NOVI` in `FREEPDB1`.

The table menu, both CRUD paths, transaction/error handling and pagination were checked locally before and after splitting the application into four modules, using real Tkinter widgets, source data fixtures and SQLite adapters for Oracle expressions. The SQL statements and column definitions were also compared with the previous version and are unchanged. The pagination test includes more than 100,000 client rows and verifies that only 200 are returned to the interface per page. Local tests do not execute Oracle triggers or verify Oracle-specific error codes; live operations must also be confirmed against the existing Oracle instance.
