import tkinter as tk
from datetime import datetime
from tkinter import messagebox, ttk

import database
from tables import TABLES


class DatabaseApp:
    def __init__(self, root):
        self.root = root
        self.connection = None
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
        self.form_table = self.current_table
        config = TABLES[self.form_table]
        self.original_key = (
            self.get_key_parameters(self.form_table, record) if record is not None else None
        )
        self.form = tk.Toplevel(self.root)
        self.form.title(f"{self.form_table} - {'Unos' if record is None else 'Izmena'}")
        height = 130 + len(config["columns"]) * 35
        self.form.geometry(f"600x{height}")
        self.form.minsize(560, height)
        self.form.transient(self.root)
        frame = ttk.Frame(self.form, padding=20)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(1, weight=1)
        self.form_values = {}
        self.original_values = {}
        for index, (name, label, width) in enumerate(config["columns"]):
            value = record[index] if record is not None else None
            variable = tk.StringVar(master=self.form, value="" if value is None else str(value))
            self.form_values[name] = variable
            self.original_values[name] = variable.get()
            if name in config["date_fields"]:
                label += " (DD.MM.YYYY)"
            ttk.Label(frame, text=label).grid(
                row=index, column=0, sticky="w", padx=(0, 14), pady=7
            )
            entry = ttk.Entry(frame, textvariable=variable)
            if record is not None and name in config.get("readonly_on_edit", ()):
                entry.state(["readonly"])
            entry.grid(row=index, column=1, sticky="ew", pady=7)
            if index == 0:
                entry.focus_set()
        buttons = ttk.Frame(frame)
        buttons.grid(row=len(config["columns"]), column=0, columnspan=2, sticky="e", pady=(16, 0))
        ttk.Button(buttons, text="Odustani", command=self.form.destroy).pack(side="left", padx=(0, 8))
        self.save_button = ttk.Button(buttons, text="Sačuvaj", command=self.save_record)
        self.save_button.pack(side="left")
        self.form.grab_set()

    def save_record(self):
        config = TABLES[self.form_table]
        # Prosledjujemo vrednosti bez provera poslovnih pravila u aplikaciji.
        parameters = {name: variable.get() for name, variable in self.form_values.items()}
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
