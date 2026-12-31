# Oracle Application - Tables and CRUD

Python/Tkinter application for the existing Oracle BP3 database. It supports viewing, inserting, updating and deleting employers, clients, current accounts, employment, income, monthly income, loan requests, credit decisions, loan contracts, repayment plans, their installment rows, debt items, debt types, authorized signers, final decision statuses, repayment methods, credit analysts, credit committee chairs, loan types, currencies, banks, places, municipalities, repayment term ranges, loan amount ranges and general loan information profiles. CRUD SQL is written explicitly in the individual `table_definitions/` modules, registered in `tables.py`, and executed through `python-oracledb`, without an ORM.

The **Grafovske pretrage** menu also provides parameterized common-employer and indirect-connection searches, plus hybrid loan-request and average-income reports using the existing `graf_klijenata` SQL property graph and relational tables. Each opens its own result window using the same Oracle connection.

The **Analitička obrada > Planirana naplata** entry opens one window with **Mesečno/Godišnje/TOP 3 meseca** options, a shared year input and RSD amounts from the existing `naplata_av` analytic view.

The **Procedure > Osveži proseke primanja** entry calls the existing `osvezi_proseke_primanja` procedure for a manually entered income ID and displays its stored gross/net averages.

The **Procedure > Osveži poslednje primanje** entry calls `osvezi_poslednje_primanje` for a manually entered income ID and displays its stored latest net amount. Both procedure windows are independent and share the same connection.

## Source layout

| File | Responsibility |
| --- | --- |
| `main.py` | Creates the main window, starts `DatabaseApp` and enters the event loop. |
| `ui.py` | Login, menus, CRUD forms, navigation, graph/analytics windows and original database errors. |
| `database.py` | Connection handling, CRUD pages/transactions, paginated graph/hybrid queries and monthly/yearly/TOP-3 analytic-view queries. |
| `tables.py` | The short `TABLES` registry: imports definitions and preserves the order of the table menu. |
| `table_definitions/<table>.py` | One table/view per file: the `CONFIG` dictionary with its title, columns, keys and explicit CRUD SQL. |
| `forms/poslodavac_form.py` | Employer add/edit window: field labels, entries, editable place dropdown and its selection callbacks. |
| `forms/klijent_form.py` | Client add/edit window: field labels, entries, editable place and M/Z gender dropdowns and their callbacks. |
| `forms/tekuci_racun_form.py` | Current-account add/edit window: labels, editable status suggestions and manual owner JMBG entry. |
| `forms/zaposlenje_form.py` | Employment add/edit window: labels, employer-name/MB mapping, editable employment types and manual client JMBG. |
| `forms/podatak_o_primanju_form.py` | Income add/edit window: labels, bank/employer dropdowns, DA/NE mapping and manual JMBG and amounts. |
| `forms/mesecno_primanje_form.py` | Monthly-income add/edit window: five manual fields, form labels and the original three-part record key. |
| `forms/zahtev_za_kredit_form.py` | Loan-request add/edit window: labels, loan-type/currency/profile dropdowns, manual identity fields and ID mapping. |
| `CODE_GUIDE.md` | A Serbian guide to finding the table definitions, labels and SQL, with examples for a project demonstration. |
| `check_connection.py` | Independent command-line connection check from the first development step. |

The entry modules and the `table_definitions` and `forms` packages must remain together in the `app` directory. The UI requests database operations and displays their results; database helpers do not create windows or dialogs. On a write error, the UI requests rollback through the database module and displays the original message.

### Refactoring step 1: table definitions

All 32 table/view definitions have been moved into separate modules without changing their SQL strings, configuration values or menu order. For example, `table_definitions/poslodavac.py` contains the employer columns and CRUD statements, while `table_definitions/klijent.py` contains the client definition. `tables.py` imports the dictionaries and exposes the same `TABLES` interface as before. These dictionaries describe explicit SQL operations; they are not ORM entity models.

