# Oracle Application - Tables and CRUD

Python/Tkinter application for the existing Oracle BP3 database. It supports viewing, inserting, updating and deleting employers, clients, current accounts, employment, income and monthly income records. SQL is written explicitly in `tables.py` and executed through `python-oracledb`, without an ORM.

## Source layout

| File | Responsibility |
| --- | --- |
| `main.py` | Creates the main window, starts `DatabaseApp` and enters the event loop. |
| `ui.py` | Login screen, menu, table display, forms, navigation and original database error messages. |
| `database.py` | Opens/closes the connection, fetches pages, executes SQL and provides commit/rollback operations. |
| `tables.py` | The `TABLES` dictionary with column definitions and manually written SQL for each supported table. |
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
| `TekuciRacun` | Account number, opening date, closing date, account status and owner's JMBG. |
| `Zaposlenje` | Client JMBG, employer registration number, employment type, start/end dates, occupation, position and the stored employer name. |
| `PodatakOPrimanju` | Income ID, amount, salary account, bank ID, payment flags, employment pair, average gross/net income and latest net income. |
| `MesecnoPrimanje` | Income ID, year, month, gross amount and net amount. |

The application initially displays employers. Switching tables changes the headings, displayed data and SQL statements used by the form. Client operations target the original `Klijent` table. The independent `Klijent_V_Pun` partitioning demonstration is a separate database object and is not synchronized by this application.

The `TABLES` dictionary contains column labels and manually written SQL statements. It configures the interface and does not generate SQL from entity classes.

## Current accounts

Choose **Tabele > TekuciRacun**. All five fields are editable, including the account number and owner's JMBG. Both date fields are labelled with the `DD.MM.YYYY` format. No client-side checks are made for the account number, status, date order or account ownership.

Use `AKTIVAN`, `BLOKIRAN` or `ZATVOREN` according to the existing database constraints. For an active or blocked account, leave the closing date empty. For a closed account, enter a closing date on or after the opening date and set `ZATVOREN` in the same form. These rules are enforced by Oracle; an invalid combination is sent to the database and its original error is displayed.

The form explicitly submits opening date and status. Leaving a required field empty submits NULL rather than omitting that column, so Oracle's NOT NULL rule applies; the column's default is not substituted by the application.

The owner's JMBG must reference an existing `Klijent`. Existing foreign keys and account-related triggers may reject changes or deletion of an account used for a loan request or salary payment. The application displays those errors and does not update related tables itself.

## Employment records

Choose **Tabele > Zaposlenje**. The display and form include all eight columns of the denormalized table. Dates use `DD.MM.YYYY`; an empty end date represents NULL.

An employment record is identified by the pair `(JMBG, mbPoslodavca)`. Updates and deletes send both original key values to the WHERE clause, and the delete confirmation displays both. Changing one employment must not affect another employment of the same client or another client of the same employer.

Enter a JMBG and employer registration number that already exist. With the original employment triggers enabled, `nazivPoslodavca` may be left empty on insert: Oracle copies the employer name from `Poslodavac`. The field remains available for demonstrating that the insert trigger replaces an incorrect name and that the update trigger rejects direct changes to the stored copy. Change the source name through **Tabele > Poslodavac**, then refresh employment records to see the trigger's propagation.

Oracle's composite foreign key from `PodatakOPrimanju` can prevent deletion of a referenced employment. A rejected operation rolls back and displays the database message. The application sends no manual cascade statements and changes no database triggers.

When adding an employment record, `JMBG` and `mbPoslodavca` are entered normally. When editing one, both values remain visible and are read-only. Other fields remain editable. This follows the original denormalization example, which assumes the employment pair stays fixed. Record a different client/employer relationship with a new employment record. The read-only setting applies to the application form; it does not add a database-side restriction on direct SQL updates.

## Income records

Choose **Tabele > PodatakOPrimanju**. All eleven columns of the final table are displayed and available in the form. This includes `prosecnaBrutoZarada`, `prosecnaNetoZarada` and `poslednjiNetoIznos`, added by the existing optimization scripts. The income ID identifies the row; the pair `(JMBG, mbPoslodavca)` must reference one existing employment record.

Enter the payment flags as numbers, without client-side checks:

