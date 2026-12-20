import tkinter as tk
from datetime import datetime
from tkinter import messagebox, ttk

import database
from tables import TABLES


class DatabaseApp:
    def __init__(self, root):
        self.root = root
        self.connection = None
        self.graph_window = None
        self.indirect_graph_window = None
        self.hybrid_requests_window = None
        self.hybrid_income_window = None
        self.collection_window = None
        self.averages_procedure_window = None
        self.latest_income_procedure_window = None
        self.current_table = "Poslodavac"
        self.row_values = {}
        self.page = 0
        self.page_size = 200
        self.total_rows = 0
        self.root.title("Oracle BP3 - Povezivanje")
        self.root.geometry("560x330")
        self.root.minsize(520, 310)
        self.root.protocol("WM_DELETE_WINDOW", self.close)

        self.dsn = tk.StringVar(value="localhost:1521/FREEPDB1")
        self.username = tk.StringVar(value="BP3_NOVI")
        self.password = tk.StringVar()
        self.status = tk.StringVar(value="Unesi podatke za postojeću Oracle bazu.")
        self.table_title = tk.StringVar()
        self.page_text = tk.StringVar()
        self.show_login()

    def show_login(self):
        self.login_frame = ttk.Frame(self.root, padding=24)
        self.login_frame.pack(fill="both", expand=True)
        self.login_frame.columnconfigure(1, weight=1)
        ttk.Label(
            self.login_frame, text="Povezivanje sa Oracle bazom",
            font=("Segoe UI", 15, "bold"),
        ).grid(row=0, column=0, columnspan=2, sticky="w", pady=(0, 22))

        fields = (
            ("Adresa baze (host:port/servis)", self.dsn),
            ("Oracle korisnik", self.username),
            ("Lozinka", self.password),
        )
        for row, (label, variable) in enumerate(fields, start=1):
            ttk.Label(self.login_frame, text=label).grid(
                row=row, column=0, sticky="w", padx=(0, 14), pady=7
            )
            entry = ttk.Entry(
                self.login_frame, textvariable=variable,
                show="*" if variable is self.password else "",
            )
            entry.grid(row=row, column=1, sticky="ew", pady=7)
            if variable is self.password:
                self.password_entry = entry

        self.connect_button = ttk.Button(
            self.login_frame, text="Poveži se", command=self.connect
        )
        self.connect_button.grid(row=4, column=1, sticky="e", pady=(14, 0))
        ttk.Label(self.login_frame, textvariable=self.status, wraplength=490).grid(
            row=5, column=0, columnspan=2, sticky="w", pady=(14, 0)
        )
        self.root.bind("<Return>", self.connect)
        self.password_entry.focus_set()

    def connect(self, event=None):
        self.connect_button.state(["disabled"])
        self.status.set("Povezivanje je u toku...")
        self.root.configure(cursor="watch")
        self.root.update_idletasks()
        try:
            self.connection = database.connect(
                user=self.username.get(), password=self.password.get(),
                dsn=self.dsn.get(),
            )
        except database.Error as error:
            self.status.set("Povezivanje nije uspelo. Proveri poruku baze.")
            self.connect_button.state(["!disabled"])
            self.show_error(error)
            self.password_entry.focus_set()
            return
        finally:
            self.password.set("")
            self.root.configure(cursor="")

        self.root.unbind("<Return>")
        self.login_frame.destroy()
        self.show_main_window()
        self.select_table("Poslodavac")

    def show_main_window(self):
        self.root.geometry("1240x700")
        self.root.minsize(900, 480)
        menu = tk.Menu(self.root)
        self.tables_menu = tk.Menu(menu, tearoff=False)
        for name in TABLES:
            self.tables_menu.add_command(
                label=name, command=lambda name=name: self.select_table(name)
            )
        menu.add_cascade(label="Tabele", menu=self.tables_menu)
        self.procedures_menu = tk.Menu(menu, tearoff=False)
        self.procedures_menu.add_command(
            label="Osveži proseke primanja", command=self.show_averages_procedure
        )
        self.procedures_menu.add_command(
            label="Osveži poslednje primanje", command=self.show_latest_income_procedure
        )
        menu.add_cascade(label="Procedure", menu=self.procedures_menu)
        self.graphs_menu = tk.Menu(menu, tearoff=False)
        self.graphs_menu.add_command(
            label="Zajednički poslodavac", command=self.show_common_employers
        )
        self.graphs_menu.add_command(
            label="Posredne veze", command=self.show_indirect_connections
        )
        self.graphs_menu.add_command(
            label="Zahtevi posredno povezanih klijenata", command=self.show_hybrid_requests
        )
        self.graphs_menu.add_command(
            label="Prosečna primanja povezanih klijenata", command=self.show_hybrid_income
        )
        menu.add_cascade(label="Grafovske pretrage", menu=self.graphs_menu)
        self.analytics_menu = tk.Menu(menu, tearoff=False)
        self.analytics_menu.add_command(
            label="Planirana naplata", command=self.show_collection
        )
        menu.add_cascade(label="Analitička obrada", menu=self.analytics_menu)
        menu.add_command(label="Izlaz", command=self.close)
        self.root.configure(menu=menu)

        frame = ttk.Frame(self.root, padding=16)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(0, weight=1)
        frame.rowconfigure(1, weight=1)
        toolbar = ttk.Frame(frame)
        toolbar.grid(row=0, column=0, sticky="ew", pady=(0, 12))
        toolbar.columnconfigure(0, weight=1)
        ttk.Label(
            toolbar, textvariable=self.table_title, font=("Segoe UI", 17, "bold")
        ).grid(row=0, column=0, sticky="w")

        ttk.Button(toolbar, text="Dodaj", command=self.add_record).grid(
            row=0, column=1, padx=(0, 6)
        )
        ttk.Button(toolbar, text="Izmeni", command=self.edit_record).grid(
            row=0, column=2, padx=(0, 6)
        )
        ttk.Button(toolbar, text="Obriši", command=self.delete_record).grid(
            row=0, column=3, padx=(0, 6)
        )
        self.refresh_button = ttk.Button(toolbar, text="Osveži", command=self.refresh)
        self.refresh_button.grid(row=0, column=4, sticky="e")

        table_frame = ttk.Frame(frame)
        table_frame.grid(row=1, column=0, sticky="nsew")
        table_frame.columnconfigure(0, weight=1)
        table_frame.rowconfigure(0, weight=1)
        self.table = ttk.Treeview(table_frame, show="headings", selectmode="browse")
        self.table.grid(row=0, column=0, sticky="nsew")
        vertical = ttk.Scrollbar(table_frame, orient="vertical", command=self.table.yview)
        horizontal = ttk.Scrollbar(table_frame, orient="horizontal", command=self.table.xview)
        vertical.grid(row=0, column=1, sticky="ns")
        horizontal.grid(row=1, column=0, sticky="ew")
        self.table.configure(yscrollcommand=vertical.set, xscrollcommand=horizontal.set)

        pager = ttk.Frame(frame)
        pager.grid(row=2, column=0, sticky="ew", pady=(10, 0))
        self.previous_button = ttk.Button(pager, text="Prethodna", command=self.previous_page)
        self.previous_button.pack(side="left")
        ttk.Label(pager, textvariable=self.page_text).pack(side="left", padx=14)
        self.next_button = ttk.Button(pager, text="Sledeća", command=self.next_page)
        self.next_button.pack(side="left")
        ttk.Label(
            frame, text=f"Korisnik: {self.username.get()}    |    {self.dsn.get()}"
        ).grid(row=3, column=0, sticky="w", pady=(12, 4))
        ttk.Label(frame, textvariable=self.status).grid(row=4, column=0, sticky="w")
        self.root.bind("<F5>", self.refresh)

    def show_common_employers(self):
        if self.graph_window is None or not self.graph_window.winfo_exists():
            self.graph_window = CommonEmployerSearch(self.root, self.connection)
        self.graph_window.lift()
        self.graph_window.jmbg_entry.focus_set()

    def show_indirect_connections(self):
        if self.indirect_graph_window is None or not self.indirect_graph_window.winfo_exists():
            self.indirect_graph_window = IndirectConnectionSearch(self.root, self.connection)
        self.indirect_graph_window.lift()
        self.indirect_graph_window.jmbg_entry.focus_set()

    def show_hybrid_requests(self):
        if self.hybrid_requests_window is None or not self.hybrid_requests_window.winfo_exists():
            self.hybrid_requests_window = HybridRequestSearch(self.root, self.connection)
        self.hybrid_requests_window.lift()
        self.hybrid_requests_window.jmbg_entry.focus_set()

    def show_hybrid_income(self):
        if self.hybrid_income_window is None or not self.hybrid_income_window.winfo_exists():
            self.hybrid_income_window = HybridIncomeSearch(self.root, self.connection)
        self.hybrid_income_window.lift()
        self.hybrid_income_window.jmbg_entry.focus_set()

    def show_collection(self):
        if self.collection_window is None or not self.collection_window.winfo_exists():
            self.collection_window = CollectionReportWindow(self.root, self.connection)
        self.collection_window.lift()
        self.collection_window.year_entry.focus_set()

    def show_averages_procedure(self):
        if self.averages_procedure_window is None or not self.averages_procedure_window.winfo_exists():
            self.averages_procedure_window = IncomeAveragesProcedureWindow(self.root, self.connection)
        self.averages_procedure_window.lift()
        self.averages_procedure_window.income_id_entry.focus_set()

    def show_latest_income_procedure(self):
        if self.latest_income_procedure_window is None or not self.latest_income_procedure_window.winfo_exists():
            self.latest_income_procedure_window = LatestIncomeProcedureWindow(self.root, self.connection)
        self.latest_income_procedure_window.lift()
        self.latest_income_procedure_window.income_id_entry.focus_set()

    def select_table(self, name):
        self.current_table = name
        config = TABLES[name]
        self.page = 0
        self.total_rows = 0
        self.table_title.set(config["title"])
        self.root.title(f"Oracle BP3 - {config['title']}")
        for item in self.table.get_children():
            self.table.delete(item)
        self.row_values.clear()
        self.table.configure(columns=[column[0] for column in config["columns"]])
        for column, heading, width in config["columns"]:
            self.table.heading(column, text=heading)
            self.table.column(
                column, width=width, minwidth=width,
                stretch=column in ("naziv", "ulica", "prezime"), anchor="w",
            )
        self.page_text.set("Učitavanje...")
        self.previous_button.state(["disabled"])
        self.next_button.state(["disabled"])
        self.refresh()

    def refresh(self, event=None):
        self.refresh_button.state(["disabled"])
        self.root.configure(cursor="watch")
        self.root.update_idletasks()
        try:
            rows, total, page, page_count = database.fetch_page(
                self.connection, self.current_table, self.page, self.page_size
            )
        except database.Error as error:
            self.status.set("Podaci nisu osveženi. Proveri poruku baze.")
            self.show_error(error)
            return False
        finally:
            self.refresh_button.state(["!disabled"])
            self.root.configure(cursor="")

        self.page = page
        self.total_rows = total
        for item in self.table.get_children():
            self.table.delete(item)
        self.row_values.clear()
        for row in rows:
            values = ["NULL" if value is None else str(value) for value in row]
            item = self.table.insert("", "end", values=values)
            self.row_values[item] = row
        self.page_text.set(f"Strana {page + 1} od {page_count}    |    Ukupno redova: {total}")
        self.previous_button.state(["!disabled"] if page > 0 else ["disabled"])
        self.next_button.state(["!disabled"] if page + 1 < page_count else ["disabled"])
        self.status.set(
            f"Prikazano redova: {len(rows)}    |    "
            f"Poslednje učitavanje: {datetime.now():%H:%M:%S}"
        )
        return True

    def previous_page(self):
        if self.page > 0:
            previous = self.page
            self.page -= 1
            if not self.refresh():
                self.page = previous

    def next_page(self):
        if (self.page + 1) * self.page_size < self.total_rows:
            previous = self.page
            self.page += 1
            if not self.refresh():
                self.page = previous

    def get_selected_record(self):
        selected = self.table.selection()
        if not selected:
            messagebox.showinfo("Izbor reda", "Prvo označi red u tabeli.", parent=self.root)
            return None
        return self.row_values[selected[0]]

    def add_record(self):
        self.open_record_form()

    def edit_record(self):
        record = self.get_selected_record()
        if record is not None:
            self.open_record_form(record)

    def get_key_parameters(self, table_name, record):
        config = TABLES[table_name]
        values = dict(zip((column[0] for column in config["columns"]), record))
        # Kod slozenog kljuca koristimo sve njegove delove.
        return {f"key_{name}": values[name] for name in config["key_fields"]}

    def open_record_form(self, record=None):
        places = []
        employers = []
        banks = []
        request_lookups = {field: [] for field in ("idVrsteKredita", "idValute", "idInformacija")}
        decision_lookups = {field: [] for field in ("idNacinaOtplate", "idAnaliticara", "idPredsednika", "idStatusa", "idMesta")}
        contract_lookups = {field: [] for field in ("idValute", "idMesta", "idPotpisnika", "idVrsteKredita")}
        plan_lookups = {field: [] for field in ("idPotpisnika", "idValute")}
        debt_types = []
        municipalities = []
        general_information_lookups = {field: [] for field in ("idVrsteKredita", "idValute", "idRoka", "idIznosa", "kategorijaKorisnika")}
        has_place_lookup = self.current_table in ("Poslodavac", "Klijent", "Klijent_V_Pre", "Klijent_V_Detalji", "Klijent_V_Pun")
        try:
            if has_place_lookup:
                places = database.fetch_places(self.connection)
            elif self.current_table in ("Zaposlenje", "PodatakOPrimanju"):
                employers = database.fetch_employers(self.connection)
                if self.current_table == "PodatakOPrimanju":
                    banks = database.fetch_banks(self.connection)
            elif self.current_table == "ZahtevZaKredit":
                request_lookups = database.fetch_request_lookups(self.connection)
            elif self.current_table == "Odluka":
                decision_lookups = database.fetch_decision_lookups(self.connection)
            elif self.current_table == "UgovorOKreditu":
                contract_lookups = database.fetch_contract_lookups(self.connection)
            elif self.current_table == "PlanOtplate":
                plan_lookups = database.fetch_plan_lookups(self.connection)
            elif self.current_table == "StavkaStanjaDuga":
                debt_types = database.fetch_debt_types(self.connection)
            elif self.current_table == "Mesto":
                municipalities = database.fetch_municipalities(self.connection)
            elif self.current_table == "OpsteInformacije":
                general_information_lookups = database.fetch_general_information_lookups(self.connection)
        except database.Error as error:
            self.show_error(error)
        self.form_table = self.current_table
        config = TABLES[self.form_table]
        self.original_key = (
            self.get_key_parameters(self.form_table, record) if record is not None else None
        )
        self.form = tk.Toplevel(self.root)
        self.form.title(f"{self.form_table} - {'Unos' if record is None else 'Izmena'}")
        height = 170 + len(config["columns"]) * 35
        form_width = 760 if self.form_table in ("ZahtevZaKredit", "Odluka", "UgovorOKreditu", "PlanOtplate", "OpsteInformacije") else 600
        self.form.geometry(f"{form_width}x{height}")
        self.form.minsize(form_width - 40, height)
        self.form.transient(self.root)
        frame = ttk.Frame(self.form, padding=20)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(1, weight=1)
        self.form_values = {}
        self.form_widgets = {}
        self.form_option_values = {}
        self.original_values = {}
        if self.form_table == "ZahtevZaKredit":
            self.request_lookup_labels = {
                "idVrsteKredita": {
                    str(key): f"{name} (ID: {key})"
                    for key, name in request_lookups["idVrsteKredita"]
                },
                "idValute": {
                    str(key): f"{code} - {name} (ID: {key})"
                    for key, code, name in request_lookups["idValute"]
                },
                "idInformacija": {
                    str(key): f"{category} (ID: {key})"
                    for key, category in request_lookups["idInformacija"]
                },
            }
            self.request_lookup_ids = {
                field: {"": "", **{label: key for key, label in labels.items()}}
                for field, labels in self.request_lookup_labels.items()
            }
            self.request_lookup_choices = {}
        if self.form_table == "Odluka":
            self.decision_lookup_labels = {
                "idNacinaOtplate": {
                    str(key): f"{name} (ID: {key})"
                    for key, name in decision_lookups["idNacinaOtplate"]
                },
                "idAnaliticara": {
                    str(key): f"{first_name} {last_name} (ID: {key})"
                    for key, first_name, last_name in decision_lookups["idAnaliticara"]
                },
                "idPredsednika": {
                    str(key): f"{first_name} {last_name} (ID: {key})"
                    for key, first_name, last_name in decision_lookups["idPredsednika"]
                },
                "idStatusa": {
                    str(key): f"{name} (ID: {key})"
                    for key, name in decision_lookups["idStatusa"]
                },
                "idMesta": {
                    str(key): f"{name} (ID: {key})"
                    for key, name in decision_lookups["idMesta"]
                },
            }
            self.decision_lookup_ids = {
                field: {"": "", **{label: key for key, label in labels.items()}}
                for field, labels in self.decision_lookup_labels.items()
            }
            self.decision_lookup_choices = {}
        if self.form_table == "UgovorOKreditu":
            self.contract_lookup_labels = {
                "idValute": {
                    str(key): f"{code} - {name} (ID: {key})"
                    for key, code, name in contract_lookups["idValute"]
                },
                "idMesta": {
                    str(key): f"{name} (ID: {key})"
                    for key, name in contract_lookups["idMesta"]
                },
                "idPotpisnika": {
                    str(key): f"{first_name} {last_name} (ID: {key})"
                    for key, first_name, last_name in contract_lookups["idPotpisnika"]
                },
                "idVrsteKredita": {
                    str(key): f"{name} (ID: {key})"
                    for key, name in contract_lookups["idVrsteKredita"]
                },
            }
            self.contract_lookup_ids = {
                field: {"": "", **{label: key for key, label in labels.items()}}
                for field, labels in self.contract_lookup_labels.items()
            }
            self.contract_lookup_choices = {}
        if self.form_table == "PlanOtplate":
            self.plan_lookup_labels = {
                "idPotpisnika": {
                    str(key): f"{first_name} {last_name} (ID: {key})"
                    for key, first_name, last_name in plan_lookups["idPotpisnika"]
                },
                "idValute": {
                    str(key): f"{code} - {name} (ID: {key})"
                    for key, code, name in plan_lookups["idValute"]
                },
            }
            self.plan_lookup_ids = {
                field: {"": "", **{label: key for key, label in labels.items()}}
                for field, labels in self.plan_lookup_labels.items()
            }
            self.plan_lookup_choices = {}
        if self.form_table == "OpsteInformacije":
            self.general_information_lookup_labels = {
                "idVrsteKredita": {
                    str(key): f"{name} (ID: {key})"
                    for key, name in general_information_lookups["idVrsteKredita"]
                },
                "idValute": {
                    str(key): f"{code} - {name} (ID: {key})"
                    for key, code, name in general_information_lookups["idValute"]
                },
                "idRoka": {
                    str(key): f"{minimum} - {maximum} meseci (ID: {key})"
                    for key, minimum, maximum in general_information_lookups["idRoka"]
                },
                "idIznosa": {
                    str(key): f"{minimum} - {maximum} (ID: {key})"
                    for key, minimum, maximum in general_information_lookups["idIznosa"]
                },
            }
            self.general_information_lookup_ids = {
                field: {"": "", **{label: key for key, label in labels.items()}}
                for field, labels in self.general_information_lookup_labels.items()
            }
            self.general_information_lookup_choices = {}
        if self.form_table == "PodatakOPrimanju":
            self.income_flag_labels = {"": "", "0": "NE", "1": "DA"}
            self.income_flag_codes = {label: code for code, label in self.income_flag_labels.items()}
            self.income_flag_choices = {}
        for index, (name, label, width) in enumerate(config["columns"]):
            value = record[index] if record is not None else None
            variable = tk.StringVar(master=self.form, value="" if value is None else str(value))
            self.form_values[name] = variable
            self.original_values[name] = variable.get()
            if name in config["date_fields"]:
                label += " (DD.MM.YYYY)"
            if has_place_lookup and name == "idMesta":
                label = "Mesto"
            elif self.form_table in ("Zaposlenje", "PodatakOPrimanju") and name == "mbPoslodavca":
                label = "Poslodavac"
            elif self.form_table == "PodatakOPrimanju":
                label = {
                    "idBanke": "Banka",
                    "racunURaiffeisen": "Račun u Raiffeisen banci",
                    "isplataGotovine": "Isplata gotovine",
                }.get(name, label)
            elif self.form_table == "ZahtevZaKredit":
                label = {
                    "idVrsteKredita": "Vrsta kredita",
                    "idValute": "Valuta",
                    "idInformacija": "Opšte informacije",
                }.get(name, label)
            elif self.form_table == "Odluka":
                label = {
                    "idNacinaOtplate": "Način otplate",
                    "idAnaliticara": "Kreditni analitičar",
                    "idPredsednika": "Predsednik odbora",
                    "idStatusa": "Konačni status",
                    "idMesta": "Mesto",
                }.get(name, label)
            elif self.form_table == "UgovorOKreditu":
                label = {
                    "idValute": "Valuta",
                    "idMesta": "Mesto",
                    "idPotpisnika": "Ovlašćeni potpisnik",
                    "idVrsteKredita": "Vrsta kredita",
                }.get(name, label)
            elif self.form_table == "PlanOtplate":
                label = {
                    "idPotpisnika": "Ovlašćeni potpisnik",
                    "idValute": "Valuta",
                }.get(name, label)
            elif self.form_table == "OpsteInformacije":
                label = {
                    "idVrsteKredita": "Vrsta kredita",
                    "idValute": "Valuta",
                    "idRoka": "Rok otplate",
                    "idIznosa": "Raspon iznosa",
                }.get(name, label)
            elif self.form_table == "StavkaStanjaDuga" and name == "idVrsteDuga":
                label = "Vrsta duga"
            elif self.form_table == "Mesto" and name == "idOpstine":
                label = "Opština"
            ttk.Label(frame, text=label).grid(
                row=index, column=0, sticky="w", padx=(0, 14), pady=7
            )
            if has_place_lookup and name == "idMesta":
                self.place_labels = {
                    str(place_id): f"{place_name} (ID: {place_id})"
                    for place_id, place_name in places
                }
                self.place_ids = {label: place_id for place_id, label in self.place_labels.items()}
                self.place_ids[""] = ""
                self.place_choice = tk.StringVar(master=self.form)
                entry = ttk.Combobox(
                    frame, textvariable=self.place_choice,
                    values=("", *self.place_labels.values()), state="normal",
                )
                self.form_option_values[name] = self.place_ids
                entry.bind("<<ComboboxSelected>>", self.select_place)
                variable.trace_add("write", self.update_place_label)
                self.update_place_label()
            elif self.form_table in ("Klijent", "Klijent_V_Pre", "Klijent_V_Detalji", "Klijent_V_Pun") and name == "pol":
                self.gender_labels = {"": "", "M": "M", "Z": "Z"}
                self.gender_codes = {label: code for code, label in self.gender_labels.items()}
                self.gender_choice = tk.StringVar(master=self.form)
                entry = ttk.Combobox(
                    frame, textvariable=self.gender_choice,
                    values=tuple(self.gender_codes), state="normal",
                )
                self.form_option_values[name] = self.gender_codes
                entry.bind("<<ComboboxSelected>>", self.select_client_gender)
                variable.trace_add("write", self.update_client_gender_label)
                self.update_client_gender_label()
            elif self.form_table == "TekuciRacun" and name == "statusRacuna":
                entry = ttk.Combobox(
                    frame, textvariable=variable,
                    values=("", "AKTIVAN", "BLOKIRAN", "ZATVOREN"), state="normal",
                )
            elif self.form_table in ("Zaposlenje", "PodatakOPrimanju") and name == "mbPoslodavca":
                self.employer_labels = {
                    str(employer_id): f"{employer_name} (MB: {employer_id})"
                    for employer_id, employer_name in employers
                }
                self.employer_ids = {label: employer_id for employer_id, label in self.employer_labels.items()}
                self.employer_ids[""] = ""
                self.employer_choice = tk.StringVar(master=self.form)
                entry = ttk.Combobox(
                    frame, textvariable=self.employer_choice,
                    values=("", *self.employer_labels.values()), state="normal",
                )
                self.form_option_values[name] = self.employer_ids
                entry.bind("<<ComboboxSelected>>", self.select_employer)
                variable.trace_add("write", self.update_employer_label)
                self.update_employer_label()
            elif self.form_table == "Zaposlenje" and name == "vrstaRadnogOdnosa":
                entry = ttk.Combobox(
                    frame, textvariable=variable,
                    values=("", "Na neodredjeno", "Na odredjeno"), state="normal",
                )
            elif self.form_table == "PodatakOPrimanju" and name == "idBanke":
                self.bank_labels = {
                    str(bank_id): f"{bank_name} (ID: {bank_id})"
                    for bank_id, bank_name in banks
                }
                self.bank_ids = {label: bank_id for bank_id, label in self.bank_labels.items()}
                self.bank_ids[""] = ""
                self.bank_choice = tk.StringVar(master=self.form)
                entry = ttk.Combobox(
                    frame, textvariable=self.bank_choice,
                    values=("", *self.bank_labels.values()), state="normal",
                )
                self.form_option_values[name] = self.bank_ids
                entry.bind("<<ComboboxSelected>>", self.select_income_bank)
                variable.trace_add("write", self.update_income_bank_label)
                self.update_income_bank_label()
            elif self.form_table == "PodatakOPrimanju" and name in ("racunURaiffeisen", "isplataGotovine"):
                choice = tk.StringVar(master=self.form)
                self.income_flag_choices[name] = choice
                entry = ttk.Combobox(
                    frame, textvariable=choice,
                    values=tuple(self.income_flag_codes), state="normal",
                )
                self.form_option_values[name] = self.income_flag_codes
                entry.bind("<<ComboboxSelected>>", lambda event, field=name: self.select_income_flag(field))
                variable.trace_add("write", lambda *args, field=name: self.update_income_flag_label(field))
                self.update_income_flag_label(name)
            elif self.form_table == "ZahtevZaKredit" and name in self.request_lookup_labels:
                choice = tk.StringVar(master=self.form)
                self.request_lookup_choices[name] = choice
                entry = ttk.Combobox(
                    frame, textvariable=choice,
                    values=tuple(self.request_lookup_ids[name]), state="normal",
                )
                self.form_option_values[name] = self.request_lookup_ids[name]
                entry.bind("<<ComboboxSelected>>", lambda event, field=name: self.select_request_lookup(field))
                variable.trace_add("write", lambda *args, field=name: self.update_request_lookup_label(field))
                self.update_request_lookup_label(name)
            elif self.form_table == "Odluka" and name in self.decision_lookup_labels:
                choice = tk.StringVar(master=self.form)
                self.decision_lookup_choices[name] = choice
                entry = ttk.Combobox(
                    frame, textvariable=choice,
                    values=tuple(self.decision_lookup_ids[name]), state="normal",
                )
                self.form_option_values[name] = self.decision_lookup_ids[name]
                entry.bind("<<ComboboxSelected>>", lambda event, field=name: self.select_decision_lookup(field))
                variable.trace_add("write", lambda *args, field=name: self.update_decision_lookup_label(field))
                self.update_decision_lookup_label(name)
            elif self.form_table == "UgovorOKreditu" and name in self.contract_lookup_labels:
                choice = tk.StringVar(master=self.form)
                self.contract_lookup_choices[name] = choice
                entry = ttk.Combobox(
                    frame, textvariable=choice,
                    values=tuple(self.contract_lookup_ids[name]), state="normal",
                )
                self.form_option_values[name] = self.contract_lookup_ids[name]
                entry.bind("<<ComboboxSelected>>", lambda event, field=name: self.select_contract_lookup(field))
                variable.trace_add("write", lambda *args, field=name: self.update_contract_lookup_label(field))
                self.update_contract_lookup_label(name)
            elif self.form_table == "PlanOtplate" and name in self.plan_lookup_labels:
                choice = tk.StringVar(master=self.form)
                self.plan_lookup_choices[name] = choice
                entry = ttk.Combobox(
                    frame, textvariable=choice,
                    values=tuple(self.plan_lookup_ids[name]), state="normal",
                )
                self.form_option_values[name] = self.plan_lookup_ids[name]
                entry.bind("<<ComboboxSelected>>", lambda event, field=name: self.select_plan_lookup(field))
                variable.trace_add("write", lambda *args, field=name: self.update_plan_lookup_label(field))
                self.update_plan_lookup_label(name)
            elif self.form_table == "OpsteInformacije" and name == "kategorijaKorisnika":
                entry = ttk.Combobox(
                    frame, textvariable=variable,
                    values=("", *general_information_lookups["kategorijaKorisnika"]),
                )
            elif self.form_table == "OpsteInformacije" and name in self.general_information_lookup_labels:
                choice = tk.StringVar(master=self.form)
                self.general_information_lookup_choices[name] = choice
                entry = ttk.Combobox(
                    frame, textvariable=choice,
                    values=tuple(self.general_information_lookup_ids[name]), state="normal",
                )
                self.form_option_values[name] = self.general_information_lookup_ids[name]
                entry.bind("<<ComboboxSelected>>", lambda event, field=name: self.select_general_information_lookup(field))
                variable.trace_add("write", lambda *args, field=name: self.update_general_information_lookup_label(field))
                self.update_general_information_lookup_label(name)
            elif self.form_table == "StavkaPlana" and name == "opis":
                entry = ttk.Combobox(
                    frame, textvariable=variable,
                    values=("", "Redovna rata kredita", "Isplata kredita", "Buduca rata po izmenjenom roku"),
                )
            elif self.form_table == "StavkaStanjaDuga" and name == "idVrsteDuga":
                self.debt_type_labels = {
                    str(key): f"{name} (ID: {key})" for key, name in debt_types
                }
                self.debt_type_ids = {"": "", **{label: key for key, label in self.debt_type_labels.items()}}
                self.debt_type_choice = tk.StringVar(master=self.form)
                entry = ttk.Combobox(
                    frame, textvariable=self.debt_type_choice,
                    values=tuple(self.debt_type_ids), state="normal",
                )
                self.form_option_values[name] = self.debt_type_ids
                entry.bind("<<ComboboxSelected>>", self.select_debt_type)
                variable.trace_add("write", self.update_debt_type_label)
                self.update_debt_type_label()
            elif self.form_table == "Mesto" and name == "idOpstine":
                self.municipality_labels = {
                    str(key): f"{name} (ID: {key})" for key, name in municipalities
                }
                self.municipality_ids = {"": "", **{label: key for key, label in self.municipality_labels.items()}}
                self.municipality_choice = tk.StringVar(master=self.form)
                entry = ttk.Combobox(
                    frame, textvariable=self.municipality_choice,
                    values=tuple(self.municipality_ids), state="normal",
                )
                self.form_option_values[name] = self.municipality_ids
                entry.bind("<<ComboboxSelected>>", self.select_municipality)
                variable.trace_add("write", self.update_municipality_label)
                self.update_municipality_label()
            else:
                entry = ttk.Entry(frame, textvariable=variable)
            self.form_widgets[name] = entry
            entry.grid(row=index, column=1, sticky="ew", pady=7)
            if index == 0:
                entry.focus_set()
        ttk.Label(
            frame,
            text="Liste su predlozi. Za ručni izbor veze unesi ID/MB; za DA/NE možeš uneti i 1/0.",
            wraplength=form_width - 60,
        ).grid(row=len(config["columns"]), column=0, columnspan=2, sticky="w", pady=(12, 0))
        buttons = ttk.Frame(frame)
        buttons.grid(row=len(config["columns"]) + 1, column=0, columnspan=2, sticky="e", pady=(16, 0))
        ttk.Button(buttons, text="Odustani", command=self.form.destroy).pack(side="left", padx=(0, 8))
        self.save_button = ttk.Button(buttons, text="Sačuvaj", command=self.save_record)
        self.save_button.pack(side="left")
        self.form.grab_set()

    def select_place(self, event=None):
        value = self.place_choice.get()
        self.form_values["idMesta"].set(self.place_ids.get(value, value))

    def update_place_label(self, *args):
        place_id = self.form_values["idMesta"].get()
        label = self.place_labels.get(place_id, place_id)
        self.place_choice.set(label)

    def select_client_gender(self, event=None):
        value = self.gender_choice.get()
        self.form_values["pol"].set(self.gender_codes.get(value, value))

    def update_client_gender_label(self, *args):
        code = self.form_values["pol"].get()
        self.gender_choice.set(self.gender_labels.get(code, code))

    def select_employer(self, event=None):
        value = self.employer_choice.get()
        self.form_values["mbPoslodavca"].set(self.employer_ids.get(value, value))

    def update_employer_label(self, *args):
        employer_id = self.form_values["mbPoslodavca"].get()
        label = self.employer_labels.get(employer_id, employer_id)
        self.employer_choice.set(label)

    def select_income_bank(self, event=None):
        value = self.bank_choice.get()
        self.form_values["idBanke"].set(self.bank_ids.get(value, value))

    def update_income_bank_label(self, *args):
        bank_id = self.form_values["idBanke"].get()
        self.bank_choice.set(self.bank_labels.get(bank_id, bank_id))

    def update_income_flag_label(self, field):
        code = self.form_values[field].get()
        self.income_flag_choices[field].set(self.income_flag_labels.get(code, code))

    def select_income_flag(self, field):
        value = self.income_flag_choices[field].get()
        self.form_values[field].set(self.income_flag_codes.get(value, value))

    def select_request_lookup(self, field):
        label = self.request_lookup_choices[field].get()
        self.form_values[field].set(self.request_lookup_ids[field].get(label, label))

    def update_request_lookup_label(self, field):
        key = self.form_values[field].get()
        self.request_lookup_choices[field].set(
            self.request_lookup_labels[field].get(key, key)
        )

    def select_decision_lookup(self, field):
        label = self.decision_lookup_choices[field].get()
        self.form_values[field].set(self.decision_lookup_ids[field].get(label, label))

    def update_decision_lookup_label(self, field):
        key = self.form_values[field].get()
        self.decision_lookup_choices[field].set(
            self.decision_lookup_labels[field].get(key, key)
        )

    def select_contract_lookup(self, field):
        label = self.contract_lookup_choices[field].get()
        self.form_values[field].set(self.contract_lookup_ids[field].get(label, label))

    def update_contract_lookup_label(self, field):
        key = self.form_values[field].get()
        self.contract_lookup_choices[field].set(
            self.contract_lookup_labels[field].get(key, key)
        )

    def select_plan_lookup(self, field):
        label = self.plan_lookup_choices[field].get()
        self.form_values[field].set(self.plan_lookup_ids[field].get(label, label))

    def update_plan_lookup_label(self, field):
        key = self.form_values[field].get()
        self.plan_lookup_choices[field].set(
            self.plan_lookup_labels[field].get(key, key)
        )

    def select_debt_type(self, event=None):
        value = self.debt_type_choice.get()
        self.form_values["idVrsteDuga"].set(self.debt_type_ids.get(value, value))

    def update_debt_type_label(self, *args):
        key = self.form_values["idVrsteDuga"].get()
        self.debt_type_choice.set(self.debt_type_labels.get(key, key))

    def select_municipality(self, event=None):
        value = self.municipality_choice.get()
        self.form_values["idOpstine"].set(self.municipality_ids.get(value, value))

    def update_municipality_label(self, *args):
        key = self.form_values["idOpstine"].get()
        self.municipality_choice.set(self.municipality_labels.get(key, key))

    def select_general_information_lookup(self, field):
        label = self.general_information_lookup_choices[field].get()
        self.form_values[field].set(self.general_information_lookup_ids[field].get(label, label))

    def update_general_information_lookup_label(self, field):
        key = self.form_values[field].get()
        self.general_information_lookup_choices[field].set(
            self.general_information_lookup_labels[field].get(key, key)
        )

    def save_record(self):
        config = TABLES[self.form_table]
        # Prosledjujemo vrednosti bez provera poslovnih pravila u aplikaciji.
        parameters = {}
        for name, widget in self.form_widgets.items():
            value = widget.get()
            parameters[name] = self.form_option_values.get(name, {}).get(value, value)
        if self.original_key is None:
            sql = config["insert"]
        else:
            sql = config["update"]
            parameters.update(self.original_key)
            optional_updates = []
            # Kolone iz ovog spiska navodimo u UPDATE-u samo ako su izmenjene.
            for name, assignment in config.get("optional_updates", {}).items():
                if parameters[name] == self.original_values[name]:
                    parameters.pop(name)
                else:
                    optional_updates.append(", " + assignment)
            sql = sql.replace("{optional_updates}", "".join(optional_updates))
        self.save_button.state(["disabled"])
        try:
            changed = self.execute_change(sql, parameters, parent=self.form)
        finally:
            self.save_button.state(["!disabled"])
        if changed is None:
            return
        self.form.destroy()
        self.refresh()
        if changed == 0:
            messagebox.showinfo(
                "Rezultat izmene", "Nijedan red nije izmenjen. Zapis možda više ne postoji.",
                parent=self.root,
            )
        else:
            messagebox.showinfo("Sačuvano", "Podaci su sačuvani u bazi.", parent=self.root)

    def delete_record(self):
        record = self.get_selected_record()
        if record is None:
            return
        name = self.current_table
        parameters = self.get_key_parameters(name, record)
        key_text = ", ".join(
            f"{field}={parameters[f'key_{field}']}" for field in TABLES[name]["key_fields"]
        )
        confirmed = messagebox.askyesno(
            "Brisanje zapisa", f"Obrisati zapis iz {name} sa ključem {key_text}?", parent=self.root
        )
        if not confirmed:
            return
        changed = self.execute_change(TABLES[name]["delete"], parameters)
        if changed is not None:
            self.refresh()
            messagebox.showinfo("Rezultat brisanja", f"Broj obrisanih redova: {changed}.", parent=self.root)

    def execute_change(self, sql, parameters, parent=None):
        self.root.configure(cursor="watch")
        self.root.update_idletasks()
        try:
            return database.execute_change(self.connection, sql, parameters)
        except database.Error as error:
            try:
                database.rollback(self.connection)
            except database.Error as rollback_error:
                self.show_error(rollback_error, parent=parent)
            self.status.set("Greška pri upisu. Proveri poruku baze.")
            self.show_error(error, parent=parent)
            return None
        finally:
            self.root.configure(cursor="")

    def show_error(self, error, parent=None):
        messagebox.showerror("Poruka Oracle baze ili drajvera", str(error), parent=parent or self.root)

    def close(self):
        try:
            if self.connection is not None:
                database.close(self.connection)
        except database.Error as error:
            self.show_error(error)
        finally:
            self.root.destroy()


