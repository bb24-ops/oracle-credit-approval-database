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

## Employer place selection

Choose **Tabele > Poslodavac** and open **Dodaj** or **Izmeni**. The form's **Mesto** field is a readonly drop-down populated from `Mesto`, ordered by place name and ID. Options display `nazivMesta (ID: idMesta)`, so employees can choose by name and distinguish places with identical names. Editing preselects the employer's current place.

The visible label is separate from the raw `idMesta` form variable. Selecting an option updates that ID, and the existing parameterized INSERT/UPDATE sends the ID to Oracle. Names are not written into `Poslodavac`. The blank option remains available and is passed as an empty value; Oracle's existing required-field constraint handles it. A place removed after the list was loaded is handled by the existing foreign key and normal error/rollback flow.

The list reloads whenever an employer form opens. A lookup read error displays the original database message before opening a partial form. Reopen the form to see later place additions or renames. The direct SELECT helper and place-selector callbacks are shared with the client form. No schema objects, write SQL or dependencies are changed.

## Client place and gender selection

Choose **Tabele > Klijent** and open **Dodaj** or **Izmeni**. **Mesto** uses the same named-place drop-down as the employer form, including IDs to distinguish duplicate names. **Pol** displays **M** or **Z** and sends that same existing code to Oracle. Editing preselects both current values; a new form starts with empty selections.

The visible labels have separate raw form variables, so existing bound INSERT/UPDATE statements still receive `idMesta` and the gender code. The form preserves the original JMBG for update targeting. Cancelling does not write either selection. Place options reload whenever the form opens, and lookup errors display the original database message before creating a partial form.

An empty place selection is submitted to Oracle, which enforces the existing NOT NULL/foreign-key rules. Gender remains optional: choosing the blank option sends an empty value, stored as NULL. The schema does not define a gender CHECK constraint; the new options represent the M/Z codes in the existing data. A different value already stored in a row remains visible and is preserved unless the user selects another option. No automatic normalization or new database restriction is introduced.

On a failed write, the normal rollback/error flow preserves both selected labels and raw values. The original client table uses these selectors; the separate vertical-partition demonstration tables/views keep their existing forms.

## Current accounts

Choose **Tabele > TekuciRacun**. The account number, opening/closing dates and owner's JMBG remain text-entry fields. **Status računa** is a readonly drop-down with `AKTIVAN`, `BLOKIRAN` and `ZATVOREN`, plus a blank selection. Editing preselects the stored status. The owner's JMBG is entered manually; no client list is loaded. Both date fields are labelled with the `DD.MM.YYYY` format. No additional business-rule checks are introduced.

Choose `AKTIVAN`, `BLOKIRAN` or `ZATVOREN` according to the existing database constraints. The selected text is sent as the existing bound `statusRacuna` value. For an active or blocked account, leave the closing date empty. For a closed account, enter a closing date on or after the opening date and choose `ZATVOREN` in the same form. These rules are enforced by Oracle; an invalid combination is sent to the database and its original error is displayed. The application does not automatically add or clear the closing date.

The form explicitly submits opening date and status. Leaving a required field empty submits NULL rather than omitting that column, so Oracle's NOT NULL rule applies; the column's default is not substituted by the application.

The owner's JMBG must reference an existing `Klijent`. Existing foreign keys and account-related triggers may reject changes or deletion of an account used for a loan request or salary payment. The application displays those errors and does not update related tables itself.

## Employment records

Choose **Tabele > Zaposlenje**. The display and form include all eight columns of the denormalized table. Dates use `DD.MM.YYYY`; an empty end date represents NULL. The form has a named-employer selector and a drop-down for employment type.

An employment record is identified by the pair `(JMBG, mbPoslodavca)`. Updates and deletes send both original key values to the WHERE clause, and the delete confirmation displays both. Changing one employment must not affect another employment of the same client or another client of the same employer.

Enter an existing JMBG manually and choose **Poslodavac** by name. The list is loaded from `Poslodavac`, ordered by name and registration number, with labels `naziv (MB: mbPoslodavca)`. Including MB distinguishes identical names and preserves leading zeroes. The visible label is separate from the raw MB variable; the existing INSERT receives the selected MB as a bind value. No client list is loaded.

**Vrsta radnog odnosa** offers `Na neodredjeno` and `Na odredjeno`, matching the existing seed values, plus a blank selection. The selected text is sent unchanged. A blank value remains NULL, and a different value already stored in an existing row is displayed and preserved until the user selects another option. This selector adds no database CHECK constraint or automatic end-date calculation.

With the original employment triggers enabled, `nazivPoslodavca` may be left empty on insert: Oracle copies the employer name from `Poslodavac`. The application does not fill that copy when an employer is selected. The field remains available for demonstrating that the insert trigger replaces an incorrect name and that the update trigger rejects direct changes to the stored copy. Change the source name through **Tabele > Poslodavac**, then refresh employment records to see the trigger's propagation.

Oracle's composite foreign key from `PodatakOPrimanju` can prevent deletion of a referenced employment. A rejected operation rolls back and displays the database message. The application sends no manual cascade statements and changes no database triggers.

When adding an employment record, JMBG is typed and MB is chosen through the employer selector. When editing one, JMBG remains a readonly text field and the preselected employer combo is disabled, so neither part of the composite key can be changed through the form. Employment type and the other non-key fields remain editable. This follows the original denormalization example, which assumes the employment pair stays fixed. Record a different client/employer relationship with a new employment record. These UI settings add no database-side restriction on direct SQL updates.

Employer options reload whenever the employment form opens. Lookup failures display the original database message before creating a partial form. Empty or stale selections are submitted through the normal SQL/error flow, where Oracle enforces required keys and foreign keys. Failed writes retain the selected employer and employment type and roll back as before.

## Income records

Choose **Tabele > PodatakOPrimanju**. All eleven columns of the final table are displayed and available in the form. This includes `prosecnaBrutoZarada`, `prosecnaNetoZarada` and `poslednjiNetoIznos`, added by the existing optimization scripts. The income ID identifies the row; the pair `(JMBG, mbPoslodavca)` must reference one existing employment record.

Choose **Banka** and **Poslodavac** from named drop-down lists. Bank labels include the bank ID and employer labels include MB to distinguish identical names. Existing IDs remain the SQL bind values. JMBG and the salary account number stay manual text inputs; the application does not load a client list or choose an account on the client's behalf.

The **Račun u Raiffeisen banci** and **Isplata gotovine** fields display `DA/NE`, mapped to the stored `1/0` values:

| Payment method | `racunURaiffeisen` | `isplataGotovine` | Bank and account |
| --- | --- | --- | --- |
| Cash | NE (`0`) | DA (`1`) | No bank or salary account. |
| Raiffeisen account | DA (`1`) | NE (`0`) | Bank ID `1` and an existing account belonging to the specified client. |
| Another bank | NE (`0`) | NE (`0`) | The corresponding bank and its account number. Existing Oracle triggers check the 18-digit format, bank prefix and checksum. |

Selecting a bank sets the Raiffeisen flag to DA for ID `1` and NE for any other bank, and sets cash payment to NE. ID `1` follows the existing CHECK constraint, so bank renaming does not affect that rule. Selecting **Isplata gotovine = DA** clears bank and salary account and sets the Raiffeisen flag to NE. Selecting **Račun u Raiffeisen banci = DA** chooses bank `1` and cash NE. Selecting that flag's NE option while bank `1` is selected clears the bank choice; the user can then choose another bank or cash. Changing banks keeps the typed account number available for manual correction; choosing cash clears it visibly.

These linked changes run only on explicit combo selections. Opening an existing record preselects its stored bank, employer and flags without recalculating them. Raw-value traces update labels without triggering further linked changes. Blank flags are submitted as NULL, and other invalid combinations still reach the existing Oracle constraints. No pre-save business validator, new constraint or trigger is introduced. A lookup read error displays the original message before opening a partial form; catalogs reload on each form opening.

For a first test, use an unused numeric income ID, enter an amount and an existing client's JMBG, choose that client's employer, select cash DA, and leave the three derived fields empty. The form submits numeric flag codes explicitly; empty fields do not invoke column defaults. Numeric values are converted by Oracle with `TO_NUMBER`. Account numbers and JMBG are bound as text to preserve leading zeroes. Cancel leaves the stored row unchanged; a rejected save preserves the visible choices and entered values.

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

## Loan requests

Choose **Tabele > ZahtevZaKredit**. The form includes all twelve columns of the final table, using `idVrsteKredita` and `idValute` rather than the removed text attributes. `idInformacija` links the request to an existing `OpsteInformacije` profile. Request numbers, IDs, amounts, months and percentages are converted with `TO_NUMBER`; the account number and JMBG remain text.

**Vrsta kredita**, **Valuta** and **Opšte informacije** are readonly drop-downs populated from their existing tables. Loan types display a name, currencies display code and name, and information profiles display `kategorijaKorisnika`. Every option also includes its ID to distinguish identical descriptions. The account number, JMBG and income ID remain manual text-entry fields; no client or income list is loaded. The form is wider to accommodate the profile descriptions.

The visible labels are separate from the three raw ID variables. Selection events update only the chosen ID and the existing INSERT/UPDATE still receives bound IDs. Editing preselects the stored options. Selecting a profile does not automatically overwrite another request field or add profile-matching validation. Catalogs reload whenever the request form opens; a read failure displays the original error before creating a partial form.

For a first live test, choose an unused request number, an existing account and an income record belonging to that account's owner. The income record must not already be used by another request. In the original seed data, choose **Gotovinski kredit (ID: 1)**, **RSD (ID: 1)** and the standard illustrative information profile **(ID: 1)**, then enter an example amount and term. Grace/deposit/down-payment fields can be `0` for the basic example. Leave JMBG empty so the existing insert trigger copies the account owner's JMBG. Blank required choices are sent as NULL and do not invoke column defaults.

All request fields remain editable so the original database rules can be demonstrated. For UPDATE, unchanged `brojRacuna` and `JMBG` are omitted, using fixed optional SQL assignment fragments. This matters because the existing JMBG protection trigger permits an UPDATE that includes the account column: always submitting it could mask a direct JMBG edit by making the other trigger overwrite it. With unchanged account omitted, a direct JMBG edit reaches the protection trigger and shows its original error. Changing the account includes its assignment, allowing the existing trigger to refresh JMBG from that account. If both are edited, the account's owner still determines the stored JMBG.