| Payment method | `racunURaiffeisen` | `isplataGotovine` | Bank and account |
| --- | --- | --- | --- |
| Cash | `0` | `1` | Leave both bank ID and salary account empty. |
| Raiffeisen account | `1` | `0` | Bank ID `1` and an existing account belonging to the specified client. |
| Another bank | `0` | `0` | The corresponding bank ID and its account number. Existing Oracle triggers check the 18-digit format, bank prefix and checksum. |

For a first test, use an unused numeric income ID, enter an amount and an existing employment pair, set the flags to `0` and `1` for cash, and leave the account, bank and three derived fields empty. The form submits both flags explicitly; empty fields do not invoke column defaults. Numeric values are converted by Oracle with `TO_NUMBER`. Account numbers and JMBG are bound as text to preserve leading zeroes.

Existing Oracle triggers initialize the three derived fields to NULL on insert and maintain them from monthly details/procedures. When editing, the form compares each derived field's text with its value when the form opened. Unchanged derived fields are omitted from the UPDATE, because their protection triggers reject even same-value direct assignments. An attempted change is included and sent to Oracle so the database can return its original error. Assignment fragments are fixed SQL strings in `tables.py`; input values remain bind parameters. The application does not calculate or unlock derived values.

Ordinary changes, including switching payment method, use the existing database constraints and account-validation trigger. An income record referenced by a request or monthly details may reject a key change or deletion. A database error rolls back the whole operation and keeps the form input available.

## Monthly income records

Choose **Tabele > MesecnoPrimanje**. The form displays five fields: `idPodatkaOPrimanju`, `godina`, `mesec`, `brutoIznos` and `netoIznos`. Enter an existing income ID, a numeric year, a month and the two amounts. Oracle performs numeric conversion and validates foreign keys, the required composite key, duplicate periods and the month range from 1 to 12. Empty amounts are submitted as NULL.

The primary key is `(idPodatkaOPrimanju, godina, mesec)`. All three fields can be entered on insert and are read-only on edit, following the previously agreed rule that a monthly record keeps its parent and period. Gross and net amounts remain editable. Updates, delete confirmations and deletes identify the selected record with all three original key values. As with employment, the read-only setting applies to the form and adds no database restriction on direct SQL.

The application sends SQL only to `MesecnoPrimanje`. Existing Oracle compound triggers call the average/latest-income procedures, and the save/delete COMMIT includes their work. To see updated averages and latest income, switch to **Tabele > PodatakOPrimanju**; selecting it reloads its data. The application neither calculates those values nor manually updates their parent row.

For a live demonstration, first create an income record with no monthly details. Add the following rows for its ID:

| Year | Month | Gross amount | Net amount |
| --- | --- | --- | --- |
| 2026 | 9 | 150000 | 105000 |
| 2026 | 10 | 155000 | 110000 |
| 2026 | 11 | 160000 | 115000 |

With the existing calculation triggers enabled, the parent should show average gross `155000`, average net `110000` and latest net `115000`. Change November's net amount to `120000` and reload the parent: average net becomes `111666.67` and latest net becomes `120000`. Delete November: with only two months remaining, both averages become NULL, while latest net becomes October's `110000`. Deleting all remaining months makes latest net NULL as well. These results follow the existing database calculation rules.

## Operations

- **Dodaj:** opens an empty form for the selected table.
- **Izmeni:** opens the selected record. Employment JMBG/employer number and the three monthly-income key fields are read-only; other fields and primary keys in the remaining tables are editable.
- **Obriši:** asks for confirmation and sends a parameterized `DELETE`.
- **Osveži / F5:** reloads the current page from Oracle.
- **Prethodna / Sledeća:** navigates through pages of 200 records, sorted by the primary key. The footer shows the current page and total record count.

All records remain accessible through paging. A save refreshes the current page; the record's primary key determines its position in the sorted results. Deleting the last record on the last page moves the display to a valid page.

Dates are entered as `DD.MM.YYYY`. Oracle converts them using `TO_DATE`; place IDs are converted using `TO_NUMBER`. Empty text is treated as NULL by Oracle. The application does not check field lengths, required values, JMBG formats, sex values or foreign key existence before sending SQL. Existing database constraints and triggers decide whether each operation is allowed.

Each successful save or delete is committed. On a database/driver error, the application attempts a rollback and displays the original message. A rejected save leaves the form open with its input. Updates affecting zero rows are reported separately. Raw row values are kept separately from their display text, preserving the difference between a database NULL and the literal text `NULL`.