class IncomeProcedureWindow(tk.Toplevel):
    def __init__(self, parent, connection, *, procedure_name, heading, explanation, columns, execute):
        super().__init__(parent)
        self.connection = connection
        self.execute = execute
        self.title(f"Procedure - {procedure_name}")
        self.geometry("760x330")
        self.minsize(700, 310)
        self.income_id = tk.StringVar(master=self)
        self.result_context = tk.StringVar(master=self, value="Procedura još nije pokrenuta.")
        self.status = tk.StringVar(master=self, value="Unesi ID i klikni Pokreni.")

        frame = ttk.Frame(self, padding=16)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(0, weight=1)
        ttk.Label(
            frame, text=heading, font=("Segoe UI", 17, "bold")
        ).grid(row=0, column=0, sticky="w", pady=(0, 16))
        controls = ttk.Frame(frame)
        controls.grid(row=1, column=0, sticky="ew", pady=(0, 12))
        ttk.Label(controls, text="ID podatka o primanju").pack(side="left", padx=(0, 10))
        self.income_id_entry = ttk.Entry(controls, textvariable=self.income_id, width=22)
        self.income_id_entry.pack(side="left", padx=(0, 12))
        self.run_button = ttk.Button(controls, text="Pokreni", command=self.run)
        self.run_button.pack(side="left")
        ttk.Label(
            frame, text=explanation,
            wraplength=710,
        ).grid(row=2, column=0, sticky="w", pady=(0, 12))
        ttk.Label(frame, textvariable=self.result_context).grid(row=3, column=0, sticky="w", pady=(0, 8))
        self.table = ttk.Treeview(
            frame, columns=[name for name,label,width in columns], show="headings", height=1
        )
        self.table.grid(row=4, column=0, sticky="ew")
        for name, label, width in columns:
            self.table.heading(name, text=label)
            self.table.column(name, width=width, minwidth=width, anchor="w")
        ttk.Label(frame, textvariable=self.status, wraplength=710).grid(
            row=5, column=0, sticky="w", pady=(12, 0)
        )
        self.income_id_entry.bind("<Return>", self.run)

    def run(self, event=None):
        self.run_button.state(["disabled"])
        self.configure(cursor="watch")
        self.update_idletasks()
        try:
            row = self.execute(self.connection, self.income_id.get())
        except database.Error as error:
            try:
                database.rollback(self.connection)
            except database.Error as rollback_error:
                messagebox.showerror("Poruka Oracle baze ili drajvera", str(rollback_error), parent=self)
            self.status.set("Poziv nije uspeo. Prethodno prikazani rezultat nije promenjen.")
            messagebox.showerror("Poruka Oracle baze ili drajvera", str(error), parent=self)
            return False
        finally:
            self.configure(cursor="")
            self.run_button.state(["!disabled"])

        for item in self.table.get_children():
            self.table.delete(item)
        self.table.insert("", "end", values=["NULL" if value is None else str(value) for value in row])
        self.result_context.set(f"Sačuvani rezultat za ID: {row[0]}.")
        self.status.set("Procedura je uspešno izvršena i promene su sačuvane u bazi.")
        return True


