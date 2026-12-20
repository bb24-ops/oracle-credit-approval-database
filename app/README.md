# Oracle Application - Tables and CRUD

Python/Tkinter application for the existing Oracle BP3 database. It supports viewing, inserting, updating and deleting employers, clients, current accounts, employment, income, monthly income, loan requests, credit decisions, loan contracts, repayment plans, their installment rows, debt items, debt types, authorized signers, final decision statuses, repayment methods, credit analysts, credit committee chairs, loan types, currencies, banks, places, municipalities, repayment term ranges, loan amount ranges and general loan information profiles. SQL is written explicitly in `tables.py` and executed through `python-oracledb`, without an ORM.

The **Grafovske pretrage** menu also provides parameterized common-employer and indirect-connection searches, plus hybrid loan-request and average-income reports using the existing `graf_klijenata` SQL property graph and relational tables. Each opens its own result window using the same Oracle connection.

The **Analitička obrada > Planirana naplata** entry opens one window with **Mesečno/Godišnje/TOP 3 meseca** options, a shared year input and RSD amounts from the existing `naplata_av` analytic view.

## Source layout

| File | Responsibility |
| --- | --- |
| `main.py` | Creates the main window, starts `DatabaseApp` and enters the event loop. |
| `ui.py` | Login, menus, CRUD forms, navigation, graph/analytics windows and original database errors. |
| `database.py` | Connection handling, CRUD pages/transactions, paginated graph/hybrid queries and monthly/yearly/TOP-3 analytic-view queries. |
| `tables.py` | The `TABLES` dictionary with column definitions and manually written SQL for each supported table or view. |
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
| `ZahtevZaKredit` | Request number, loan type/currency IDs, requested amount, term, grace period, deposit/down-payment percentages, account, income ID, copied JMBG and information profile ID. |
| `Odluka` | Decision number/date, approved amount, term, interest rates, monthly installment, repayment method, request/staff/status/place IDs and copied status name. |
| `UgovorOKreditu` | Contract number, conclusion/repayment/conditional-rate dates, amount, currency, term, rates, decision/place/signer/type IDs and copied signer names. |
| `PlanOtplate` | Plan ID/date, principal amount, number of installments, annuity, rates, validity duration and contract/signer/currency IDs. |
| `StavkaPlana` | Plan ID/period, due date, disbursements, installment/principal/interest, other payments, remaining principal, deposit flow, description and net/discounted cash flow. |
| `StavkaStanjaDuga` | Plan ID, debt item ordinal, amount, debt type ID and copied debt type name. |
| `VrstaDuga` | Debt type ID and source debt type name. |
| `OvlasceniPotpisnik` | Authorized signer ID, first name and surname. |
| `KonacniStatus` | Final decision status ID and source status name. |
| `NacinOtplate` | Repayment method ID and unique method name. |
| `KreditniAnaliticar` | Credit analyst ID, first name and surname. |
| `PredsednikKreditnogOdbora` | Credit committee chair ID, first name and surname. |
| `VrstaKredita` | Loan type ID and unique loan type name. |
| `Valuta` | Currency ID, unique code and currency name. |
| `Banka` | Bank ID, name and unique bank code. |
| `Mesto` | Place ID, name and municipality ID. |
| `Opstina` | Municipality ID and name. |
| `RokOtplate` | Repayment term ID, minimum months and maximum months. |
| `IznosKredita` | Amount range ID, minimum amount and maximum amount. |
| `OpsteInformacije` | Profile ID, user category, rates, loan type/currency/term/amount-range IDs and both copied term bounds. |
| `StavkaPlana_H_Pre` | The same fourteen schedule columns in the ordinary table used before horizontal partitioning. |
| `StavkaPlana_H_Part` | The same fourteen schedule columns in the table range-partitioned by due date. |
| `Klijent_V_Pre` | The complete nine-column client comparison table before vertical partitioning. |
| `Klijent_V_Osnovni` | JMBG, first name and surname in the basic vertical fragment. |
| `Klijent_V_Detalji` | JMBG, parent's name, birth date, sex, street, number and place ID in the detail fragment. |
| `Klijent_V_Pun` | All nine client attributes joined through the existing view; DML uses its INSTEAD OF triggers. |

The application initially displays employers. Switching tables changes the headings, displayed data and SQL statements used by the form. The `Klijent` menu targets the original table. The vertical-partitioning demonstration uses separate data; its basic and detail rows are joined by `Klijent_V_Pun` and are independent of the original clients.

The `TABLES` dictionary contains column labels and manually written SQL statements. It configures the interface and does not generate SQL from entity classes.

## Free input and database validation

All record fields are editable on both insert and update, including primary-key components, copied columns and `StavkaPlana.deoKamate`. Drop-downs are suggestions rather than allowed-value lists. Type directly into them or choose an existing option.

- Choose a named option to submit its underlying ID or employer registration number.
- To enter a reference manually, type its raw ID/MB. Unknown IDs, nonnumeric values, quotes, spaces and empty input are passed to the parameterized SQL without application validation.
- Gender suggests `M` and `Z`; other text and blank input can also be submitted.
- Payment flags suggest `DA`/`NE`, mapped to `1`/`0`. Raw `1`, `0` or any other typed value can also be submitted. Unrecognized values are not normalized.
- Selecting a bank or payment flag changes only that field. The application does not change another flag, select another bank or clear the salary account.
- Account status and employment type remain editable suggestions. Category and installment description also accept custom text.
- If reading a lookup list fails, its original database error is displayed and the form still opens for manual input.

Saving reads the text currently visible in each widget, so a typed value replaces a previous selection. SQL values use bind parameters. The application does not trim, uppercase, truncate, check lengths, require values, verify references, reject key changes or silently replace financial amounts. Dates and numbers are converted by Oracle using the existing `TO_DATE`/`TO_NUMBER` expressions. Empty text is treated as NULL by Oracle.