Updates identify the record using every part of its original primary key. Forms keep their own target table, so changing the active view cannot redirect a pending save to another table. The application does not update related tables itself; any propagation is performed by existing Oracle triggers in the same transaction.

## Oracle demonstration checks

1. Add, edit and delete a fictional client with an unused JMBG and an existing place ID.
2. Attempt a duplicate JMBG, an empty required field, an invalid date and a nonexistent place ID; verify Oracle's original errors.
3. Attempt deletion or primary key modification of a client with related accounts/employment; existing foreign keys should reject it.
4. Switch back to `Poslodavac` and verify its existing CRUD operations.
5. With the relevant denormalization triggers enabled, verify that source name changes propagate as specified in the database model.
6. Add an account for an existing client, edit it, and delete it while it has no dependent records. Also attempt an invalid status, a closing date before the opening date and a nonexistent owner.
7. Add an unused employment pair for an existing client/employer, leaving the copied employer name empty. Verify that Oracle fills it. Edit its dates and position, then delete it while it has no dependent income records. Attempt a duplicate pair and a nonexistent client/employer.
8. Attempt a direct edit of an employment's copied employer name, then rename its source employer through `Poslodavac`. Verify the original trigger error and, after refresh, the propagated source name. When checking update/delete targeting, keep other rows sharing either JMBG or employer number visible for comparison.
9. Add an income record using an existing employment pair and cash payment, edit its amount or payment method, then delete it while it has no dependents. Try a duplicate ID, a nonexistent employment pair and an invalid flag/payment combination to see database errors.
10. On a record with populated averages/latest income, save an ordinary field change and check that derived values remain unchanged. Then attempt each derived-field edit to demonstrate the existing Oracle protection trigger. Confirm that requests/monthly details prevent deletion or key changes of referenced income records.
11. Add, edit and delete monthly income using the example above. Verify that its three key fields are read-only on edit, that other rows sharing parts of the key stay unchanged, and that the parent view reflects the work of the existing calculation triggers. Also try an invalid month, a duplicate period and a nonexistent income ID.

## Verification

The project owner confirmed the initial connection and employer viewer against Oracle Database `23.26.3.0.0`, using `BP3_NOVI` in `FREEPDB1`.

The table menu, employer and client CRUD operations, transaction/error handling and pagination were checked locally before and after splitting the application into four modules, using real Tkinter widgets, source data fixtures and SQLite adapters for Oracle expressions. The employment extension generalizes key bindings to handle both single and composite primary keys. Existing column definitions and CRUD behavior are preserved. The pagination test includes more than 100,000 client rows and verifies that only 200 are returned to the interface per page. Local tests do not execute Oracle triggers or verify Oracle-specific error codes; live operations must also be confirmed against the existing Oracle instance.

The account extension is checked with the same local setup, including both date fields, account number and owner changes, CHECK/NOT NULL/PK/FK failures, commit/rollback and protected-account deletion. Account SQL and all pre-existing Oracle triggers must also be confirmed against the live database.

The owner confirmed that account CRUD works against the existing Oracle database. Employment checks use the same local setup and cover eight editable fields on insert, read-only JMBG/employer fields on edit, both dates, composite-key targeting, shared client/employer rows, duplicate pairs, foreign keys, rollback and dependent-income deletion failures. A fixture trigger checks the UI's response to a protected-copy error; it does not execute or replace the Oracle employment triggers. Verify their name-copy and propagation behavior using the Oracle demonstration steps above.

The owner also confirmed employment CRUD and its read-only edit keys against Oracle. Income checks use real Tkinter widgets and the local adapter to cover numeric IDs/amounts, nullable cash fields, three payment combinations, composite employment/bank foreign keys, payment constraints, unchanged derived-field omission, changed-field database errors, commit/rollback and dependent-record protection. Fixture guards model the UI-facing rejection of derived-field assignments; Oracle account ownership/checksum checks, insert initialization and calculation procedures still require a live Oracle demonstration.

The owner confirmed income CRUD against Oracle. Monthly-income local checks cover all five fields, editable keys on insert/read-only keys on edit, targeting by the original three-part key, preservation of neighboring rows, nullable/decimal amounts, duplicate/required-key/FK/month-range/numeric errors, cancellation, commit and rollback. The local adapter does not execute the Oracle calculation triggers; confirm their effects using the monthly-income demonstration above.