class IncomeAveragesProcedureWindow(IncomeProcedureWindow):
    def __init__(self, parent, connection):
        super().__init__(
            parent, connection,
            procedure_name="osvezi_proseke_primanja",
            heading="Osveži proseke primanja",
            explanation="Prosek računa baza za tri potpuna, uzastopna meseca. Ako uslovi nisu ispunjeni, rezultat je NULL.",
            columns=(
                ("idPodatkaOPrimanju", "ID podatka o primanju", 180),
                ("prosecnaBrutoZarada", "Prosečna bruto zarada", 240),
                ("prosecnaNetoZarada", "Prosečna neto zarada", 240),
            ),
            execute=database.refresh_income_averages,
        )


class LatestIncomeProcedureWindow(IncomeProcedureWindow):
    def __init__(self, parent, connection):
        super().__init__(
            parent, connection,
            procedure_name="osvezi_poslednje_primanje",
            heading="Osveži poslednje primanje",
            explanation="Najnoviji period određuje baza prema godini i mesecu. Ako nema primanja ili je poslednji neto iznos NULL, rezultat je NULL.",
            columns=(
                ("idPodatkaOPrimanju", "ID podatka o primanju", 180),
                ("poslednjiNetoIznos", "Poslednji neto iznos", 480),
            ),
            execute=database.refresh_latest_income,
        )