The first step changed only table-definition organization and documentation. Existing database objects, dependencies and the application launch command remain the same.

### Refactoring step 2: employer form

The employer add/edit form is `PoslodavacForm` in `forms/poslodavac_form.py`. `DatabaseApp.open_record_form()` routes `Poslodavac` to this class. Form labels are in the new file's `FIELD_LABELS` dictionary, separately from the main table headings in `table_definitions/poslodavac.py`. `create_place_combobox()` builds the editable place dropdown, while `select_place()` and `update_place_label()` map labels to IDs and keep the display synchronized.

The form supplies its values/widgets and original key to the existing shared `DatabaseApp.save_record()` method. SQL selection, transactions, errors and refresh behavior remain in that shared path. The form adds no input validation, keeps manual IDs and empty input available, and remains usable when place lookup fails. This step does not change SQL, table definitions, database objects or dependencies.

### Refactoring step 3: client form

`KlijentForm` in `forms/klijent_form.py` now owns the client add/edit window. Its `FIELD_LABELS` dictionary contains the nine form labels; the main table headings and CRUD SQL remain in `table_definitions/klijent.py`. `create_place_combobox()` provides place suggestions and ID mapping. `create_gender_combobox()` offers an empty value, `M` and `Z`. Both dropdowns remain editable and pass arbitrary manual input to the existing database path.

The form uses the same shared save method, original-key handling, error display, commit/rollback and refresh behavior as the employer form. Place lookup errors still allow manual entry. Vertical client fragments/views remain in their existing code. No SQL, database objects, dependencies or employer-form code changed in this step.

### Refactoring step 4: current-account form

`TekuciRacunForm` in `forms/tekuci_racun_form.py` now owns current-account add/edit UI. Form labels live in `FIELD_LABELS`. `STATUS_OPTIONS` and `create_status_combobox()` provide the editable suggestions `AKTIVAN`, `BLOKIRAN`, `ZATVOREN`, plus an empty value. Owner JMBG remains an ordinary text entry; opening the form does not load a list of clients or execute lookup queries.

Saving still delegates to `DatabaseApp.save_record()` with the original account-number key. Status/date/owner checks remain in Oracle, with no automatic date changes or frontend validation. `ui.py` dispatches the three extracted forms to their classes; all other forms and existing report windows retain their code. Existing SQL, database objects, dependencies and employer/client form modules are unchanged.

### Refactoring step 5: employment form

`ZaposlenjeForm` in `forms/zaposlenje_form.py` now owns employment add/edit UI. Its eight form labels are in `FIELD_LABELS`. `create_employer_combobox()` loads employer suggestions with names and registration numbers; `select_employer()` and `update_employer_label()` map those labels to MB values. `EMPLOYMENT_TYPE_OPTIONS` and `create_employment_type_combobox()` define the employment-type suggestions. Client JMBG remains a manual text entry.

Both dropdowns remain editable, including when employer lookup fails. Saving delegates to the existing shared method with the original two-part employment key. The copied employer name is passed to the same database code without adding frontend validation or automatic copying. The income form retains its own existing employer lookup. SQL, database objects, dependencies, other extracted forms and report windows are unchanged.

### Refactoring step 6: income form

`PodatakOPrimanjuForm` in `forms/podatak_o_primanju_form.py` now owns all eleven income-form fields. `FIELD_LABELS` contains their labels. Separate methods build the employer, bank and payment-flag dropdowns; `FLAG_LABELS` maps database values `0`/`1` to `NE`/`DA`. All inputs remain editable. Choosing a bank or a payment flag changes only that field, with no automatic bank, account or payment changes. Manual JMBG, raw IDs/codes and unknown values continue to reach the database.