The two existing composite foreign keys require the account and income record to agree on the same JMBG. Changing to an account with another owner therefore requires a matching income record in the same save. The UNIQUE constraint permits an income record to be used by at most one request. The application does not copy the owner itself, bypass triggers or change related records. A request already referenced by `Odluka` may reject a primary key change or deletion; Oracle's error is displayed and the operation rolls back.

## Credit decisions

Choose **Tabele > Odluka**. All fourteen columns of the final decision table appear in the display and form. The table uses `idNacinaOtplate` rather than the removed text repayment-method attribute and no longer includes `vrstaProizvoda`. Enter the decision date as `DD.MM.YYYY`; Oracle converts it with `TO_DATE`. Numeric fields and IDs use `TO_NUMBER`, and an empty optional amount/method is submitted as NULL.

**Način otplate**, **Kreditni analitičar**, **Predsednik odbora**, **Konačni status** and **Mesto** are named drop-downs loaded from the existing catalogs. Staff options show first name and surname, and all options include an ID to distinguish identical names. Options are ordered by name, or surname/first name for staff. Existing selections are preselected on edit. **Broj zahteva** remains a manual text entry; the application does not load a request list.

Visible labels are separate from raw ID variables, so INSERT/UPDATE still receives the selected IDs as bind values. Choosing a status changes only `idStatusa`; the application does not set `nazivStatusa`. Catalogs reload on every form opening, and a lookup failure displays the original database message before creating a partial form. Blank choices are sent to Oracle: repayment method can remain NULL, while required references are enforced by the database. No schema changes or pre-save business validation are introduced.

For a first live test, enter an unused decision number, a date and an existing request number, then choose the analyst, committee president, status and place. Choose a repayment method when applicable. For an illustrative approved decision, enter its amount, term, rates and monthly installment. Leave `nazivStatusa` empty: the existing INSERT trigger retrieves the name from `KonacniStatus` using `idStatusa` and replaces any supplied name.

All fields remain editable, including the decision number and copied name, so database constraints and trigger errors can be demonstrated. When saving an edit, unchanged `idStatusa` and `nazivStatusa` are omitted from UPDATE. Changing only the copied name therefore reaches the protection trigger rather than being masked by an unnecessary assignment of the unchanged status ID. Changing `idStatusa` includes that assignment and lets the existing trigger refresh the copied name. Editing both still leaves the selected status as the source of its name. All assignment fragments are fixed SQL strings; entered values remain bind parameters.

The application does not calculate the installment, copy status names or manually update related rows. Oracle checks the existing request, staff, status, place and repayment-method references. A decision already used by `UgovorOKreditu` may reject a primary key change or deletion; the original database message is displayed and the operation rolls back. To demonstrate source-name propagation, rename a status through **Tabele > KonacniStatus**, then reopen the decision menu to reload its copied names.

## Loan contracts

Choose **Tabele > UgovorOKreditu**. The display and form contain all fifteen columns of the final table, including `idValute`, `imePotpisnika` and `prezimePotpisnika`. All three dates use `DD.MM.YYYY`: conclusion date and repayment start are required, while `datumPocetkaUslovneNKS` may remain empty. Oracle performs date/number conversion and validates the existing NOT NULL, positive amount/term, date-order and foreign key constraints.

**Valuta**, **Mesto**, **Ovlašćeni potpisnik** and **Vrsta kredita** are named drop-downs loaded from their existing tables. Currency options show code and name; signer options show first name and surname. All labels include an ID to distinguish identical names. Editing preselects the stored choices. **Broj odluke** remains a manual text-entry field, and the form does not load a decision list.

Labels are separate from the four raw ID variables, which are sent as bind parameters through the existing SQL. Selecting a signer changes only `idPotpisnika`; copied names remain the responsibility of Oracle's triggers. Catalogs reload on every form opening. A lookup failure shows the original database message before a partial form is created, while blank or stale choices reach the existing database rules. No schema changes, new triggers or pre-save business validation are introduced.

For a first live test, use an unused contract number and an existing approved decision that does not already have a contract. Copy its approved amount, term and rates; choose the currency and loan type associated with its request, plus a place and authorized signer. In the original seed data, currency `1` is RSD and loan type `1` is cash loan. Enter a repayment start on or after the conclusion date. Leave both copied signer names empty so the existing INSERT trigger retrieves them from `OvlasceniPotpisnik`. The application does not automatically transfer financial terms from the decision or introduce additional business validations.

All contract fields remain editable. Unchanged `idPotpisnika`, `imePotpisnika` and `prezimePotpisnika` are omitted from UPDATE using the existing fixed optional SQL assignment fragments. Changing only a copied name therefore reaches the protection trigger; an unnecessary assignment of the unchanged signer ID cannot hide that attempt. Changing `idPotpisnika` lets the existing trigger refresh both names, including when entered name copies are also modified. Oracle handles the copy and package flag; the application does not set flags or update signer records itself.

The existing UNIQUE constraint allows at most one contract per decision. A contract referenced by `PlanOtplate` may reject a primary key change or deletion. These errors are displayed as returned by Oracle and the transaction rolls back. To demonstrate source-name propagation, edit a signer through **Tabele > OvlasceniPotpisnik**, then reopen the contract menu to reload the copied names.

## Repayment plans

Choose **Tabele > PlanOtplate**. The display and form include all eleven columns of the final table. All fields are required by the existing schema and remain editable. Enter the plan date as `DD.MM.YYYY`, an unused plan ID and an existing contract number. Choose **Ovlašćeni potpisnik** and **Valuta** from named drop-downs. Signers display first name and surname, currencies display code and name, and both labels include IDs. Oracle converts the values and validates the primary/foreign keys, positive principal/installment count/validity duration and nonnegative NKS/EKS. An invalid or empty required value reaches Oracle and its original error is displayed.

**Broj ugovora** stays a manual text entry; no contract list is loaded. The two catalogs reload whenever the form opens, and editing preselects the stored signer and currency. Labels are separate from raw ID variables, so selection sends the existing IDs through the same bound INSERT/UPDATE statements. Lookup errors display the original message before creating a partial form. The application adds no database objects or pre-save business checks.

For an initial plan, use the contract's principal, term, rates and currency, plus the corresponding installment amount from the existing decision/plan. The form stores the supplied values; it does not calculate the annuity or generate schedule rows. Multiple plans may reference the same contract, each with its own ID. Their installments and debt items belong in `StavkaPlana` and `StavkaStanjaDuga`. When changing financial terms, maintain matching detail rows separately. The existing analytical source selects the latest plan by date and then ID, so a newly added latest header contributes after its installment rows are populated.

Updates locate the plan by its original ID. A primary key change or deletion can be rejected when schedule/debt rows reference the plan. The horizontal-partitioning demonstration tables may also retain foreign keys to it. The application displays the database error, rolls back and leaves related rows intact; it sends no manual child deletes or schema changes. An unreferenced test plan can be edited and deleted normally.

## Repayment plan items

Choose **Tabele > StavkaPlana**. All fourteen columns of the original table are displayed. The form calculates **Deo kamate (automatski)** as annuity minus principal; this field is read-only. A row is identified by `(idPlana, period)`. Updates and deletes use both original key values, and the delete confirmation shows both. Other rows with the same plan ID or the same period must remain unaffected. The normal table paging keeps the display to 200 rows per page, sorted by plan ID and period.

Enter an existing plan ID and a period unused within that plan. Use `DD.MM.YYYY` for the due date. Enter the annuity and principal; for example, `15000 - 11320.31` displays interest `3679.69`. The preview updates on either input change. Both INSERT and UPDATE calculate interest again in SQL, rounding each source amount to two decimal places to match its `NUMBER(15,2)` column. The preview is not submitted as a bind value. Incomplete or invalid source input leaves the preview blank and is still submitted to Oracle for its original error handling. This changes application SQL without creating database objects or changing external SQL writes.

For **Opis**, choose `Redovna rata kredita`, `Isplata kredita` or `Buduca rata po izmenjenom roku`, or type another description. Existing custom descriptions are preserved; an empty description becomes NULL. All numeric fields and the due date are required by the database; only `opis` may be left empty. Enter `0` for amounts that do not apply. Oracle performs numeric/date conversion and checks the plan reference, composite key, required values and nonnegative period. Negative cash flows remain allowed, as needed for the initial disbursement.

Period `0` represents the loan disbursement in the project's data. For an initial plan without that row, its disbursement and remaining principal match the loan amount, both cash-flow amounts are its negative, and the other payment amounts are zero. Periods `1` onward represent installments. Enter their annuity, principal, balance and cash-flow values from the prepared repayment schedule; interest is calculated from the first two. The application does not recalculate other installments, parent headers or discounted flows. Keep the related financial values consistent when editing a row.

Operations target the original `StavkaPlana`. The independent horizontal-partitioning demonstration copies are separate objects and are not synchronized by this form. Existing views and analytic objects that read the original table see its saved changes. A rejected save rolls back and preserves the form's input; a confirmed delete removes only the selected composite-key row.

## Debt items

Choose **Tabele > StavkaStanjaDuga**. All five columns are displayed in the form. Enter an existing plan ID manually, an unused positive `rbStavkeDuga` within that plan and a nonnegative debt amount. Choose **Vrsta duga** from the drop-down, which reads current names from `VrstaDuga` whenever the form opens. Labels include IDs to distinguish duplicate names, while INSERT/UPDATE still bind the numeric ID. Editing preselects the current type. In the original lookup data, `1` is principal, `2` regular interest, `3` default interest and `4` a fee. Leave `nazivVrsteDuga` empty on insert: the existing trigger retrieves it from `VrstaDuga`. Selecting a type changes only its ID in the form; the copied name is refreshed by the existing database trigger when saved. Amounts are entered from the prepared debt state; the application does not calculate them from installments.

The primary key is `(idPlana, rbStavkeDuga)`. Updates and deletes use both original values and deletion confirmation shows both. Ordinary changes omit unchanged `idVrsteDuga` and `nazivVrsteDuga` from UPDATE. A direct copied-name change therefore reaches the existing protection trigger, while changing the type ID lets its trigger refresh the name, including when both are edited. To demonstrate source-name propagation, rename a type through **Tabele > VrstaDuga**, then return to the debt-item menu to reload its copies.