class GraphSearchWindow(tk.Toplevel):
    def __init__(self, parent, connection, *, title, heading, columns, fetch_page, row_label="veza"):
        super().__init__(parent)
        self.connection = connection
        self.fetch_page = fetch_page
        self.row_label = row_label
        self.title(title)
        self.geometry("1180x620")
        self.minsize(900, 420)
        self.jmbg = tk.StringVar(master=self)
        self.result_context = tk.StringVar(master=self, value="Unesi JMBG i pokreni pretragu.")
        self.page_text = tk.StringVar(master=self)
        self.status = tk.StringVar(master=self)
        self.applied_jmbg = None
        self.page = 0
        self.page_size = 200
        self.page_count = 1
        self.total_rows = 0
        self.row_values = {}

        frame = ttk.Frame(self, padding=16)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(0, weight=1)
        frame.rowconfigure(3, weight=1)
        ttk.Label(
            frame, text=heading,
            font=("Segoe UI", 17, "bold"),
        ).grid(row=0, column=0, sticky="w", pady=(0, 16))
        controls = ttk.Frame(frame)
        controls.grid(row=1, column=0, sticky="ew", pady=(0, 12))
        ttk.Label(controls, text="JMBG početnog klijenta").pack(side="left", padx=(0, 10))
        self.jmbg_entry = ttk.Entry(controls, textvariable=self.jmbg, width=24)
        self.jmbg_entry.pack(side="left", padx=(0, 12))
        self.search_button = ttk.Button(controls, text="Pretraži", command=self.search)
        self.search_button.pack(side="left", padx=(0, 6))
        self.refresh_button = ttk.Button(controls, text="Osveži", command=self.refresh)
        self.refresh_button.pack(side="left")
        ttk.Label(frame, textvariable=self.result_context).grid(row=2, column=0, sticky="w", pady=(0, 8))

        table_frame = ttk.Frame(frame)
        table_frame.grid(row=3, column=0, sticky="nsew")
        table_frame.columnconfigure(0, weight=1)
        table_frame.rowconfigure(0, weight=1)
        self.table = ttk.Treeview(
            table_frame, columns=[column[0] for column in columns],
            show="headings", selectmode="browse",
        )
        self.table.grid(row=0, column=0, sticky="nsew")
        for name, label, width in columns:
            self.table.heading(name, text=label)
            self.table.column(name, width=width, minwidth=width, anchor="w")
        vertical = ttk.Scrollbar(table_frame, orient="vertical", command=self.table.yview)
        horizontal = ttk.Scrollbar(table_frame, orient="horizontal", command=self.table.xview)
        vertical.grid(row=0, column=1, sticky="ns")
        horizontal.grid(row=1, column=0, sticky="ew")
        self.table.configure(yscrollcommand=vertical.set, xscrollcommand=horizontal.set)

        pager = ttk.Frame(frame)
        pager.grid(row=4, column=0, sticky="ew", pady=(10, 0))
        self.previous_button = ttk.Button(pager, text="Prethodna", command=self.previous_page)
        self.previous_button.pack(side="left")
        ttk.Label(pager, textvariable=self.page_text).pack(side="left", padx=14)
        self.next_button = ttk.Button(pager, text="Sledeća", command=self.next_page)
        self.next_button.pack(side="left")
        self.previous_button.state(["disabled"])
        self.next_button.state(["disabled"])
        ttk.Label(frame, textvariable=self.status).grid(row=5, column=0, sticky="w", pady=(8, 0))
        self.jmbg_entry.bind("<Return>", self.search)
        self.bind("<F5>", self.refresh)

    def search(self, event=None):
        return self.load_page(self.jmbg.get(), 0)

    def refresh(self, event=None):
        if self.applied_jmbg is None:
            return self.search()
        return self.load_page(self.applied_jmbg, self.page)

    def load_page(self, jmbg, page):
        self.search_button.state(["disabled"])
        self.refresh_button.state(["disabled"])
        self.previous_button.state(["disabled"])
        self.next_button.state(["disabled"])
        self.configure(cursor="watch")
        self.update_idletasks()
        try:
            rows, total, loaded_page, page_count = self.fetch_page(
                self.connection, jmbg, page, self.page_size
            )
        except database.Error as error:
            self.status.set("Pretraga nije uspela. Proveri poruku baze.")
            messagebox.showerror("Poruka Oracle baze ili drajvera", str(error), parent=self)
            return False
        finally:
            self.configure(cursor="")
            self.search_button.state(["!disabled"])
            self.refresh_button.state(["!disabled"])
            self.previous_button.state(["!disabled"] if self.page > 0 else ["disabled"])
            self.next_button.state(["!disabled"] if self.page + 1 < self.page_count else ["disabled"])

        self.applied_jmbg = jmbg
        self.page = loaded_page
        self.page_count = page_count
        self.total_rows = total
        for item in self.table.get_children():
            self.table.delete(item)
        self.row_values.clear()
        for row in rows:
            values = ["NULL" if value is None else str(value) for value in row]
            item = self.table.insert("", "end", values=values)
            self.row_values[item] = row
        self.result_context.set(f"Rezultati za JMBG: {jmbg}")
        self.page_text.set(f"Strana {loaded_page + 1} od {page_count}    |    Ukupno {self.row_label}: {total}")
        self.status.set(
            f"Prikazano {self.row_label}: {len(rows)}" if total else "Nema pronađenih rezultata za ovaj JMBG."
        )
        self.previous_button.state(["!disabled"] if loaded_page > 0 else ["disabled"])
        self.next_button.state(["!disabled"] if loaded_page + 1 < page_count else ["disabled"])
        return True

    def previous_page(self):
        if self.applied_jmbg is not None and self.page > 0:
            self.load_page(self.applied_jmbg, self.page - 1)

    def next_page(self):
        if self.applied_jmbg is not None and self.page + 1 < self.page_count:
            self.load_page(self.applied_jmbg, self.page + 1)