The form delegates saving to `DatabaseApp.save_record()`, retaining original-key handling, unchanged derived-column omission, database errors, rollback and retry. All three stored derived amounts remain editable so their existing database guards can be demonstrated. Lookup failures keep manual entry available. The six old employer/bank/flag callbacks and the income-specific widget branches have been removed from `ui.py`; the other forms, reports, explicit SQL, database objects and dependencies are unchanged.

### Refactoring step 7: monthly-income form

`MesecnoPrimanjeForm` in `forms/mesecno_primanje_form.py` owns monthly-income add/edit UI. Its `FIELD_LABELS` dictionary contains labels for the income ID, year, month, gross amount and net amount. All five fields remain editable text entries. Opening the form performs no lookups or database queries.

Saving delegates to `DatabaseApp.save_record()` with all three original key values. Existing explicit SQL handles numeric conversion, and the database continues to enforce constraints and execute its income-maintenance triggers. Empty amounts, errors, rollback/retry, deletion and the other forms retain their existing behavior. This step changes only the form module, its dispatch and documentation.

### Refactoring step 8: loan-request form

`ZahtevZaKreditForm` in `forms/zahtev_za_kredit_form.py` owns all twelve request-form fields. `FIELD_LABELS` contains their labels. `create_lookup_combobox()` builds editable suggestions for loan type, currency and general-information profile. `select_lookup()` maps a selected label to its ID, while `update_lookup_label()` displays the corresponding label for an existing ID. Account number, income ID and JMBG remain manual entries, and choosing a lookup changes only that field.

Saving uses the existing shared method, original request key and explicit SQL. Unchanged account/JMBG columns are omitted from UPDATE as before, allowing the existing database logic to handle account-owner copying and direct-copy protection. Lookup failures retain manual entry; unknown values and database errors follow the same rollback/retry path. The two old request-lookup callbacks and the request-specific widget branches have moved out of `ui.py`. Other forms, reports, dependencies and database objects retain their code.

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

## Horizontal partition search

Open **Tabele > StavkaPlana_H_Part** and click **Pretraga particija**. The separate search window lists the table's actual partitions from `USER_TAB_PARTITIONS`. Choose a partition, optionally enter a plan ID and period, then click **Pretraži**. Blank ID/period inputs include all matching rows in the selected partition. The partition choice remains editable, and **Osveži particije** reloads its suggestions without changing the current input or results.

Both the count and data queries read the named Oracle partition using `StavkaPlana_H_Part PARTITION ("partition_name")`. They do not infer membership from a date filter. The result includes a **Particija** column identifying that source and all installment columns. Plan ID, period and paging values use bind parameters; numeric conversion and invalid-partition errors come from Oracle. The exact partition identifier is safely quoted with embedded quotation marks escaped, since an SQL identifier cannot be passed as a value bind. No Python field validation, normalization, ORM or new database object is introduced.

The window is read-only, uses 200-row pages and keeps the last successful filters/results when a query fails. Its original database error and pending input remain visible. **Osveži rezultate** or F5 reloads the last successful search; a new **Pretraži** applies the current inputs. Closing the search leaves the shared connection and CRUD screen open. Reopening an existing window focuses it without rerunning the search. If reading the partition list fails, the original error is shown and a manually typed exact partition name can still be searched.

`StavkaPlana_H_Part` and partition-search results sort by the actual due date, then plan ID and period. `StavkaPlana_H_Pre` retains its previous order by plan ID and period. The normal table screen remains responsible for insert/update/delete.

## Vertical partitioning and the full client view

`Klijent_V_Pre` is an independent complete comparison table. `Klijent_V_Osnovni` contains JMBG, first name and surname, while `Klijent_V_Detalji` contains the remaining attributes and a foreign key to the basic row. Add a basic row before adding details directly. Direct fragment changes are visible in the joined view when both fragments exist.

`Klijent_V_Pun` reads and modifies the existing joined view. A single INSERT/UPDATE/DELETE is sent to that view; its existing INSTEAD OF triggers maintain both fragments. The application does not write to the fragments manually. JMBG is editable in the form, and the view's database trigger rejects a prohibited JMBG change with its original error. Rollback includes both fragment writes.