Oracle validates the plan/type references, duplicate composite key, required values, positive ordinal and nonnegative amount. Zero debt is allowed, while ordinal zero is rejected. A failed operation rolls back and keeps the form's input; a successful delete removes only the selected debt item. The application changes no Oracle triggers or package flags and performs no manual cascade statements.

## Debt types

Choose **Tabele > VrstaDuga**. The form contains `idVrsteDuga` and `nazivVrsteDuga`, both editable. Add an unused numeric ID and a name; Oracle validates the primary key, required values and the name's 100-character column size. Updates locate the record by its original ID, and an unreferenced test type can be edited and deleted normally.

Changing a source name through this menu invokes the existing `tau_vrsta_duga_naziv` trigger, which refreshes all matching `StavkaStanjaDuga` copies. Open that table again to see the refreshed values. The application sends one source UPDATE and commits its transaction; it does not issue child UPDATE statements or change package flags. If saving fails, rollback covers both the source update and trigger work.

A type referenced by debt items can be renamed, while its foreign key may reject deletion or a primary key change. The original Oracle error is displayed and a rejected form remains available for correction. For a first CRUD test, use an unused type ID; for the denormalization demonstration, rename a referenced type and compare its item copies before/after.

## Authorized signers

Choose **Tabele > OvlasceniPotpisnik**. The form contains three editable fields: `idPotpisnika`, `ime` and `prezime`. Enter an unused numeric ID, a first name and a surname. Oracle validates the primary key, required values and the name/surname column sizes of 60/80 characters. Updates locate the record using its original ID. An unreferenced test signer can be edited and deleted normally.

Changing a first name, surname or both invokes the existing `tau_potpisnik_ugovor` trigger, which refreshes both copied names in all matching contracts. Open **Tabele > UgovorOKreditu** again to see them. The application sends one source UPDATE and commits its transaction, including trigger work; it does not update copied names itself or alter package flags. `PlanOtplate` keeps its reference through the signer ID.

Foreign keys from either contracts or repayment plans may prevent deleting a referenced signer or changing its ID. The original Oracle error is displayed and the operation rolls back. For a basic CRUD test, use an unused signer ID. For the denormalization demonstration, edit a referenced signer's name and compare all matching contracts before/after, while other signers' contracts remain unchanged.

## Final decision statuses

Choose **Tabele > KonacniStatus**. The form contains two editable fields: `idStatusa` and `nazivStatusa`. Enter an unused numeric ID and a name. Oracle validates the primary key, required values and the name's 150-character column size. Updates locate the status by its original ID; an unreferenced test status can be edited and deleted normally.

Renaming a status invokes the existing `tau_status_naziv` trigger, which refreshes the copied name in every matching `Odluka`. Open **Tabele > Odluka** again to see the updated names. The application sends one source UPDATE and commits its transaction, including trigger work. It changes no copied names or package flags itself, and a rollback also undoes trigger updates. This menu edits status definitions; an individual decision's status selection is edited through its `Odluka` form.

A status referenced by decisions may reject a primary key change or deletion through its existing foreign key. The original Oracle error is displayed and the form stays available after a rejected save. For a basic CRUD test use an unused status ID; for the denormalization demonstration rename a referenced status and compare its decision copies before/after.

## Repayment methods

Choose **Tabele > NacinOtplate**. The form contains two editable fields: `idNacinaOtplate` and `nazivNacinaOtplate`. Enter an unused numeric ID and a name. The existing Oracle primary key, NOT NULL, 100-character column size and UNIQUE name constraint decide whether the input is accepted. The form forwards invalid/duplicate values to Oracle and displays its original error; it introduces no client-side business checks.

Updates locate a method using its original ID. Decisions reference it through `Odluka.idNacinaOtplate`. A name change is stored in the lookup while those decision ID links remain the same. Selecting a different method for a particular decision is done through the `Odluka` form. The application sends no child updates and adds no triggers or schema changes.

A referenced method may reject a primary key change or deletion through the existing foreign key. A failed operation rolls back, preserving input for correction. For a first CRUD test, add an unused method ID/name, edit it and delete it while it has no references. To demonstrate the constraints, try a duplicate ID/name and deletion of a method that decisions already use.

## Credit analysts

Choose **Tabele > KreditniAnaliticar**. The form contains three editable fields: `idAnaliticara`, `ime` and `prezime`. Enter an unused numeric ID, a first name and a surname. Oracle enforces the primary key, required names and the existing 60/80-character name column limits. The application forwards the entered values using SQL bind parameters and displays original database errors.

An update locates the analyst by the original ID. Decisions reference analysts through `Odluka.idAnaliticara`; changing an analyst's name preserves those ID links. Selecting a different analyst for a decision is done through the `Odluka` form. No copied names, new triggers or schema changes are needed. Existing foreign keys prevent deletion or ID modification of a referenced analyst. A failed operation rolls back and a rejected save keeps the form and entered values available.

## Credit committee chairs

Choose **Tabele > PredsednikKreditnogOdbora**. The form contains three editable fields: `idPredsednika`, `ime` and `prezime`. Enter an unused numeric ID and both names. Oracle enforces the primary key, required names and their existing 60/80-character column limits. Updates locate the record by its original ID; changing a name preserves decision references through `Odluka.idPredsednika`. To select another chair for a decision, use its `Odluka` form.

The existing foreign key prevents deleting or changing the ID of a chair already referenced by a decision. Database errors are displayed after rollback, and a rejected save leaves the entered values available for correction. This extension adds no dependencies, triggers, schema changes or application-side business validation.

## Loan types

Choose **Tabele > VrstaKredita**. The form contains two editable fields: `idVrsteKredita` and `nazivVrsteKredita`. Enter an unused numeric ID and a unique name. Oracle enforces the primary key, required name, UNIQUE constraint and existing 80-character name limit. The application sends bound SQL values, displays original database errors and preserves rejected form input after rollback.

Updates locate the type by its original ID. Renaming it preserves existing ID references. Requests, contracts and general information profiles reference loan types, so their existing foreign keys prevent deleting or changing the ID of a type still in use. To select another type for a request or contract, use that record's form. No schema changes, new triggers or application-side business checks are added.

## Currencies

Choose **Tabele > Valuta**. The form contains three editable fields: `idValute`, `oznakaValute` and `nazivValute`. Enter an unused numeric ID, a unique code such as `USD`, and a name. Oracle enforces the primary key, required code/name, UNIQUE code constraint and existing 3/80-character column limits. The interface sends bound SQL values and displays original database errors; it adds no business validation or automatic case conversion.

Updates locate a currency by its original ID. Requests, contracts, repayment plans and general information profiles reference `idValute`. Editing a code/name keeps those ID links; existing foreign keys prevent deleting or changing the ID of a currency still in use. Failed operations roll back, and rejected saves retain the entered values. No database schema changes or additional triggers are required.

## Banks

Choose **Tabele > Banka**. The form contains three editable fields: `idBanke`, `nazivBanke` and `sifraBanke`. Enter an unused numeric ID, a name and a unique bank code. The code is sent as text, preserving leading zeroes. Oracle enforces the primary key, required name/code, UNIQUE code constraint and existing 100/3-character column limits. Rejected saves roll back and retain their entered values, with the original database error displayed.

Updates locate a bank by its original ID. Income records reference `PodatakOPrimanju.idBanke`; the existing foreign key prevents deletion or ID changes of a bank still in use. Editing a bank name keeps those references. The salary-account checks use `sifraBanke` when an income record is inserted or updated. The bank form sends only its own row changes and adds no validation, triggers or schema changes.

## Places

Choose **Tabele > Mesto**. Enter the place ID and name manually and choose **Opština** from a drop-down. It reads current municipality names from `Opstina` whenever the add/edit form opens, with IDs in labels to distinguish identical names. The selected ID is passed to the existing parameterized SQL. Editing preselects the place's current municipality. Oracle enforces the primary key, required name/municipality, 100-character name limit and municipality foreign key. The name is not constrained to be unique. Numeric IDs are converted in SQL; the application adds no business checks.

Updates locate the place by its original ID. Its name and municipality can be edited. Clients, employers, decisions, contracts and the separate vertical-partitioning detail table reference places; existing foreign keys reject deletion or ID modification while such references exist. Original database errors are displayed after rollback, and rejected saves retain their input. No database schema changes or new triggers are required.

## Municipalities

Choose **Tabele > Opstina**. The form contains two editable fields: `idOpstine` and `nazivOpstine`. Enter an unused numeric ID and a name. Oracle enforces the primary key, required name and existing 100-character column limit. Municipality names have no UNIQUE constraint. The application forwards bound SQL values and displays original database errors after rollback, preserving rejected form input.

Updates locate a municipality by its original ID. `Mesto.idOpstine` references municipalities; the existing foreign key prevents deleting or changing the ID of one still referenced by a place. Renaming it keeps those ID links. To assign a place to another municipality, use the `Mesto` form. No new dependencies, schema changes, triggers or application-side business rules are introduced.

## Repayment term ranges

Choose **Tabele > RokOtplate**. The form contains three editable numeric fields: `idRoka`, `minRokMeseci` and `maxRokMeseci`. Enter an unused ID and a month range. Oracle enforces the primary key, required bounds and the existing check `minRokMeseci >= 1 AND minRokMeseci <= maxRokMeseci`. SQL uses `TO_NUMBER` for all three values; the application performs no range or numeric validation before sending the statement.

Updates locate a range by its original ID. The existing `tau_rok_info` trigger propagates changed minimum/maximum values into matching `OpsteInformacije` copies in the same transaction. The application sends only one source UPDATE and does not set package flags or update copies itself. Commit/rollback includes the trigger's work. Existing references from `OpsteInformacije.idRoka` prevent deletion or ID changes of used ranges. Original database errors are displayed and rejected saves retain their input. No new triggers or schema changes are added.

## Loan amount ranges

Choose **Tabele > IznosKredita**. The form contains three editable numeric fields: `idIznosa`, `minIznos` and `maxIznos`. Enter an unused ID and the bounds; the database columns support two decimal places. Oracle enforces the primary key, required bounds and existing check `minIznos > 0 AND minIznos <= maxIznos`. The application sends all three values through SQL `TO_NUMBER`, with no additional range checks.

