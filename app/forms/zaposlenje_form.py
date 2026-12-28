"""Forma Zaposlenje: labele, rucni JMBG i izbor poslodavca i vrste odnosa."""

import tkinter as tk
from tkinter import ttk

import database
from tables import TABLES


# Oznake u formi; zaglavlja i SQL su u table_definitions/zaposlenje.py.
FIELD_LABELS = {
    "JMBG": "JMBG klijenta",
    "mbPoslodavca": "Poslodavac",
    "vrstaRadnogOdnosa": "Vrsta radnog odnosa",
    "pocetakRadnogOdnosa": "Početak radnog odnosa",
    "istekRadnogOdnosa": "Istek radnog odnosa",
    "zanimanje": "Zanimanje",
    "pozicija": "Pozicija",
    "nazivPoslodavca": "Naziv poslodavca",
}

# Lista daje predloge; i dalje je dozvoljen slobodan unos.
EMPLOYMENT_TYPE_OPTIONS = ("", "Na neodredjeno", "Na odredjeno")


class ZaposlenjeForm(tk.Toplevel):
    def __init__(self, app, record=None):
        employers = []
        try:
            employers = database.fetch_employers(app.connection)
        except database.Error as error:
            app.show_error(error)

        super().__init__(app.root)
        self.app = app
        config = TABLES["Zaposlenje"]
        self.title(f"Zaposlenje - {'Unos' if record is None else 'Izmena'}")
        height = 170 + len(config["columns"]) * 35
        self.geometry(f"600x{height}")
        self.minsize(560, height)
        self.transient(app.root)
        frame = ttk.Frame(self, padding=20)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(1, weight=1)

        self.form_values = {}
        self.form_widgets = {}
        app.form = self
        app.form_table = "Zaposlenje"
        app.original_key = app.get_key_parameters("Zaposlenje", record) if record is not None else None
        app.form_values = self.form_values
        app.form_widgets = self.form_widgets
        app.form_option_values = {}
        app.original_values = {}

        for index, (name, column_label, _) in enumerate(config["columns"]):
            value = record[index] if record is not None else None
            variable = tk.StringVar(master=self, value="" if value is None else str(value))
            self.form_values[name] = variable
            app.original_values[name] = variable.get()
            label = FIELD_LABELS.get(name, column_label)
            if name in config["date_fields"]:
                label += " (DD.MM.YYYY)"
            ttk.Label(frame, text=label).grid(row=index, column=0, sticky="w", padx=(0, 14), pady=7)
            if name == "mbPoslodavca":
                entry = self.create_employer_combobox(frame, variable, employers)
            elif name == "vrstaRadnogOdnosa":
                entry = self.create_employment_type_combobox(frame, variable)
            else:
                # JMBG je rucni unos; sve vrednosti proverava baza.
                entry = ttk.Entry(frame, textvariable=variable)
            self.form_widgets[name] = entry
            entry.grid(row=index, column=1, sticky="ew", pady=7)
            if index == 0:
                entry.focus_set()

        ttk.Label(
            frame,
            text="Liste su predlozi. Za ručni izbor veze unesi ID/MB; za DA/NE možeš uneti i 1/0.",
            wraplength=540,
        ).grid(row=len(config["columns"]), column=0, columnspan=2, sticky="w", pady=(12, 0))
        buttons = ttk.Frame(frame)
        buttons.grid(row=len(config["columns"]) + 1, column=0, columnspan=2, sticky="e", pady=(16, 0))
        ttk.Button(buttons, text="Odustani", command=self.destroy).pack(side="left", padx=(0, 8))
        self.save_button = ttk.Button(buttons, text="Sačuvaj", command=self.save_record)
        self.save_button.pack(side="left")
        app.save_button = self.save_button
        self.grab_set()

    def create_employer_combobox(self, frame, variable, employers):
        self.employer_labels = {str(key): f"{name} (MB: {key})" for key, name in employers}
        self.employer_ids = {label: key for key, label in self.employer_labels.items()}
        self.employer_ids[""] = ""
        self.employer_choice = tk.StringVar(master=self)
        entry = ttk.Combobox(
            frame, textvariable=self.employer_choice,
            values=("", *self.employer_labels.values()), state="normal",
        )
        self.app.form_option_values["mbPoslodavca"] = self.employer_ids
        self.app.employer_labels = self.employer_labels
        self.app.employer_ids = self.employer_ids
        self.app.employer_choice = self.employer_choice
        entry.bind("<<ComboboxSelected>>", self.select_employer)
        variable.trace_add("write", self.update_employer_label)
        self.update_employer_label()
        return entry

    def create_employment_type_combobox(self, frame, variable):
        return ttk.Combobox(
            frame, textvariable=variable, values=EMPLOYMENT_TYPE_OPTIONS, state="normal",
        )

    def select_employer(self, event=None):
        value = self.employer_choice.get()
        self.form_values["mbPoslodavca"].set(self.employer_ids.get(value, value))

    def update_employer_label(self, *args):
        employer_id = self.form_values["mbPoslodavca"].get()
        self.employer_choice.set(self.employer_labels.get(employer_id, employer_id))

    def save_record(self):
        # Isti zajednicki kod bira SQL, obradjuje transakcije i greske baze.
        self.app.save_record()