class CommonEmployerSearch(GraphSearchWindow):
    def __init__(self, parent, connection):
        super().__init__(
            parent, connection,
            title="Grafovska pretraga - zajednički poslodavac",
            heading="Klijenti sa zajedničkim poslodavcem",
            columns=(
                ("pocetni_klijent", "Početni klijent", 220),
                ("poslodavac", "Zajednički poslodavac", 300),
                ("mb_poslodavca", "MB poslodavca", 135),
                ("povezani_klijent", "Povezani klijent", 220),
                ("povezani_jmbg", "JMBG povezanog klijenta", 180),
            ),
            fetch_page=database.fetch_common_employers_page,
        )


class IndirectConnectionSearch(GraphSearchWindow):
    def __init__(self, parent, connection):
        super().__init__(
            parent, connection,
            title="Grafovska pretraga - posredne veze",
            heading="Posredne veze preko dva poslodavca",
            columns=(
                ("pocetni_klijent", "Početni klijent", 210),
                ("poslodavac_a", "Prvi poslodavac", 260),
                ("mb_poslodavca_a", "MB prvog poslodavca", 170),
                ("posrednik", "Klijent-posrednik", 210),
                ("posrednik_jmbg", "JMBG posrednika", 170),
                ("poslodavac_b", "Drugi poslodavac", 260),
                ("mb_poslodavca_b", "MB drugog poslodavca", 180),
                ("povezani_klijent", "Povezani klijent", 210),
                ("povezani_jmbg", "JMBG povezanog klijenta", 180),
            ),
            fetch_page=database.fetch_indirect_connections_page,
            row_label="putanja",
        )