Updates locate a range by its original ID. `OpsteInformacije.idIznosa` references it, so existing foreign keys reject deletion or ID changes of a used range. Editing its bounds keeps those ID links. Amount bounds are stored in `IznosKredita`, and this form requires no copied-column propagation or new triggers. Successful changes commit; failures roll back and display the original database error while preserving rejected form input.

## General loan information

Choose **Tabele > OpsteInformacije**. The form contains all ten columns: `idInformacija`, `kategorijaKorisnika`, `NKS`, `interkalarnaStopa`, `idVrsteKredita`, `idValute`, `idRoka`, `idIznosa`, `minRokMeseci` and `maxRokMeseci`. Choose **Vrsta kredita**, **Valuta**, **Rok otplate** and **Raspon iznosa** from drop-downs. They show the loan type's name, currency code/name, minimum/maximum months or minimum/maximum amount, with IDs to distinguish equal descriptions. The lists reload whenever the form opens and preselect current values on edit. Only the corresponding IDs are bound to the existing SQL. **Kategorija korisnika** is an editable drop-down populated with distinct existing category values from `OpsteInformacije`; choose one or type a new category. It preserves existing text on edit and offers newly saved categories the next time the form opens. The remaining five fields are manual entries, so Oracle can demonstrate its constraints and protected-copy errors. Choosing a term does not change its copied bounds in the form; the existing trigger refreshes them on save. The form adds no business validation or filtering between choices.

On insert, leave the copied month bounds empty; the existing `tbi_info_rok` trigger retrieves both values from `RokOtplate`. Changing `idRoka` invokes `tbu_info_idroka` to refresh them. A direct copied-bound change is submitted to Oracle, where `tbu_info_kopije_roka` rejects it. As with the other denormalized forms, unchanged `idRoka` and copied bounds are omitted from an UPDATE. This keeps an ordinary category/rate update separate from changing the term and lets the database guard detect direct copy edits.

Changing source bounds through **Tabele > RokOtplate**, with `tau_rok_info` enabled, refreshes the copies; reload this view to see them. The application never sets package flags or propagates copies itself. Updates target the original profile ID. Requests reference `idInformacija`, so their existing foreign key protects a used profile from deletion or ID modification. Successful operations commit; errors roll back and display the original database message while preserving rejected form input. No new triggers or schema changes are introduced.

## Horizontal partitioning: comparison table

Choose **Tabele > StavkaPlana_H_Pre**. This menu edits the existing ordinary comparison table created by script 63. It contains the same fourteen columns as `StavkaPlana`; updates and deletes use both original key values, `idPlana` and `period`. Both key fields remain editable. Enter an existing plan ID, an unused period for that plan, a due date in `DD.MM.YYYY` format and the numeric values. Enter zero for unused required amounts; `opis` can be empty. Period zero and negative cash flows are permitted by the existing schema.

All SELECT/INSERT/UPDATE/DELETE statements for this entry target `StavkaPlana_H_Pre`. It is an independent comparison table: these operations do not synchronize `StavkaPlana` or `StavkaPlana_H_Part`. Oracle enforces its composite primary key, plan foreign key, required fields, numeric/date conversions and nonnegative period. The interface uses the existing 200-row pagination, transaction handling and original database error display. This update creates no database objects and adds no application-side validation or financial calculations.

## Horizontal partitioning: partitioned table

Choose **Tabele > StavkaPlana_H_Part**. The existing table from script 64 has the same fourteen fields and composite key `(idPlana, period)`. All its fields remain editable. Use an existing plan ID, an unused period and a due date in `DD.MM.YYYY` format. All its statements target `StavkaPlana_H_Part`, independently of the ordinary comparison table and original schedule table. Existing primary/foreign keys, required fields and period checks remain enforced by Oracle.