The original `Klijent`, the comparison table and the vertical data remain independent. Place and gender suggestions are available in the original, comparison, detail and full-view forms.

## Procedure: refresh income averages

Choose **Procedure > Osveži proseke primanja**, enter an existing `idPodatkaOPrimanju`, then click **Pokreni** or press Enter in the input field. Input remains unrestricted: empty, nonnumeric and nonexistent IDs are sent to Oracle, which returns its original error. No category, monthly-row count or amount is validated in Python.

The database helper executes `BEGIN osvezi_proseke_primanja(TO_NUMBER(:idPodatkaOPrimanju)); END;` using a bind parameter. It reads the two stored averages and commits before displaying success. If calling the procedure, reading its result or committing fails, the window requests rollback and shows the original database message. Its input and any previous successful result remain visible, with separate result/status labels indicating which result is shown.

The existing procedure controls the calculation: exactly three complete, consecutive months produce the gross/net averages; otherwise the stored values and display are NULL. Python does not reproduce the calculation or set package flags. This update creates no database objects and adds no dependencies. The procedure from script 44 must already exist in the connected schema.

Reopening the menu focuses the same window without rerunning the procedure. Closing it leaves the shared Oracle connection and other windows open; reopening creates a fresh input/result window. Refresh the main income table with **Osveži** or F5 to reload its values after a successful procedure call.

## Procedure: refresh latest net income

Choose **Procedure > Osveži poslednje primanje**, enter an `idPodatkaOPrimanju`, then click **Pokreni** or press Enter. The application calls `BEGIN osvezi_poslednje_primanje(TO_NUMBER(:idPodatkaOPrimanju)); END;` with the input bound unchanged, reads `poslednjiNetoIznos` and commits before displaying success. Calling, result-reading or commit errors trigger rollback and preserve the typed ID and previous successful result while displaying the original database message.

The existing procedure selects the latest recorded year/month, rather than the largest net amount. No monthly records produces NULL; a NULL net amount in the newest record also remains NULL instead of falling back to an older amount. Python does not search monthly records, calculate a replacement result, modify averages or set package flags. The existing procedure from script 48 must already be present; no new Oracle objects are created.

Each procedure has its own singleton window with separate input and results. Opening a menu entry does not run it automatically. Closing/reopening one procedure does not close the connection or change the other procedure's window. Refresh the main income table to reload its stored values after a call.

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

The monthly mode also shows a line chart below the table, built with the existing Tkinter Canvas and no additional dependency. It draws the exact `ukupno_anuiteta` values returned for that successful monthly query; rendering and resizing do not send another SQL statement. The x-axis contains calendar months 01–12 and the y-axis shows RSD, including zero. Missing/NULL months leave gaps rather than invented zero values. Hover over a point to see its full amount; clicking it selects the corresponding table row, and selecting a row highlights its point. Drag the divider to resize the table and chart areas.

Changing the year or refreshing updates the table and chart together after a successful query. Empty results clear the chart; a database error retains the previous table, chart and applied year while showing the original error. Annual and TOP 3 modes continue to display their existing tables; the monthly chart is shown again when a monthly query succeeds. No database objects, financial calculations or existing SQL queries are changed by this presentation feature.

## Manual demonstration

