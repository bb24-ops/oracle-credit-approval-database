import tkinter as tk
from datetime import datetime
from tkinter import messagebox, ttk

import oracledb


EMPLOYERS_SQL = """
    SELECT mbPoslodavca, PIB, naziv,
           TO_CHAR(datumOsnivanja, 'DD.MM.YYYY') AS datumOsnivanja,
           ulica, broj, idMesta
      FROM Poslodavac
     ORDER BY mbPoslodavca
"""

INSERT_EMPLOYER_SQL = """
    INSERT INTO Poslodavac
        (mbPoslodavca, PIB, naziv, datumOsnivanja, ulica, broj, idMesta)
    VALUES
        (:mbPoslodavca, :PIB, :naziv,
         TO_DATE(:datumOsnivanja, 'FXDD.MM.YYYY'), :ulica, :broj,
         TO_NUMBER(:idMesta))
"""

UPDATE_EMPLOYER_SQL = """
    UPDATE Poslodavac
       SET mbPoslodavca = :mbPoslodavca,
           PIB = :PIB,
           naziv = :naziv,
           datumOsnivanja = TO_DATE(:datumOsnivanja, 'FXDD.MM.YYYY'),
           ulica = :ulica,
           broj = :broj,
           idMesta = TO_NUMBER(:idMesta)
     WHERE mbPoslodavca = :original_mb
"""

DELETE_EMPLOYER_SQL = """
    DELETE FROM Poslodavac WHERE mbPoslodavca = :mbPoslodavca
"""