`deoKamate` is submitted exactly as entered, through `TO_NUMBER(:deoKamate)`, on both INSERT and UPDATE. The previous automatic interest preview and SQL subtraction have been removed. Enter the interest alongside the other schedule amounts; this update adds no new database calculation or consistency constraint.

Existing constraints, triggers and procedures decide whether a submitted operation is valid. Protected copied values remain editable in the form so the database can demonstrate its errors. Unchanged source references and copied values are omitted from UPDATE where the existing configuration requires it; an edited copy is submitted to the database guard. Package flags and copied values are never maintained by the application.

Removing a UI restriction does not create a database restriction. The employment and monthly-income examples previously assumed fixed key values. Their existing triggers do not enforce every such assumption. This application now lets Oracle accept or reject key edits; enforcing key immutability or maintaining all derived values when keys change requires a separate database change. No Oracle schema objects were changed by this update.

## Transactions and original errors

INSERT, UPDATE and DELETE use explicit SQL from `tables.py`. Updates and deletes identify the row using its original key, including every part of a composite key. Successful writes commit, including trigger work. A database error rolls back and displays its original message; the form remains open with the user's visible input so it can be corrected and resubmitted. A stale update reports that no row changed.

Buttons may be temporarily disabled while a database operation is running or when there is no previous/next page. This prevents duplicate UI actions and is independent of field validation. All record inputs remain editable.

The table display fetches 200 rows per page. The menus target the original tables, the horizontal comparison tables and vertical fragments separately; they do not synchronize independent demonstration copies.

## Vertical partitioning and the full client view

`Klijent_V_Pre` is an independent complete comparison table. `Klijent_V_Osnovni` contains JMBG, first name and surname, while `Klijent_V_Detalji` contains the remaining attributes and a foreign key to the basic row. Add a basic row before adding details directly. Direct fragment changes are visible in the joined view when both fragments exist.

`Klijent_V_Pun` reads and modifies the existing joined view. A single INSERT/UPDATE/DELETE is sent to that view; its existing INSTEAD OF triggers maintain both fragments. The application does not write to the fragments manually. JMBG is editable in the form, and the view's database trigger rejects a prohibited JMBG change with its original error. Rollback includes both fragment writes.

The original `Klijent`, the comparison table and the vertical data remain independent. Place and gender suggestions are available in the original, comparison, detail and full-view forms.

## Graph searches

The **Grafovske pretrage** menu uses the existing `graf_klijenata` SQL property graph:

1. **Zajednicki poslodavac:** clients sharing an employer with the entered client.
2. **Posredne veze:** a path through two employers and one intermediary client, excluding final clients that already share an employer directly with the starting client.
3. **Zahtevi posredno povezanih klijenata:** the same indirect path joined to relational loan requests and currencies.
4. **Prosecna primanja povezanih klijenata:** graph connections joined to income/monthly-income rows, counting non-NULL net amounts and calculating their average per income record and shared employer.

These searches include recorded employment relationships, including historical ones. The income report covers available monthly records; it does not require exactly three consecutive months. Each search has its own window, input, results and 200-row pagination, using the shared connection. Input is bound as entered; database errors retain the prior result and entered JMBG. Search windows perform SELECTs without commits or rollbacks.

## Analytic processing

**Analiticka obrada > Planirana naplata** opens one window with **Mesecno**, **Godisnje** and **TOP 3 meseca** modes and a year input. Queries use the existing `naplata_av` analytic view and time hierarchy. Reports show installment counts and sums of annuity, principal and interest. TOP 3 also displays the interest share in the annuity total.

The underlying source covers RSD loans, excludes period zero and selects the latest plan for each contract by preparation date and then plan ID. Amounts in different currencies are not combined. The application does not recreate the analytic objects or calculate a replacement result in Python. The entered year is passed to Oracle's `TO_NUMBER`; a rejected query retains the previous results.

## Manual demonstration

1. In any table, choose a suggested reference, then type another raw ID directly in the same control. Save and verify the stored ID or the original database error.
2. Type a nonexistent or nonnumeric place ID and save. Confirm that Oracle rejects it and that the form retains the typed text. Correct it and save again.
3. Open an employment/monthly-income record and edit key fields. Verify that the UPDATE targets the original key and Oracle determines whether the proposed change is allowed. Use isolated test rows when demonstrating such changes.
4. In `PodatakOPrimanju`, choose a bank and check that flags and the salary account stay unchanged. Submit an inconsistent combination and demonstrate the existing database CHECK/trigger error.
5. In `StavkaPlana`, enter interest explicitly and change the annuity or principal. Interest must remain as typed. Try nonnumeric interest to demonstrate Oracle's conversion error and rollback.
6. Attempt to edit a protected copied name or derived income value without changing its source reference. Show the original database guard error; change the source data to demonstrate the trigger-maintained value instead.
7. Add/edit/delete a client through `Klijent_V_Pun`, verifying both fragments and rollback when the second write fails.
8. Run the graph/hybrid reports and each planned-collection mode from their menus.

## Local verification

The current free-input suite uses real Tkinter widgets and local SQL fixtures. It covers every field in all 32 table/view forms on insert and edit, arbitrary typed strings, original-key bindings, retained error input, named selection followed by manual IDs, payment-field independence, explicit interest input, and manual entry when lookups fail. The accompanying CRUD/graph/analytics regression checks continue to run.

These tests simulate selected Oracle trigger-facing behavior and do not connect to the live Oracle instance. Confirm native constraints, trigger/procedure execution, graph queries, analytic views and partition routing with the existing BP3_NOVI database. The app still uses the same four modules and adds no dependencies or SQL migration.