1. In any table, choose a suggested reference, then type another raw ID directly in the same control. Save and verify the stored ID or the original database error.
2. Type a nonexistent or nonnumeric place ID and save. Confirm that Oracle rejects it and that the form retains the typed text. Correct it and save again.
3. Open an employment/monthly-income record and edit key fields. Verify that the UPDATE targets the original key and Oracle determines whether the proposed change is allowed. Use isolated test rows when demonstrating such changes.
4. In `PodatakOPrimanju`, choose a bank and check that flags and the salary account stay unchanged. Submit an inconsistent combination and demonstrate the existing database CHECK/trigger error.
5. In `StavkaPlana`, enter interest explicitly and change the annuity or principal. Interest must remain as typed. Try nonnumeric interest to demonstrate Oracle's conversion error and rollback.
6. Attempt to edit a protected copied name or derived income value without changing its source reference. Show the original database guard error; change the source data to demonstrate the trigger-maintained value instead.
7. Add/edit/delete a client through `Klijent_V_Pun`, verifying both fragments and rollback when the second write fails.
8. Run the graph/hybrid reports and each planned-collection mode from their menus.
9. Run **Procedure > Osveži proseke primanja** for an income record with three complete consecutive months, then verify the displayed/stored averages. Repeat with an incomplete set to show NULL, and with an empty/nonnumeric/nonexistent ID to show the original error and retained input. The successful call saves its changes; no SQL script needs rerunning.
10. Run **Procedure > Osveži poslednje primanje** for a record whose newest monthly net amount is smaller than an older one and verify that the newest amount is used. Test no monthly rows and a NULL newest amount. Check empty/nonnumeric/nonexistent IDs, retained input/results after failure, and independence from the averages window.
11. Add a temporary row to `StavkaPlana_H_Part` with plan ID `500001`, period `9991`, due date `15.06.2027`, zero financial amounts and a test description. Open **Pretraga particija**, choose `P_2027`, enter `500001` and `9991`, and verify that the row is returned. Search another existing partition with the same key and verify that it is absent. Remove the temporary row through the normal CRUD screen after the demonstration. All these actions can be performed in the application.
12. In **Analiticka obrada > Planirana naplata**, show monthly results for 2027 and compare chart points with the table's annuity totals. Hover for the full amount and click to select its row. Change the year or refresh, adjust the divider, and verify consistent results when switching monthly/annual/TOP 3 modes. An empty year clears the chart; an invalid year retains the previous successful table and chart alongside the original database error.

## Index analysis: installment due dates

Choose **Analiza indeksa > StavkaPlana — datum dospeća**. Enter a date range in `DD.MM.YYYY` format; the default covers January 2027 (`01.01.2027` inclusive to `01.02.2027` exclusive). Select **1. Puno čitanje tabele**, then **Izmeri 500 ponavljanja**. Select **2. Korišćenje indeksa** and repeat for the same range. Each call displays its estimated `DBMS_XPLAN` plan and runs five warm-ups followed by 500 timed COUNT executions in one PL/SQL call. Both measurements remain in the table: repetitions, last COUNT result, checksum of the 500 results, total milliseconds and average milliseconds per query. The SQL and date predicates are identical apart from the requested access hint. No individual queries or result rendering are timed in Python.

This is a controlled comparison of two access paths while the existing index remains in place, rather than an automatic before/after schema migration. `FULL(s)` requests a full table scan; `INDEX_ASC(s IX_STAVKA_DOSPECE)` requests the existing index. Both variants use `NO_PARALLEL(s)` and `NO_RESULT_CACHE`. The helper checks the estimated `PLAN_TABLE` operations before timing: full access must contain `TABLE ACCESS FULL STAVKAPLANA`; indexed access must contain an `INDEX RANGE SCAN` of `IX_STAVKA_DOSPECE` and no full scan of that table. If the hint is ignored or the index is unavailable, the actual estimated plan is displayed with an explanation and that measurement is not run. These checks concern EXPLAIN's estimated plan, not captured runtime cursor statistics. [Oracle hint reference](https://docs.oracle.com/en/database/oracle/oracle-database/21/sqlrf/Comments.html).

Click a measurement row or switch the access option to revisit its saved SQL/plan without executing another query. **Prikaži plan** runs only EXPLAIN and clears the selected variant's old timing, retaining the other variant. A successful analysis for a different date range starts a new comparison; failures retain all previous results. The time ratio is shown only when both measurements have equal counts/checksums and positive recorded durations. Different counts require rerunning both tests; zero durations do not produce a misleading speed ratio. The screen inspects index metadata but does not create, drop, hide or rebuild indexes, change installment data, or gather statistics.