class HybridRequestSearch(GraphSearchWindow):
    def __init__(self, parent, connection):
        super().__init__(
            parent, connection,
            title="Grafovska pretraga - zahtevi za kredit",
            heading="Zahtevi za kredit posredno povezanih klijenata",
            columns=(
                ("pocetni_klijent", "Početni klijent", 210),
                ("poslodavac_a", "Prvi poslodavac", 260),
                ("mb_poslodavca_a", "MB prvog poslodavca", 170),
                ("posrednik", "Klijent-posrednik", 210),
                ("posrednik_jmbg", "JMBG posrednika", 170),
                ("poslodavac_b", "Drugi poslodavac", 260),
                ("mb_poslodavca_b", "MB drugog poslodavca", 180),
                ("povezani_klijent", "Povezani klijent", 210),
                ("povezani_jmbg", "JMBG povezanog klijenta", 180),
                ("brojZahteva", "Broj zahteva", 140),
                ("trazeniIznos", "Traženi iznos", 180),
                ("valuta", "Valuta", 100),
            ),
            fetch_page=database.fetch_hybrid_requests_page,
            row_label="redova",
        )


class HybridIncomeSearch(GraphSearchWindow):
    def __init__(self, parent, connection):
        super().__init__(
            parent, connection,
            title="Grafovska pretraga - prosečna primanja",
            heading="Prosečna primanja klijenata sa zajedničkim poslodavcem",
            columns=(
                ("pocetni_klijent", "Početni klijent", 210),
                ("poslodavac", "Zajednički poslodavac", 270),
                ("mb_poslodavca", "MB zajedničkog poslodavca", 210),
                ("povezani_klijent", "Povezani klijent", 210),
                ("povezani_jmbg", "JMBG povezanog klijenta", 180),
                ("idPodatkaOPrimanju", "ID podatka o primanju", 180),
                ("mb_poslodavca_primanja", "MB poslodavca primanja", 200),
                ("broj_iznosa", "Broj neto iznosa", 150),
                ("prosek_evidentiranih", "Prosečan neto iznos (RSD)", 220),
            ),
            fetch_page=database.fetch_hybrid_income_page,
            row_label="redova",
        )