class EmployerApp:
    def __init__(self, root):
        self.root = root
        self.connection = None
        self.employer_rows = {}
        self.root.title("Oracle BP3 - Povezivanje")
        self.root.geometry("560x330")
        self.root.minsize(520, 310)
        self.root.protocol("WM_DELETE_WINDOW", self.close)

        self.dsn = tk.StringVar(value="localhost:1521/FREEPDB1")
        self.username = tk.StringVar(value="BP3_NOVI")
        self.password = tk.StringVar()
        self.status = tk.StringVar(value="Unesi podatke za postojeću Oracle bazu.")

        self.show_login()

    def show_login(self):
        self.login_frame = ttk.Frame(self.root, padding=24)
        self.login_frame.pack(fill="both", expand=True)
        self.login_frame.columnconfigure(1, weight=1)

        ttk.Label(
            self.login_frame,
            text="Povezivanje sa Oracle bazom",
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
                self.login_frame,
                textvariable=variable,
                show="*" if variable is self.password else "",
            )
            entry.grid(row=row, column=1, sticky="ew", pady=7)
            if variable is self.password:
                self.password_entry = entry

        self.connect_button = ttk.Button(
            self.login_frame, text="Poveži se", command=self.connect
        )
        self.connect_button.grid(row=4, column=1, sticky="e", pady=(14, 0))
        ttk.Label(
            self.login_frame, textvariable=self.status, wraplength=490
        ).grid(row=5, column=0, columnspan=2, sticky="w", pady=(14, 0))

        self.root.bind("<Return>", self.connect)
        self.password_entry.focus_set()

    def connect(self, event=None):
        self.connect_button.state(["disabled"])
        self.status.set("Povezivanje je u toku...")
        self.root.configure(cursor="watch")
        self.root.update_idletasks()

        try:
            self.connection = oracledb.connect(
                user=self.username.get(),
                password=self.password.get(),
                dsn=self.dsn.get(),
                tcp_connect_timeout=5,
            )
        except oracledb.Error as error:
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
        self.show_employers()
        self.refresh()

    def show_employers(self):
        self.root.title("Oracle BP3 - Poslodavci")
        self.root.geometry("1180x650")
        self.root.minsize(850, 430)

        frame = ttk.Frame(self.root, padding=16)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(0, weight=1)
        frame.rowconfigure(1, weight=1)

        toolbar = ttk.Frame(frame)
        toolbar.grid(row=0, column=0, sticky="ew", pady=(0, 12))
        toolbar.columnconfigure(0, weight=1)
        ttk.Label(
            toolbar, text="Poslodavci", font=("Segoe UI", 17, "bold")
        ).grid(row=0, column=0, sticky="w")

        ttk.Button(toolbar, text="Dodaj", command=self.add_employer).grid(
            row=0, column=1, padx=(0, 6)
        )
        ttk.Button(toolbar, text="Izmeni", command=self.edit_employer).grid(
            row=0, column=2, padx=(0, 6)
        )
        ttk.Button(toolbar, text="Obriši", command=self.delete_employer).grid(
            row=0, column=3, padx=(0, 6)
        )
        self.refresh_button = ttk.Button(
            toolbar, text="Osveži", command=self.refresh
        )
        self.refresh_button.grid(row=0, column=4, sticky="e")

        table_frame = ttk.Frame(frame)
        table_frame.grid(row=1, column=0, sticky="nsew")
        table_frame.columnconfigure(0, weight=1)
        table_frame.rowconfigure(0, weight=1)

        columns = (
            ("mbPoslodavca", "MB poslodavca", 125),
            ("PIB", "PIB", 110),
            ("naziv", "Naziv", 280),
            ("datumOsnivanja", "Datum osnivanja", 140),
            ("ulica", "Ulica", 220),
            ("broj", "Broj", 75),
            ("idMesta", "ID mesta", 90),
        )
        self.columns = columns
        self.table = ttk.Treeview(
            table_frame,
            columns=[column[0] for column in columns],
            show="headings",
            selectmode="browse",
        )
        for name, heading, width in columns:
            self.table.heading(name, text=heading)
            self.table.column(
                name,
                width=width,
                minwidth=width,
                stretch=name in ("naziv", "ulica"),
                anchor="w",
            )
        self.table.grid(row=0, column=0, sticky="nsew")

        vertical = ttk.Scrollbar(
            table_frame, orient="vertical", command=self.table.yview
        )
        horizontal = ttk.Scrollbar(
            table_frame, orient="horizontal", command=self.table.xview
        )
        vertical.grid(row=0, column=1, sticky="ns")
        horizontal.grid(row=1, column=0, sticky="ew")
        self.table.configure(
            yscrollcommand=vertical.set, xscrollcommand=horizontal.set
        )

        ttk.Label(
            frame,
            text=f"Korisnik: {self.username.get()}    |    {self.dsn.get()}",
        ).grid(row=2, column=0, sticky="w", pady=(12, 4))
        ttk.Label(frame, textvariable=self.status).grid(
            row=3, column=0, sticky="w"
        )
        self.root.bind("<F5>", self.refresh)

    def refresh(self, event=None):
        self.refresh_button.state(["disabled"])
        self.root.configure(cursor="watch")
        self.root.update_idletasks()

        try:
            # Svako osvezavanje cita podatke ponovo iz Oracle baze.
            with self.connection.cursor() as cursor:
                cursor.execute(EMPLOYERS_SQL)
                rows = cursor.fetchall()
        except oracledb.Error as error:
            self.status.set("Podaci nisu osveženi. Proveri poruku baze.")
            self.show_error(error)
            return
        finally:
            self.refresh_button.state(["!disabled"])
            self.root.configure(cursor="")

        for item in self.table.get_children():
            self.table.delete(item)
        self.employer_rows.clear()
        for row in rows:
            values = ["NULL" if value is None else str(value) for value in row]
            item = self.table.insert("", "end", values=values)
            self.employer_rows[item] = row

        self.status.set(
            f"Prikazano redova: {len(rows)}    |    "
            f"Poslednje učitavanje: {datetime.now():%H:%M:%S}"
        )

    def get_selected_employer(self):
        selected = self.table.selection()
        if not selected:
            messagebox.showinfo(
                "Izbor reda", "Prvo označi poslodavca u tabeli.", parent=self.root
            )
            return None
        return self.employer_rows[selected[0]]

    def add_employer(self):
        self.open_employer_form()

    def edit_employer(self):
        employer = self.get_selected_employer()
        if employer is not None:
            self.open_employer_form(employer)

    def open_employer_form(self, employer=None):
        self.original_mb = employer[0] if employer is not None else None
        self.form = tk.Toplevel(self.root)
        self.form.title(
            "Novi poslodavac" if employer is None else "Izmena poslodavca"
        )
        self.form.geometry("580x390")
        self.form.minsize(520, 380)
        self.form.transient(self.root)

        frame = ttk.Frame(self.form, padding=20)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(1, weight=1)
        self.form_values = {}

        for index, (name, label, width) in enumerate(self.columns):
            value = employer[index] if employer is not None else None
            variable = tk.StringVar(
                master=self.form, value="" if value is None else str(value)
            )
            self.form_values[name] = variable
            if name == "datumOsnivanja":
                label += " (DD.MM.YYYY)"
            ttk.Label(frame, text=label).grid(
                row=index, column=0, sticky="w", padx=(0, 14), pady=7
            )
            entry = ttk.Entry(frame, textvariable=variable)
            entry.grid(row=index, column=1, sticky="ew", pady=7)
            if index == 0:
                entry.focus_set()

        buttons = ttk.Frame(frame)
        buttons.grid(row=len(self.columns), column=0, columnspan=2, sticky="e", pady=(16, 0))
        ttk.Button(buttons, text="Odustani", command=self.form.destroy).pack(
            side="left", padx=(0, 8)
        )
        self.save_button = ttk.Button(
            buttons, text="Sačuvaj", command=self.save_employer
        )
        self.save_button.pack(side="left")
        self.form.grab_set()

    def save_employer(self):
        # Prosledjujemo unos; tipove podataka i pravila proverava Oracle.
        parameters = {name: variable.get() for name, variable in self.form_values.items()}
        if self.original_mb is None:
            sql = INSERT_EMPLOYER_SQL
        else:
            sql = UPDATE_EMPLOYER_SQL
            parameters["original_mb"] = self.original_mb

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
                "Rezultat izmene",
                "Nijedan red nije izmenjen. Poslodavac možda više ne postoji.",
                parent=self.root,
            )
        else:
            messagebox.showinfo(
                "Sačuvano", "Podaci o poslodavcu su sačuvani u bazi.", parent=self.root
            )

    def delete_employer(self):
        employer = self.get_selected_employer()
        if employer is None:
            return
        confirmed = messagebox.askyesno(
            "Brisanje poslodavca",
            f"Obrisati poslodavca {employer[2]} ({employer[0]})?",
            parent=self.root,
        )
        if not confirmed:
            return

        changed = self.execute_change(
            DELETE_EMPLOYER_SQL, {"mbPoslodavca": employer[0]}
        )
        if changed is not None:
            self.refresh()
            messagebox.showinfo(
                "Rezultat brisanja", f"Broj obrisanih redova: {changed}.", parent=self.root
            )

    def execute_change(self, sql, parameters, parent=None):
        self.root.configure(cursor="watch")
        self.root.update_idletasks()
        try:
            with self.connection.cursor() as cursor:
                cursor.execute(sql, parameters)
                changed = cursor.rowcount
            # Potvrdjuje se i rad trigera izvrsen istom SQL naredbom.
            self.connection.commit()
            return changed
        except oracledb.Error as error:
            try:
                self.connection.rollback()
            except oracledb.Error as rollback_error:
                self.show_error(rollback_error, parent=parent)
            self.status.set("Greška pri upisu. Proveri poruku baze.")
            self.show_error(error, parent=parent)
            return None
        finally:
            self.root.configure(cursor="")

    def show_error(self, error, parent=None):
        messagebox.showerror(
            "Poruka Oracle baze ili drajvera", str(error), parent=parent or self.root
        )

    def close(self):
        try:
            if self.connection is not None:
                self.connection.close()
        except oracledb.Error as error:
            self.show_error(error)
        finally:
            self.root.destroy()


def main():
    root = tk.Tk()
    EmployerApp(root)
    root.mainloop()


if __name__ == "__main__":
    main()