Dates are bound as entered to Oracle `TO_DATE`; Python adds no date or range validation. SQL date literals are constructed only from the dates returned by Oracle so the estimated plan and measured query use the same concrete bounds. Each EXPLAIN has a unique statement ID. A savepoint and scoped rollback remove its temporary `PLAN_TABLE` rows without committing or rolling back earlier work on the shared connection. Original database errors preserve the previous plan, timing result and entered dates.

Plan Cost and Time are optimizer estimates. Timing uses `DBMS_UTILITY.GET_TIME`, with 10 ms resolution; zero means below that resolution. Five warm-ups make this a repeated execution experiment, not a cold-cache benchmark. Cache state, server load and repeated execution can affect the measured result, so a lower estimated Cost alone is not proof of a particular time reduction. [Oracle execution-plan documentation](https://docs.oracle.com/en/database/oracle/oracle-database/19/tgsql/generating-and-displaying-execution-plans.html), [Oracle timer documentation](https://docs.oracle.com/en/database/oracle/oracle-database/19/arpls/DBMS_UTILITY.html).

## Local verification

The current free-input suite uses real Tkinter widgets and local SQL fixtures. It covers every field in all 32 table/view forms on insert and edit, arbitrary typed strings, original-key bindings, retained error input, named selection followed by manual IDs, payment-field independence, explicit interest input, and manual entry when lookups fail. The accompanying CRUD/graph/analytics regression checks continue to run.

These tests simulate selected Oracle trigger-facing behavior and do not connect to the live Oracle instance. Confirm native constraints, trigger/procedure execution, graph queries, analytic views and partition routing with the existing BP3_NOVI database. This update adds no dependencies or SQL migration.

The combined two-procedure/free-input/report suite passes 154 local checks. Procedure checks cover both real menu/windows, raw bound IDs, stored-result display, original errors and retained input, NULL results, commit/read failures with rollback, repeat calls, singleton/reopen behavior and independence from each other and the main table state. The latest-income checks include crossing a year boundary, an older larger amount, a NULL newest amount and no monthly rows. Test-only adapters simulate the procedures; native Oracle PL/SQL execution must still be verified in the running application.

The extended partition-search suite passes 162 local checks, including those 154 checks. New cases cover the contextual button and actual metadata query, bound composite-key filters, the explicit `PARTITION` source clause, different results for the same key in different partitions, optional filters, stable date ordering and pagination, escaped identifiers, original database errors, retained results, metadata failure/manual entry, read-only transactions and independent window lifecycle. A local fixture maps rows to named partitions. Native Oracle partition routing and grammar must still be verified through the running application's search; the local checks are not performance measurements.

The chart extension passes 170 local checks, including those 162 checks. New cases verify that plotted values match the successful query, month spacing and missing/NULL gaps, hover amounts and table selection, resizing without queries, retained chart/table state after database errors, mode switching, empty/zero/negative/single-point results, refresh and window lifecycle. Native Tk layout was also checked with the chart visible and after switching report modes. Analytic-view results are supplied by a local fixture; native Oracle analytic objects are not executed by these checks.

The index-comparison extension passes 185 local checks, including those 170 checks. It verifies both requested access paths, preservation of both measurements, saved-plan switching, period changes, ignored hints and missing/invisible indexes, matching counts, ratio safeguards, date boundaries, raw invalid input, OUT-bind display, checksums, temporary-plan cleanup, preservation of earlier uncommitted work, original errors and retained results, and window lifecycle. Native Tk widgets and local SQL/savepoints are exercised; Oracle EXPLAIN, PL/SQL timing and OUT binds use test-only fixtures. Native Oracle plans and actual performance must be verified against the existing BP3_NOVI connection in the running application.

At step 1, the table-definition refactor was verified with 189 local checks, including those 185 checks. All 32 dictionaries and SQL strings were compared with the pre-refactor version, along with menu order and the unchanged UI/database/entry-point files. A native Tk check temporarily changed a label/title in one table definition and verified the visible table heading, form label and title without changing SQL or database contents. Employer form labels have since moved to their own form module at step 2.

The employer-form suite passes 192 local checks, including the existing 185 CRUD/report/index checks. New checks exercise the dedicated form class, its labels and editable dropdown, named and manual place entry, prefill, original-key updates, commit/refresh, rollback with original errors and retained input, retry, cancellation, lookup failure, and delegation to the shared save method. They also verify that the other forms, report classes, SQL definitions and database code are unchanged. These are native Tk widgets and local SQL fixtures; native Oracle behavior is still checked in the running application.

The client-form suite passes 200 local checks, including the 192 checks above. It covers all nine fields, place and M/Z dropdowns, free input, prefill and variable synchronization, original JMBG updates, insert/edit/delete, rollback and retry, lookup failure, local label changes, shared-save delegation and independence from the employer and vertical client forms. Native Tk widgets and SQL fixtures are used; no live Oracle connection is opened. The mapped client form was also checked at its normal and minimum widths.

The current-account form suite passes 208 local checks, including the 200 checks above. New checks cover its five fields, three editable status suggestions, manual JMBG with leading zeroes, no lookups on opening, prefill, changed account-number keys, all three statuses, closing-date and owner-FK errors, rollback/retry, retained input, unrestricted raw values, shared-save delegation, labels and independence from existing forms. Native Tk widgets and SQL fixtures are used; native Oracle constraints/triggers are not executed by these local tests. The mapped form was checked at normal and minimum widths.

The employment-form suite passes 217 local checks, including the 208 checks above. New cases cover all eight fields, distinct employer choices with duplicate names, MB values with leading zeroes, employment types, prefill and synchronization, manual inputs, both original-key bindings, copy/FK error rollback and retry, failed lookups, shared-save delegation, independent form labels and the existing income dropdown. The real Tk form was checked at its normal and minimum widths. These checks use local SQL fixtures and do not connect to Oracle or modify live data.

The current income-form suite passes 227 local checks, including the preceding 217 behavior checks. The structural comparisons explicitly allow only the six callbacks moved out of `DatabaseApp` and compare all other methods. New checks cover the eleven labels, editable dropdowns, lookup order, DA/NE and raw numeric codes, original-key updates, unchanged derived-column omission and all three database guards, independent payment choices, FK/CHECK errors, rollback/retry, raw input, failed lookups, shared saving, form independence and deletion. Native Tk layout was checked at normal and minimum widths. These are local SQL fixtures; no live Oracle connection is opened and no live data is changed.

The current monthly-income form suite passes 235 local checks, including the preceding 227 checks. New cases cover all five manual fields, no lookups on opening, decimal amounts, prefill, the original three-part key, unchanged peer rows, NULL/empty amount round trips, duplicate/FK/month-range/numeric errors, raw input, rollback and retry after commit failure, shared saving, local labels, deletion and independence from the income form. Native Tk layout was checked at normal and minimum widths. The fixtures do not execute native Oracle triggers or connect to the live database; all SQL definitions and database code remain byte-for-byte unchanged.

The current request-form suite passes 244 local checks, including the preceding 235 behavior checks. Structural comparisons allow exactly the two callbacks moved into the request form and verify all other methods. New cases cover twelve labels, editable lookup choices, manual identity fields, query order, native layout, ID mapping, original-key updates, unchanged optional columns, owner-copy/guard simulations, FK failures, raw inputs, failed catalogs, duplicate descriptions, shared saving, deletion and the existing decision form. Tests use real Tk widgets and local SQL fixtures; no live Oracle connection is opened. SQL strings, database helpers and other form modules remain byte-for-byte unchanged.