class CollectionReportWindow(tk.Toplevel):
    def __init__(self, parent, connection):
        super().__init__(parent)
        self.connection = connection
        self.reports = {
            "Mesečno": {
                "fetch_rows": database.fetch_monthly_collection,
                "period_label": "Mesec",
                "row_label": "meseci",
            },
            "Godišnje": {
                "fetch_rows": database.fetch_yearly_collection,
                "period_label": "Godina",
                "row_label": "godina",
            },
            "TOP 3 meseca": {
                "fetch_rows": database.fetch_top_months_collection,
                "period_label": "Mesec",
                "row_label": "meseci",
                "interest_share": True,
            },
        }
        self.title("Analitička obrada - planirana naplata")
        self.geometry("1120x560")
        self.minsize(900, 420)
        self.year = tk.StringVar(master=self, value="2027")
        self.mode = tk.StringVar(master=self, value="Mesečno")
        self.applied_year = None
        self.applied_mode = None
        self.row_values = {}
        self.result_context = tk.StringVar(master=self, value="Izaberi godinu i način prikaza. Iznosi su u RSD.")
        self.status = tk.StringVar(master=self, value="Unesi godinu i klikni Prikaži.")

        frame = ttk.Frame(self, padding=16)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(0, weight=1)
        frame.rowconfigure(3, weight=1)
        ttk.Label(
            frame, text="Planirana naplata",
            font=("Segoe UI", 17, "bold"),
        ).grid(row=0, column=0, sticky="w", pady=(0, 16))
        controls = ttk.Frame(frame)
        controls.grid(row=1, column=0, sticky="ew", pady=(0, 12))
        ttk.Label(controls, text="Godina").pack(side="left", padx=(0, 10))
        self.year_entry = ttk.Entry(controls, textvariable=self.year, width=14)
        self.year_entry.pack(side="left", padx=(0, 12))
        ttk.Label(controls, text="Prikaz:").pack(side="left", padx=(0, 6))
        self.mode_buttons = []
        for mode in self.reports:
            button = ttk.Radiobutton(
                controls, text=mode, value=mode, variable=self.mode,
                command=self.show_results,
            )
            button.pack(side="left", padx=(0, 12))
            self.mode_buttons.append(button)
        self.show_button = ttk.Button(controls, text="Prikaži", command=self.show_results)
        self.show_button.pack(side="left", padx=(0, 6))
        self.refresh_button = ttk.Button(controls, text="Osveži", command=self.refresh)
        self.refresh_button.pack(side="left")
        ttk.Label(frame, textvariable=self.result_context).grid(row=2, column=0, sticky="w", pady=(0, 8))

        self.columns = (
            ("period", "Mesec", 130),
            ("broj_rata", "Broj rata", 120),
            ("ukupno_anuiteta", "Ukupno anuiteta (RSD)", 240),
            ("ukupno_glavnice", "Ukupno glavnice (RSD)", 240),
            ("ukupno_kamate", "Ukupno kamate (RSD)", 240),
        )
        table_frame = ttk.Frame(frame)
        table_frame.grid(row=3, column=0, sticky="nsew")
        table_frame.columnconfigure(0, weight=1)
        table_frame.rowconfigure(0, weight=1)
        self.table = ttk.Treeview(
            table_frame, columns=[column[0] for column in self.columns],
            show="headings", selectmode="browse",
        )
        self.table.grid(row=0, column=0, sticky="nsew")
        self.configure_columns(self.reports["Mesečno"])
        vertical = ttk.Scrollbar(table_frame, orient="vertical", command=self.table.yview)
        horizontal = ttk.Scrollbar(table_frame, orient="horizontal", command=self.table.xview)
        vertical.grid(row=0, column=1, sticky="ns")
        horizontal.grid(row=1, column=0, sticky="ew")
        self.table.configure(yscrollcommand=vertical.set, xscrollcommand=horizontal.set)
        ttk.Label(frame, textvariable=self.status).grid(row=4, column=0, sticky="w", pady=(8, 0))
        self.year_entry.bind("<Return>", self.show_results)
        self.bind("<F5>", self.refresh)

    def configure_columns(self, report):
        columns = self.columns
        if report.get("interest_share"):
            columns += (("udeo_kamate_pct", "Udeo kamate (%)", 180),)
        self.table.configure(columns=[column[0] for column in columns])
        for name, label, width in columns:
            self.table.heading(name, text=report["period_label"] if name == "period" else label)
            self.table.column(name, width=width, minwidth=width, anchor="w")

    def show_results(self, event=None):
        return self.load_results(self.year.get(), self.mode.get())

    def refresh(self, event=None):
        if self.applied_year is None:
            return self.show_results()
        return self.load_results(self.applied_year, self.applied_mode)

    def load_results(self, year, mode):
        report = self.reports[mode]
        self.show_button.state(["disabled"])
        self.refresh_button.state(["disabled"])
        for button in self.mode_buttons:
            button.state(["disabled"])
        self.configure(cursor="watch")
        self.update_idletasks()
        try:
            rows = report["fetch_rows"](self.connection, year)
        except database.Error as error:
            self.status.set("Prikaz nije uspeo. Proveri poruku baze.")
            messagebox.showerror("Poruka Oracle baze ili drajvera", str(error), parent=self)
            return False
        finally:
            self.configure(cursor="")
            self.show_button.state(["!disabled"])
            self.refresh_button.state(["!disabled"])
            for button in self.mode_buttons:
                button.state(["!disabled"])

        self.applied_year = year
        self.applied_mode = mode
        self.configure_columns(report)
        for item in self.table.get_children():
            self.table.delete(item)
        self.row_values.clear()
        for row in rows:
            values = ["NULL" if value is None else str(value) for value in row]
            item = self.table.insert("", "end", values=values)
            self.row_values[item] = row
        self.result_context.set(f"{mode} | Godina: {year} | Iznosi u RSD")
        self.status.set(
            f"Prikazano {report['row_label']}: {len(rows)}" if rows else "Nema planirane naplate za izabranu godinu."
        )
        return True