Oracle chooses the range partition from `datumDospeca`; the application sends normal SQL against the whole table. Script 64 defines ranges before 2027, each year 2027 through 2031, and the remaining dates under `MAXVALUE`. Changing a due date within a partition uses the same update form. Moving a row across a partition boundary requires enabled `ROW MOVEMENT`; script 64 does not enable it. The interface submits the edit and displays the original database error if Oracle rejects it. It does not alter table settings, perform a delete/insert workaround or synchronize the other schedule tables. See the [Oracle UPDATE reference](https://docs.oracle.com/en/database/oracle/oracle-database/26/sqlrf/UPDATE.html).

The existing 200-row pagination, date/numeric conversions and commit/rollback handling apply to this table. This update creates no database objects or validation rules.

## Vertical partitioning: comparison table

Choose **Tabele > Klijent_V_Pre**. This menu edits the existing comparison table from script 67. Its nine fields match the original client layout: `JMBG`, `ime`, `imeRoditelja`, `prezime`, `datumRodjenja`, `pol`, `ulica`, `broj` and `idMesta`. **Mesto** and **Pol** use the same drop-downs as `Klijent`: choose a place by name with its ID in the label, and choose `M`, `Z` or blank for gender. The place list reloads when a form opens; editing preselects stored values. The chosen place ID and gender code are bound to the existing SQL. Other fields remain manual entries; dates use `DD.MM.YYYY` and JMBG stays text with leading zeroes preserved. Blank gender is stored as NULL; a different stored gender code remains visible and unchanged until another option is selected.

Every statement for this entry targets `Klijent_V_Pre`. This table is independent of `Klijent` and the split `Klijent_V_Osnovni`/`Klijent_V_Detalji` tables behind `Klijent_V_Pun`; the application does not synchronize them. Updates and deletes use the selected row's original JMBG. Oracle enforces the primary key, required names/date/place, column lengths and the foreign key to `Mesto`. There is no client-side JMBG format, sex or date validation. Existing 200-row pagination, commit/rollback and original error display apply. No schema changes or new triggers are introduced.

## Vertical partitioning: basic client data

Choose **Tabele > Klijent_V_Osnovni**. This entry edits the existing physical basic-data table from script 67. It has three editable text fields: `JMBG`, `ime` and `prezime`. JMBG remains text, preserving leading zeroes. Oracle enforces the primary key, required names and existing 13/60/80-character column limits. The form adds no format checks or read-only restrictions.

Updates locate the row by its original JMBG. An unreferenced row can have its JMBG changed, while the foreign key from `Klijent_V_Detalji` rejects deleting or changing the key of a row that already has details. The application shows that original error after rollback and preserves rejected save input. A name change is visible through the `Klijent_V_Pun` join when matching details exist.

This menu sends SQL directly to `Klijent_V_Osnovni`; the INSTEAD OF triggers on `Klijent_V_Pun` apply to operations on that view, not direct table operations. Adding only the basic row creates no detail row, so it appears in the joined view once its details also exist. The original `Klijent` and comparison `Klijent_V_Pre` remain independent. The standard 200-row paging and transaction handling apply. No schema changes, new triggers or automatic child writes are added.

## Vertical partitioning: client details

Choose **Tabele > Klijent_V_Detalji**. The form has seven fields: `JMBG`, `imeRoditelja`, `datumRodjenja`, `pol`, `ulica`, `broj` and `idMesta`. **Mesto** and **Pol** reuse the drop-downs from `Klijent` and `Klijent_V_Pre`. Places display names and IDs; gender offers `M`, `Z` and blank. Lists reload when the form opens, editing preselects stored values, and saving binds the place ID and gender code to the existing SQL. For a new client, first add its basic row through `Klijent_V_Osnovni`, then enter its same JMBG here and choose a place. Oracle checks both foreign keys, the primary key, required birth date/place and column lengths. Dates use `DD.MM.YYYY`; JMBG and address number stay text, preserving leading zeroes and values such as `7A`. Optional fields can be empty, and existing nonstandard gender values remain visible until another option is selected.

Updates locate the detail row using its original JMBG. Direct key changes are submitted to Oracle: the new basic row must exist and must not already have a detail row. The interface adds no key lock or business validation. Direct deletion removes only the details and leaves the basic row; the joined `Klijent_V_Pun` then has no matching full row for that JMBG. The view's INSTEAD OF triggers apply to operations on the view, not to these direct table operations.

Every statement for this menu targets `Klijent_V_Detalji`. Its ordinary attribute edits are visible in the joined view when a matching basic row exists. The original and comparison client tables remain independent. The existing paging, commit/rollback and original error messages apply, and rejected saves keep their input. No new schema objects, triggers or automatic writes to other client tables are added.

## Vertical partitioning: full client view

Choose **Tabele > Klijent_V_Pun**. The form shows all nine client attributes in one place, with the same text/date/place conversions as the client form. **Mesto** is a drop-down showing place names and IDs, and **Pol** offers `M`, `Z` and blank, reusing the selectors from the other client forms. The place list reloads when a form opens and editing preselects stored values. Saving binds the selected place ID and gender code to the existing view SQL. Blank gender remains optional and a different stored gender code is preserved until the user selects another option. SELECT, INSERT, UPDATE and DELETE statements target the view directly. The existing view and triggers from script 68 must already be present; the application does not create or replace them.

For a new client, enter a JMBG unused in the vertical fragments, both names, a birth date in `DD.MM.YYYY` format and choose an existing place by name. Optional fields can be empty. The existing `tio_kl_v_insert` trigger creates both the basic and detail row. `tio_kl_v_update` updates their corresponding attributes and rejects a changed or empty JMBG with its original database error. JMBG remains editable in the form so the database can demonstrate that rule. `tio_kl_v_delete` deletes details before basic data, respecting the foreign key. Updates/deletes identify the selected view row by its original JMBG.

The application sends a single statement to the view and commits the transaction, including trigger work. A failure rolls it back and preserves rejected save input, so a failed detail write must not leave partial basic changes. No package flags, client-side business checks or manual writes to the fragments are added. The original `Klijent` and `Klijent_V_Pre` remain independent. Only matching basic/detail rows appear in the inner-join view. The existing 200-row paging and original database error display apply. For the Oracle mechanism, see [DML triggers](https://docs.oracle.com/en/database/oracle/oracle-database/26/lnpls/dml-triggers.html).

## Graph search: common employer

Choose **Grafovske pretrage > Zajednički poslodavac**, enter the starting client's JMBG and click **Pretraži** or press Enter in the input. The existing `graf_klijenata` graph from script 81 and its read privileges must already be available. The database helper uses `GRAPH_TABLE` with the pattern `Klijent -> Poslodavac <- Klijent`, excludes the starting client and binds the entered text as `:jmbg`. No graph library, ORM, relational-query fallback, new database object or input-format validation is added. Oracle supports bind variables in graph WHERE clauses; see the [SQL graph examples](https://docs.oracle.com/en/database/oracle/property-graph/23.3/spgdg/examples-sql-property-graph-queries.html).

The read-only window shows the starting client's name, shared employer, employer registration number, connected client's name and connected JMBG. It uses all recorded employment edges, as in script 82, including ended employment relationships. Each client/employer match is one row: a connected client with two shared employers has two rows, so the footer counts connections rather than distinct clients.

Results use 200-row pages ordered by connected JMBG and employer number. **Prethodna/Sledeća** and **Osveži/F5** use the last successfully applied JMBG; editing the input starts a new search only after **Pretraži/Enter**. Refresh reads current database relationships. Blank, unknown or unmatched values return an empty result if Oracle accepts the query. On a database error, the original message is shown and the previous successful results and their JMBG caption remain available; the typed input is preserved.

Opening the search keeps the active CRUD table, page and selection in the main window. Reopening the menu focuses its existing window; closing the search leaves the shared database connection open. The graph query executes only SELECT statements and performs no commit/rollback or data changes. The main window still owns the connection lifetime.

## Graph search: indirect connections

Choose **Grafovske pretrage > Posredne veze**, enter a starting JMBG and click **Pretraži** or press Enter. The query follows the script 82 pattern `client -> first employer <- intermediary -> second employer <- connected client` using four `ZAPOSLEN_KOD` edges in `GRAPH_TABLE`. Its JMBG is bound as `:jmbg`. The three clients must differ, the employers must differ, and the existing `NOT EXISTS` condition removes final clients that already share any employer with the starting client. Recorded historical employment relationships remain included.

The window shows the starting client, both employer names/registration numbers, the intermediary's name/JMBG and the connected client's name/JMBG. Each distinct path is a row, including paths to the same client through different intermediaries or companies. The footer therefore counts paths. Pages contain up to 200 rows, sorted by connected JMBG, first employer ID, intermediary JMBG and second employer ID so equal display names do not make paging ambiguous.

Both searches use a shared window class for input, results, paging, refresh and original database errors, with query-specific columns and SQL helpers. Each search keeps its own applied JMBG, results and page. Editing input does not change an existing page until **Pretraži/Enter**; **Osveži/F5** reloads the last successful search and clamps the page if results shrink. A failed query preserves previous results and typed input. These read-only searches send SELECT statements and share the main connection without committing or rolling back data.

No new database object, dependency, fallback query or application-side business validation is added. The first search and all table/view CRUD entries remain available.

## Hybrid search: loan requests of indirectly connected clients

Choose **Grafovske pretrage > Zahtevi posredno povezanih klijenata**, enter the starting client's JMBG and click **Pretraži** or press Enter. The query follows the same fixed two-employer/intermediary graph pattern as the indirect search and script 83, then joins `ZahtevZaKredit` by the final client's `JMBG` and `Valuta` by the request's `idValute`. Directly connected final clients remain excluded by `NOT EXISTS`; recorded historical employment edges remain included.

The twelve columns show the existing path names/IDs followed by request number, requested amount and currency code. Each row is a path/request pair. A final client with several requests has one row per request for each qualifying path; clients without requests have no report row. Repeated request numbers across different paths are expected, so the footer counts rows, not distinct requests. Horizontal scrolling exposes the full set of columns.

Each SELECT combines graph matching and relational joins in one SQL statement. The database helper sends a count SELECT and a paginated SELECT, binding only the entered JMBG and internal paging values. Pages contain 200 rows sorted by final-client JMBG, request number and stable employer/intermediary IDs. Amounts and currency codes come from the database; the report does not aggregate or convert currencies.

The shared search window preserves the same Enter/F5, applied-JMBG paging, refresh, original-error display and connection ownership rules. Its state is independent of both other graph windows and CRUD. Refresh reads current relational request values as well as graph relationships. No new database objects, dependencies, input validation, client-side model joins or write operations are introduced.

## Hybrid search: average income of clients with a common employer

Choose **Grafovske pretrage > Prosečna primanja povezanih klijenata**, enter the starting client's JMBG and click **Pretraži** or press Enter. The script 84 pattern `Klijent -> Poslodavac <- Klijent` finds clients with a common employer and excludes the starting client. The same SQL statement joins `PodatakOPrimanju` by the connected client's JMBG and `MesecnoPrimanje` by income ID, then calculates `COUNT(m.netoIznos)` and `ROUND(AVG(m.netoIznos), 2)` in Oracle. Recorded historical employment relationships remain included.

The nine columns show the starting client, common employer and its registration number, connected client and JMBG, income ID, the income employer's registration number, count of non-NULL net amounts and their average in RSD. As in script 84, the shared employer identifies the connection; the income record can belong to another employer of that client. The separate employer numbers make that distinction visible. Each common-employer/income-ID combination is one row, so an income average can repeat under several common employers.

The average covers available non-NULL monthly amounts for that income ID, without requiring three consecutive months. It is calculated from monthly rows and does not read the stored `prosecnaNetoZarada`. Existing monthly rows with all net amounts NULL produce a count of zero and a NULL average. An income record without monthly rows is omitted by the inner join. The footer counts report rows.

Pages contain up to 200 rows sorted by connected-client JMBG, common-employer number and income ID. The report binds JMBG and paging values, supports Enter/F5 and preserves the same refresh/error behavior as the other searches. It has independent window state and only sends SELECT statements on the shared connection. No dependencies, schema changes or additional input validation are required.

## Analytic processing: planned collection

Choose **Analitička obrada > Planirana naplata**. The single report window has a year input (initially 2027) and **Mesečno/Godišnje/TOP 3 meseca** radio buttons. **Prikaži/Enter** displays the selected year and mode. Clicking a mode also runs that report immediately using the entered year. Opening the window itself does not run a query.

**Mesečno** uses the first SELECT from script 89, reading `naplata_av HIERARCHIES (naplata_vreme_h)` at level `MESEC`. It displays the month, installment count, total annuities, principal and interest. **Godišnje** uses the second SELECT at level `GODINA`, displaying one annual row with those four aggregates. The first column's heading changes from **Mesec** to **Godina** after a successful query. The application does not sum monthly rows to calculate the yearly result.

**TOP 3 meseca** uses the third SELECT from script 89. Oracle sorts monthly members by `ukupno_anuiteta DESC`, then by the `YYYY-MM` member name, and applies `FETCH FIRST 3 ROWS ONLY`. Equal totals therefore prefer the earlier month. The extra **Udeo kamate (%)** column is `ROUND(100 * ukupno_kamate / NULLIF(ukupno_anuiteta, 0), 2)`; a zero denominator produces NULL. Fewer than three available months produce fewer rows. This mode has six columns; monthly/yearly modes keep their five columns. Column changes occur only after a successful query.

All three existing queries bind the raw year through `TO_NUMBER(:godina)` and read `naplata_av HIERARCHIES (naplata_vreme_h)`. Monthly and annual queries retain `broj_rata > 0`; TOP 3 retains the predicates of the third script-89 query. Oracle provides aggregates and TOP-3 ranking. The existing RSD-only, latest-plan selection and exclusion of period-zero credit disbursements remain defined in the source view. These amounts describe planned collection rather than actual payments. No database objects, SQL migrations or dependencies are added.

**Osveži/F5** reloads the last successfully displayed year and mode. The context line identifies the mode and year belonging to the displayed rows. A failed mode switch or year conversion preserves the previous rows, columns, period heading and context, leaves the requested input available, and shows the original database/driver error. A successful empty result clears the table. There is no application-side year validation.

Reopening the menu focuses the same window with its current selection and results. Closing it leaves the shared connection, graph windows and CRUD intact; reopening creates a fresh monthly view with year 2027. The report sends one SELECT per display/refresh, without commit/rollback calls. The main window continues to own the connection lifetime.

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
12. Add a request with an unused income record and a matching account, leaving JMBG empty. Verify that Oracle copies the owner. Edit an ordinary amount, then try a direct JMBG change to demonstrate its protection. Change the account together with matching income and verify the refreshed owner. Test a duplicate request number, already-used income, a mismatched income owner and missing lookup IDs. Delete an unreferenced test request and confirm that a request with a decision remains protected.
13. Add a decision with existing reference IDs and an empty copied status name. Verify the retrieved name. Edit its date/amount normally, attempt a direct copied-name change, then change the status ID and verify the new name. Also try a duplicate decision number, an invalid/empty date and missing reference IDs. Delete an unreferenced test decision and confirm that a contract protects its referenced decision from deletion or key changes.
14. Add a contract for an unused decision with both copied signer names empty. Verify the retrieved names and the three date fields, including an empty optional conditional-rate date. Edit an ordinary field, try direct first/surname edits, then choose another signer and verify both new copies. Test a decision already used by another contract, a nonexistent reference, zero amount/term and a repayment start before conclusion. Delete an unreferenced test contract and confirm that a repayment plan protects its referenced contract.
15. Add a repayment plan for an existing contract, edit its date/annuity/signer, and delete it while it has no dependents. Add two distinct plan IDs for one contract to verify that multiple plans are allowed. Attempt a duplicate ID, missing contract/signer/currency, an invalid date, zero principal/term/duration and negative rates. Confirm that schedule rows or debt items prevent deleting their parent plan or changing its ID.
16. Add a schedule item to an existing plan using an unused period, a valid date and numeric values, entering zero for unused amounts. Edit it and then delete it, keeping rows sharing either part of its key available for comparison. Test a duplicate pair, nonexistent plan, negative period, invalid date/number and an empty required amount. Verify that period zero and negative cash flows are accepted, optional description can be NULL, and paging remains limited to 200 displayed rows.
17. Add a debt item for an existing plan and debt type, leaving the name empty. Verify its copied name, edit the amount, attempt a direct name change and then choose another type to verify the refreshed name. Test a duplicate pair, missing plan/type, ordinal zero and negative/empty debt. Verify that zero debt is accepted and that deleting a selected pair preserves other items sharing either part of its key.
18. Add, edit and delete an unused debt type. Try a duplicate/empty/nonnumeric ID, an empty name and a name exceeding 100 characters. Rename a referenced type through its menu and reload debt items to see all matching copies; confirm that other types' copies stay unchanged. Attempt deletion or key modification of a referenced type to demonstrate the existing foreign key.
19. Add, edit and delete an unused authorized signer. Test a duplicate/empty/nonnumeric ID, missing first/surname and overly long names. Edit a referenced signer's first name, surname or both, then reload contracts to check all matching copies. Verify that a reference from a contract or a repayment plan prevents deleting that signer or changing its ID.
20. Add, edit and delete an unused final status. Test a duplicate/empty/nonnumeric ID, an empty name and a name exceeding 150 characters. Rename a referenced status through its menu, then reload decisions and compare all matching copies while other statuses' decisions remain unchanged. Confirm that decision references prevent deletion or ID changes of their status.
21. Add, edit and delete an unused repayment method. Try a duplicate ID, a duplicate existing name, missing values, a nonnumeric ID and a name exceeding 100 characters. Rename a referenced method and verify that decisions retain its ID. Confirm that the existing foreign key prevents deleting or changing the ID of a method already used by a decision.

22. Add, edit and delete an unused credit analyst. Try a duplicate ID, missing ID/name, a nonnumeric ID and names exceeding their column lengths. Rename a referenced analyst and confirm that the decisions retain their analyst ID. Attempt to delete or change the ID of that referenced analyst and check the original database error.

23. Add, edit and delete an unused credit committee chair. Try a duplicate ID, missing names, a nonnumeric ID and names exceeding their column lengths. Edit a referenced chair's name and confirm that decisions keep the same chair ID; attempt to delete or change the ID of that chair to demonstrate foreign key protection.

24. Add, edit and delete an unused loan type. Try a duplicate ID/name, missing values, a nonnumeric ID and a name longer than 80 characters. Rename a referenced type and verify that related records keep their type ID. Attempt to delete or change the ID of a used type and check the original Oracle error.

25. Add an unused currency ID with a unique code/name, edit it and delete it while it has no references. Try a duplicate ID/code, missing values, a nonnumeric ID, a code longer than 3 characters and a name longer than 80 characters. Confirm that a used currency's ID cannot be changed or deleted and that editing its code/name keeps related IDs intact.

26. Add an unused bank ID/name with a unique code, edit it and delete it while it has no references. Verify that a text code with leading zeroes is preserved. Try a duplicate ID/code, missing values, a nonnumeric ID, a name longer than 100 characters and a code longer than 3 characters. Confirm that income records prevent deletion or ID changes of their bank, and that renaming the bank preserves the income links.

27. Add a place using an unused ID and an existing municipality, edit its name/municipality, then delete it while it has no references. Try a duplicate ID, missing fields, nonnumeric IDs, an unknown municipality and a name longer than 100 characters. Confirm that referenced places cannot be deleted or have their ID changed, while name edits keep related IDs intact.

28. Add, edit and delete an unused municipality. Try a duplicate ID, missing ID/name, a nonnumeric ID and a name longer than 100 characters. Rename a referenced municipality and verify that places keep its ID. Attempt to delete or change the ID of that municipality and confirm the foreign key error. Names are not required to be unique.

29. Add an unused repayment term range, edit its bounds and ID, then delete it while it has no references. Try a duplicate/missing ID, missing bounds, nonnumeric values, minimum zero and a maximum below the minimum. With the existing denormalization triggers enabled, edit a referenced range and compare its copied bounds in `OpsteInformacije`; verify that the existing foreign key prevents deleting or changing the ID of that range.

30. Add an unused amount range with decimal bounds, edit its bounds and ID, then delete it while it has no references. Try a duplicate/missing ID, missing bounds, nonnumeric values, minimum zero/negative and a maximum below the minimum. Edit a referenced range and verify that general information keeps its range ID; confirm that references prevent deleting or changing the ID of that range.

31. Add an unused general-information profile with existing lookup IDs and blank month copies; verify that Oracle fills both. Edit its category/rates normally, try direct copied-bound edits, and change its term ID to check both refreshed copies. Rename source bounds through `RokOtplate` and reload the profile. Test duplicate/required/numeric/category-length/missing-lookup errors, then delete the unused profile. Confirm that a request prevents deletion or ID modification of its referenced profile.

32. Open `StavkaPlana_H_Pre`, add a row under an existing plan using an unused period, then edit and delete it. Check both-key targeting, date and decimal input, period zero, NULL description, duplicate keys, missing plans and rejected numeric/date/required/period values. Compare the original `StavkaPlana` before/after to verify that this menu edits only the separate comparison table.

33. Open the partitioned table, add rows under an existing plan using unused periods and dates in different partition ranges, then edit and delete them. Verify the same composite-key, required/numeric/date/foreign-key checks as for the comparison table. Test an in-partition date update and a date change across a partition boundary, observing the current Oracle `ROW MOVEMENT` setting. Confirm that the original and ordinary comparison tables are unaffected.

34. Open `Klijent_V_Pre`, add a fictional client using an unused JMBG and an existing place, edit the row and delete it. Check leading zeroes, dates, optional NULL fields, key changes, duplicate/required/length/conversion/foreign-key failures and pagination. Compare original `Klijent` rows before/after to verify that only the independent comparison table changes. References to the original client do not reference its comparison copy.

35. Add a basic client row with an unused JMBG, edit its names and unreferenced key, then delete it. Try duplicate/missing/overlength values. Rename a row with details and check its name through the joined view while its detail values remain unchanged. Confirm that the detail foreign key rejects deleting or changing the JMBG of that row. Compare the original and comparison client data to confirm independence.

36. Add a basic row first, then add its details using the same JMBG and an existing place. Edit optional fields, address and birth date; check the joined view. Test duplicate/missing/overlength values, date/numeric errors and nonexistent basic/place IDs. Change the detail key to another existing basic row without details, verifying original-key targeting and database constraints. Delete details and confirm that the basic row remains, then check that the original/comparison clients are unchanged.

37. Add a full client through `Klijent_V_Pun`, then inspect both fragments. Edit first/surname and detail attributes together. Attempt a JMBG change and verify the existing trigger error. Try a nonexistent place on insert/update and confirm that neither fragment retains a partial change. Test duplicate/required/length/date/number errors, delete a full client and confirm that both fragment rows disappear. Compare the original and comparison clients before/after, and verify paging and zero-row updates after a concurrent deletion.

38. Open the graph search and enter a client with employment records, for example the JMBG used in script 82. Confirm its shared-employer connections and exclusion of itself. Check different input values, a client with multiple shared employers, empty results, Enter/refresh/paging and current-data refresh after an employment change. Confirm that CRUD continues in the main window and that closing the graph window keeps the connection open. Missing graph objects or read privileges should produce Oracle's original error.

39. Open **Posredne veze** and use a client with a two-employer path. Inspect the intermediary and different employers, confirm exclusion of directly connected final clients, and check multiple paths to one client. Test paging, a new JMBG, empty results and refresh after an employment change. Keep both graph windows open to check their independent results, then close/reopen one and verify the main connection remains usable.

40. Open the hybrid loan-request report and enter a starting JMBG with an indirect path to a borrower. Verify the path, final client's JMBG, request number, amount and currency. Check several requests for one client, several paths to a request, exclusion of directly connected borrowers and omission of clients without requests. Test paging, refresh after a request amount change, empty results and original Oracle errors while the other windows remain usable.

41. Open **Prosečna primanja povezanih klijenata** and enter a client with a common-employer connection to someone with monthly income. Compare the income ID, non-NULL net count and rounded average against that person's monthly rows. Check several income IDs and shared employers, NULL values, an income record without monthly rows, paging and refresh after changing a net amount. Keep the other graph windows and CRUD open to verify independent state and original Oracle error display.

42. Open **Analitička obrada > Planirana naplata** and show 2027 in **Mesečno** mode. Compare the five columns and monthly values with the first SELECT in script 89. Click **Godišnje**, confirm that the same window now shows one annual row with a **Godina** heading, and compare it with the second SELECT and the sum of the monthly values. Switch back to **Mesečno**.

43. Test another year, no-data results, NULL display, nonnumeric input, Enter/F5 and refresh after a source-data change in both modes. A failed mode switch must retain the earlier data, heading and context while showing the original error. Verify that reopening the menu focuses the same report and that closing/reopening it preserves the shared connection and all graph/CRUD state.

44. In the same report, select **TOP 3 meseca** for 2027 and compare it with the third SELECT in script 89. Check descending annuity totals, earlier-month ordering for ties, the interest percentage and the maximum of three rows. Switch between all three modes to verify column changes. Check a year with fewer months, no results, a zero denominator, refresh and a failed query without losing the previous table.

45. In **Poslodavac**, add an employer by choosing a named place from the drop-down. Reopen the saved row to check preselection, choose another place and verify its stored ID. Try a blank selection and confirm Oracle rejects it without losing the form input. Check duplicate place names, updated names after reopening the form and original errors if the selected place is removed before saving.

46. In **Klijent**, choose a named place and **M/Z**, save and verify the stored place ID and M/Z code. Reopen the row to check preselection, change both choices, then test cancellation. Save a blank gender to confirm NULL is allowed. A blank or removed place must produce the original database error while retaining both choices.

47. In **TekuciRacun**, select each account status from the drop-down and confirm edit preselection. Keep entering the owner JMBG manually. Test a closed account with a valid closing date, then missing/inconsistent dates and a blank status. Verify original Oracle errors, rollback and retained form values. The existing local account checks also cover the selector, four remaining text fields and direct status binding.

48. In **Zaposlenje**, enter an existing JMBG and choose a named employer and employment type. Leave the copied employer name blank to demonstrate Oracle insert-trigger initialization. Reopen the saved row: JMBG must be readonly, the employer selector disabled and employment type still selectable. Verify type changes, cancellation, original database errors and selection retention after a rejected write.

49. In **PodatakOPrimanju**, choose the bank and employer by name and enter JMBG manually. Confirm that Raiffeisen selects DA/NE flags, another bank selects NE/NE, and cash DA clears bank/account and selects Raiffeisen NE. Save and check 1/0 values in Oracle. Reopen each payment mode, test both flags manually, cancel a transition, and verify original account/ownership/employment errors and retained selections after a rejected save.

50. In **ZahtevZaKredit**, choose loan type, currency and information profile by name, enter the account and income ID manually, and save. Check stored IDs and owner-JMBG copying. Reopen to verify preselection and modify the three choices without changing identity fields. Test cancellation, blank/stale options, original Oracle errors, lookup read failures and refreshed profile descriptions.

51. In **Odluka**, choose repayment method, analyst, committee president, final status and place by name, while typing the request number manually. Save and check stored IDs and trigger-populated status name. Reopen for preselection, test an ordinary edit and a status change, and attempt a direct copy edit after reselecting the same status. Test cancellation, optional/required blanks, stale references and original Oracle error display.

52. In **UgovorOKreditu**, choose currency, place, authorized signer and loan type by name while entering the decision number manually. Save with empty copied names and verify trigger initialization. Reopen for preselection, reselect the same signer before trying a direct name change, then choose another signer and verify both copied names refresh. Test cancellation, blank/stale references and original Oracle error display.

53. In **PlanOtplate**, enter the contract number manually and choose a signer and currency by name. Save and check their stored IDs, then reopen to verify preselection and change both choices. Test a missing/invalid reference and confirm the original Oracle error, rollback and retained form values.

54. In **StavkaPlana**, enter annuity `15000` and principal `11320.31`; interest should display `3679.69` and remain read-only. Change either amount on an existing row and save to verify the stored difference. Choose a description, then try custom text and an empty description. Submit an invalid source amount to confirm the original database error and retained input. The horizontal comparison-table forms remain independent.

55. In **StavkaStanjaDuga**, enter the plan ID manually and choose a debt type by name. Save, reopen to check preselection, then choose another type and verify its copied name after saving. Reselecting the same type must not bypass the existing copied-name protection. An empty or deleted type still reaches Oracle, displays its original error and retains the form input after rollback.

56. In **Mesto**, enter an unused place ID and name, then select a municipality by name. Save and reopen to check preselection; change the municipality and verify the stored ID. New or renamed municipalities appear the next time the form opens. An empty or deleted municipality still reaches Oracle for its original error handling and rollback.

57. In **OpsteInformacije**, select a loan type, currency, repayment term and amount range by their descriptions. Leave copied bounds empty on insert; after saving, check that the database filled them. Reopen to check preselection, change the term and verify the refreshed bounds after saving. Reselecting the same term must preserve the direct-copy guard. Empty or stale references still reach Oracle and retain the form input on failure.

58. Choose an existing **Kategorija korisnika** or type a new category in the same drop-down. Save and reopen to verify the text and updated list. An empty category still reaches the database's NOT NULL constraint and retains the form input on failure; no additional database objects are required.

59. In **Klijent_V_Pre**, choose a named place and `M` or `Z` on insert, then reopen to check preselection and change both choices. Blank gender remains optional; a blank or deleted place is checked by Oracle and keeps form input on failure. Verify that saving changes only the comparison table, independently of `Klijent` and the split client tables/view.

60. In **Klijent_V_Detalji**, enter the JMBG of an existing basic client and choose a place and gender. Save, reopen to check preselection, then change both choices. Blank gender remains optional; invalid place/basic references are handled by Oracle. Detail edits appear in the joined view while the original and comparison client tables remain independent.

61. In **Klijent_V_Pun**, choose a named place and `M` or `Z` when adding a client. Reopen to check preselection and change both choices. Saving must still send one INSERT/UPDATE to the view; existing INSTEAD OF triggers write the fragments. Check optional blank gender and a failed save to confirm rollback and retained choices.

## Verification

The existing 179 local checks also verify the repayment-plan selectors: both real selection events update raw IDs, edits preselect stored options, the contract number remains a text entry, and missing/invalid references still produce database errors with rollback and retained input. The plan's existing insert/edit/delete, primary-key and detail-reference checks continue to pass. Confirm the selectors through the live Oracle plan form.

Contract-selector verification passes 179 local checks, including earlier scenarios and four new selector scenarios. It covers four catalogs, duplicate signer names, manual decision entry, real combo selection, bound IDs, edit preselection, unchanged signer/copy omission, direct-copy protection, changed-signer refresh, cancellation, required/stale choices, lookup failures and refreshed labels. Local fixtures simulate signer-copy behavior; confirm Oracle's actual triggers and constraints through the live contract form.

Decision-selector verification passes 175 local checks, including earlier scenarios and six new scenarios. It covers five catalogs, duplicate staff/status names, manual request entry, real combo selection, bound IDs, preselection, optional repayment method, required/stale references, lookup failures and empty catalogs. It also verifies that selecting an unchanged status does not bypass copy protection, status changes still refresh the copy, and cancellation/rollback retain the expected data. Local fixtures simulate status-copy behavior; confirm the actual Oracle triggers through the live decision form.

Loan-request selector verification passes 169 local checks, including earlier scenarios and six new selector scenarios. It covers three named catalogs, duplicate profile descriptions, raw-ID binding on insert/update, preselection, cancellation, unchanged account/JMBG assignment omission, required/stale choices, partial lookup failures, empty catalogs and refreshed descriptions. The local profile fixture now uses the existing full schema and script-24 seed data; the separate general-information checks also pass 101 scenarios. Native Oracle owner-copy and identity enforcement still require the live form demonstration.

Income-selector verification passes 163 local checks, including earlier scenarios and six new scenarios. It exercises bank/employer catalogs, duplicate names, DA/NE-to-1/0 bindings, Raiffeisen/other-bank/cash transitions, manual-flag linking, edit preselection, editable income employment references, cancellation, original database/commit errors, rollback and selection retention, missing/empty catalogs, bank renaming and ID-based Raiffeisen identification. Local fixtures do not execute Oracle's native salary-account validation or derived-value triggers; confirm these through the live form.

Employment-selector verification passes 157 local checks, including earlier scenarios and six new selector scenarios. It covers named/sorted employers, identical names, MB strings with leading zeroes, actual combo selection, employment-type values, fixed keys on edit, type changes, cancellation, NULL/legacy types, blank/stale selections, lookup errors, refreshed names and empty catalogs. Local fixtures test the UI/SQL behavior; confirm native employment-copy triggers through the live Oracle form.

The owner confirmed the employer selector against Oracle. Client place/gender verification passes 151 local checks, including previous CRUD/graph/analytics/lookup scenarios and seven client-selector scenarios. It verifies actual Tk selection events, M/Z bindings, edit preselection, original-key targeting, cancellation, optional NULL gender, preservation of nonstandard stored values, blank/stale-place database errors, rollback and input retention, refreshed names, lookup failures and empty catalogs. These checks use local database fixtures; confirm both selectors through the live Oracle client form.

Employer place-selector verification passes 144 local checks, including earlier CRUD/graph/analytics scenarios and seven selector scenarios. It exercises actual Tk combobox selection events, duplicate place names, raw-ID binding on insert/update, edit preselection, cancellation, blank/stale selections rejected by database constraints, rollback/input retention, refreshed labels, lookup errors and an empty catalog. The checks use local database fixtures; confirm the selector through the existing Oracle connection.

The owner confirmed the combined monthly/yearly interface against Oracle. TOP-3 verification passes 137 local checks: earlier CRUD/graph and unified-report scenarios plus six new scenarios. These cover SQL-side ranking and row limits, equal-total ordering, rounded percentages, zero denominators, fewer/empty results, switching between five and six columns, refresh, failed switches in both directions, bound-year errors, and read-only state isolation. Local hierarchy-result fixtures replace native Oracle analytics during these checks; confirm the TOP-3 SELECT through the live menu.

The owner confirmed the hybrid loan-request report against Oracle. Combined income-report verification passes 123 local checks, including earlier CRUD/graph scenarios and eight income-report scenarios. It covers per-income aggregation, partial/all-NULL monthly values, decimal rounding, missing monthly records, distinct connection/income employers, stable paging, bound input, refresh, error recovery and four independent read-only windows. Local relational fixtures stand in for native GRAPH_TABLE matching; the new hybrid income SELECT still needs confirmation through the live Oracle menu.

The owner confirmed native indirect graph execution against Oracle. Hybrid-request verification passes 115 local checks, including the earlier graph/CRUD scenarios and eight report scenarios. It checks final-client joins, two currencies, path/request multiplicity, direct exclusion, bound input, stable paging, relational refresh, no-request results, error recovery and independent read-only windows. The test adapter uses relational graph fixtures and does not execute Oracle's native GRAPH_TABLE engine; confirm the hybrid SELECT through the live menu.

The owner confirmed common-employer graph execution against Oracle. Combined direct/indirect interface verification passes 107 local checks: the existing CRUD checks, seven common-employer scenarios and seven indirect-search scenarios. It covers fixed path roles, direct exclusion, multiple/historical paths, stable paging, bound inputs, refresh, errors, separate windows and shared connection ownership. The local adapter uses relational fixtures instead of Oracle's native GRAPH_TABLE operator; confirm native indirect execution through the live menu.

The owner confirmed full-client-view CRUD against Oracle. Common-employer search verification passes 100 local checks, including seven graph interface scenarios and the existing CRUD suite. These check native GRAPH_TABLE SQL and bindings, local relationship results, paging, empty/quoted inputs, error recovery, refresh, main-window isolation and shared-connection ownership. The local adapter substitutes relational fixtures for the GRAPH_TABLE operator, so it does not execute or verify Oracle's native property graph engine. Confirm that final query through the live menu.

The owner confirmed detail-fragment CRUD against Oracle. Full-view verification checks SQL directed only to the view and local INSTEAD OF trigger equivalents for paired insert, split update, protected JMBG, ordered delete, second-write failure and transaction rollback. The local adapter reports matched view rows because SQLite's own DML row counts differ; production row counts still come directly from python-oracledb. Actual Oracle triggers, error codes and row counts must be confirmed through the live menu.

The owner confirmed basic-fragment CRUD against Oracle. Detail-fragment verification covers the two-step basic/detail workflow, seven-field CRUD, leading zeroes, dates and NULLs, original-key updates, both foreign keys, duplicate/required/length errors, rollback and independent detail deletion. Local verification uses a joined view to check displayed values; native Oracle behavior must still be confirmed through the live menu.

The owner confirmed vertical comparison-table CRUD against Oracle. Basic-fragment checks reuse the three-field person-record GUI flow with text JMBG keys, leading zeroes, required/length errors, rollback and detail-reference protection. Local verification models the detail relationship and joined-name display; actual Oracle constraints still require confirmation through the live menu.

The owner confirmed partitioned schedule-table CRUD against Oracle. The vertical comparison table uses the existing client form and SQL execution path. Local verification checks client CRUD, original-JMBG targeting, leading zeroes, date/NULL handling, errors, rollback and pagination, with an explicit independence check against the original client table. Confirm native Oracle constraints through the live menu.

The owner confirmed ordinary comparison-table CRUD against Oracle. The partitioned-table interface reuses the schedule-item GUI checks for all fourteen fields, composite-key changes, rollback and pagination, with independence checks for both other schedule tables. A local fixture can model rejection of an across-partition date update; native Oracle routing, partition movement and error codes must be confirmed against the live database.

The owner confirmed general-information CRUD against Oracle. The horizontal comparison table reuses the schedule-item GUI checks, including fourteen fields, composite-key updates/deletes, date/decimal values, database errors, rollback and 200-row paging. Local verification also checks independence from the original schedule table. Native Oracle constraints still need confirmation through the live menu.

The owner confirmed amount-range CRUD against Oracle. General-information verification passes 101 local checks, including the existing 93 checks and eight added interface scenarios. These cover blank-copy insertion, unchanged-term/copy omission, direct-copy guard errors, term changes, source-bound propagation, atomic rollback, all four lookup references and request-protected deletion. A local adapter simulates BEFORE triggers and a fixture trigger models source propagation; actual Oracle trigger/package execution must still be confirmed through the live menus above.

The owner confirmed repayment-term CRUD against Oracle. Loan-amount-range verification reuses the three-field GUI checks for decimal numeric values, required/duplicate/range errors, original-ID updates, rollback and general-information references. These are local interface checks; verify native Oracle constraints through the live application.

The owner confirmed municipality CRUD against Oracle. Repayment-term checks reuse the existing three-field GUI flow with numeric bounds, range/required/duplicate errors, referenced-ID protection and transaction rollback. A local fixture models propagation of both bounds into general-information rows; actual Oracle trigger/package execution still needs confirmation through the live application.

The owner confirmed place CRUD against Oracle. Municipality verification reuses the existing lookup GUI checks for insert/update/delete, invalid input, rollback, repeated names and protection of municipality references from places. Local adapters do not verify native Oracle execution; confirm these operations through the live application.

The owner confirmed bank CRUD against Oracle. The place extension reuses the existing CRUD forms and database error/transaction handling. Local verification covers the place-to-municipality relationship and protection of places referenced by other tables; confirm native constraints against the live Oracle database through the application.

The owner confirmed currency CRUD against Oracle. Bank verification reuses the existing three-field GUI checks for text codes, name changes, invalid input, rollback and income-reference protection. Local adapters do not execute Oracle-specific salary-account triggers; confirm live Oracle behavior through the application.

The owner confirmed loan-type CRUD against Oracle. Currency checks reuse the existing three-field GUI flow with currency constraints, including unique codes, original-ID updates, rollback and protection of referenced currencies. Local adapters do not execute the live Oracle database; confirm native constraints through the application.

The owner confirmed committee-chair CRUD against Oracle. The loan-type extension reuses the existing two-field lookup forms and transaction/error handling. Local verification uses the existing lookup GUI checks with loan-type constraints and references; real Oracle constraints must also be confirmed through the application.

The owner confirmed credit-analyst CRUD against Oracle. The committee-chair extension reuses the existing CRUD forms and SQL execution path. Local verification uses the existing person-record GUI checks for chair insert/update/delete, quoted and Unicode names, invalid input, rollback and decision-reference protection. These checks use a local adapter; live Oracle operations still need confirmation through the application.

The owner confirmed repayment-method CRUD against Oracle. Credit-analyst local checks cover the three-field menu/form, Unicode and quoted names, updates by original ID, cancellation, literal `NULL`, duplicate/required/numeric/length errors, name changes preserving decision references, rollback after commit failure and referenced-ID/delete protection. At that stage, the suite passed 93 local checks. These use a local adapter, not the live Oracle instance; verify the real Oracle constraints through the application.

The project owner confirmed the initial connection and employer viewer against Oracle Database `23.26.3.0.0`, using `BP3_NOVI` in `FREEPDB1`.

The table menu, employer and client CRUD operations, transaction/error handling and pagination were checked locally before and after splitting the application into four modules, using real Tkinter widgets, source data fixtures and SQLite adapters for Oracle expressions. The employment extension generalizes key bindings to handle both single and composite primary keys. Existing column definitions and CRUD behavior are preserved. The pagination test includes more than 100,000 client rows and verifies that only 200 are returned to the interface per page. Local tests do not execute Oracle triggers or verify Oracle-specific error codes; live operations must also be confirmed against the existing Oracle instance.

The account extension is checked with the same local setup, including both date fields, account number and owner changes, CHECK/NOT NULL/PK/FK failures, commit/rollback and protected-account deletion. Account SQL and all pre-existing Oracle triggers must also be confirmed against the live database.

The owner confirmed that account CRUD works against the existing Oracle database. Employment checks use the same local setup and cover eight editable fields on insert, read-only JMBG/employer fields on edit, both dates, composite-key targeting, shared client/employer rows, duplicate pairs, foreign keys, rollback and dependent-income deletion failures. A fixture trigger checks the UI's response to a protected-copy error; it does not execute or replace the Oracle employment triggers. Verify their name-copy and propagation behavior using the Oracle demonstration steps above.

The owner also confirmed employment CRUD and its read-only edit keys against Oracle. Income checks use real Tkinter widgets and the local adapter to cover numeric IDs/amounts, nullable cash fields, three payment combinations, composite employment/bank foreign keys, payment constraints, unchanged derived-field omission, changed-field database errors, commit/rollback and dependent-record protection. Fixture guards model the UI-facing rejection of derived-field assignments; Oracle account ownership/checksum checks, insert initialization and calculation procedures still require a live Oracle demonstration.

The owner confirmed income CRUD against Oracle. Monthly-income local checks cover all five fields, editable keys on insert/read-only keys on edit, targeting by the original three-part key, preservation of neighboring rows, nullable/decimal amounts, duplicate/required-key/FK/month-range/numeric errors, cancellation, commit and rollback. The local adapter does not execute the Oracle calculation triggers; confirm their effects using the monthly-income demonstration above.

Loan-request checks cover twelve editable fields, numeric and NULL handling, optional account/JMBG assignments, primary key changes, lookup foreign keys, unique income use, matching account/income identity, rollback, delete cancellation/success and a dependent decision's foreign key. The local adapter simulates the relevant BEFORE-trigger owner copying and protection to test the interface's SQL and error handling. It does not execute Oracle property graph objects, triggers or procedures; demonstrate their actual behavior against the live Oracle instance using the steps above.

The owner confirmed request CRUD against Oracle. Decision local checks cover fourteen editable fields, date/decimal/NULL round trips, optional status assignments, copy replacement/protection in the fixture, status changes, required/unique/foreign key errors, primary key changes, rollback, delete cancellation/success and contract reference protection. The adapter simulates the relevant status BEFORE triggers to exercise the interface; the actual Oracle name-copy and source-name cascade triggers require a live demonstration.

The owner confirmed decision CRUD against Oracle. Contract local checks cover fifteen editable fields, three date round trips and optional NULL, numeric amounts, signer optional assignments, simulated copy replacement/protection, signer changes, required/unique/foreign key/check errors, original-key updates, rollback, deletion cancellation/success and a dependent plan. The adapter simulates the relevant signer BEFORE triggers for interface checks; actual Oracle signer copying and source-name propagation still require the live demonstration above.

Repayment-plan local checks cover eleven editable fields, date/decimal round trips, multiple plans per contract, original-key updates, preservation of another plan, duplicate/required/numeric/date/check/foreign key errors, commit failure, delete cancellation/success and separate schedule/debt dependency failures. The local adapter validates interface behavior; verify the actual Oracle constraints and effects on the existing analytical views against the live database.

The owner confirmed repayment-plan CRUD against Oracle. Schedule-item local checks cover fourteen fields, automatic interest calculation, both-key targeting and changes, date/decimal/quoted-text values, NULL versus literal `NULL`, period zero, negative flows, primary/foreign key and required/format/range/length errors, rollback, delete cancellation/success, preservation of peer rows and 200-row paging over 252 items. These are interface checks with the local adapter; confirm the Oracle constraints and effects on analytic queries against the live database. No schedule calculation triggers or procedures are added by this extension.

The owner confirmed schedule-item CRUD against Oracle. Debt-item local checks cover an initially empty table, five editable fields, composite-key updates/deletes, numeric values, optional type/name assignments, simulated copy population/protection, type changes, zero amount, required/duplicate/foreign key/range errors, rollback, delete cancellation/success and preservation of peer rows. The adapter simulates the relevant BEFORE triggers to test interface behavior; demonstrate actual Oracle copy and source-name cascade behavior against the live database.

The owner confirmed debt-item CRUD against Oracle. Debt-type local checks cover two editable fields, numeric/original-ID updates, quoted names, literal `NULL`, cancellation, duplicate/required/numeric/length errors, referenced-type protection and deletion of an unused type. A SQLite fixture trigger models source-name propagation for checking that the interface sends only one source UPDATE and that rollback undoes both source and copies. Confirm the actual Oracle trigger/package behavior using the live menu demonstration above.

The owner confirmed debt-type CRUD against Oracle. Signer local checks cover three editable fields, numeric/original-ID updates, Unicode and quoted names, literal `NULL`, cancellation, duplicate/required/numeric/length errors, contract/plan reference protection and unused-signer deletion. A fixture trigger models name propagation to multiple contracts and checks that commit failure rolls back source and copies. The interface sends one source UPDATE; demonstrate the actual Oracle trigger/package behavior through the live signer/contract menus.

The owner confirmed signer CRUD against Oracle. Final-status local checks cover two editable fields, numeric/original-ID updates, quoted names, literal `NULL`, cancellation, duplicate/required/numeric/length errors, referenced-status protection and unused-status deletion. A fixture trigger models source-name propagation to multiple decisions and checks rollback of source and copies if commit fails. The interface sends one source UPDATE; verify the actual Oracle trigger/package behavior through the live status/decision menus.

The owner confirmed final-status CRUD against Oracle. Repayment-method local checks cover two editable fields, numeric/original-ID updates, quoted names, literal `NULL`, cancellation, duplicate ID/name, required/numeric/length errors, preservation of decision ID references after a rename, rollback, referenced-method protection and unused-method deletion. These are interface checks with the local adapter; confirm the actual Oracle constraints through the live menus above.
