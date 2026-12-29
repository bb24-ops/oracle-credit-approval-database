"""Forma PodatakOPrimanju: labele, banka, poslodavac i opcije DA/NE."""

import tkinter as tk
from tkinter import ttk

import database
from tables import TABLES


# Oznake u formi; zaglavlja i SQL su u table_definitions/podatak_o_primanju.py.
FIELD_LABELS = {
    "idPodatkaOPrimanju": "ID podatka o primanju",
    "iznosPrimanja": "Iznos primanja",
    "brojRacunaZaZaradu": "Broj računa za zaradu",
    "idBanke": "Banka",
    "racunURaiffeisen": "Račun u Raiffeisen banci",
    "isplataGotovine": "Isplata gotovine",
    "JMBG": "JMBG klijenta",
    "mbPoslodavca": "Poslodavac",
    "prosecnaBrutoZarada": "Prosečna bruto zarada",
    "prosecnaNetoZarada": "Prosečna neto zarada",
    "poslednjiNetoIznos": "Poslednji neto iznos",
}

# Prevod za prikaz, bez provere dozvoljenih vrednosti u aplikaciji.
FLAG_LABELS = {"": "", "0": "NE", "1": "DA"}


class PodatakOPrimanjuForm(tk.Toplevel):
    def __init__(self, app, record=None):
        employers = []
        banks = []
        try:
            employers = database.fetch_employers(app.connection)
            banks = database.fetch_banks(app.connection)
        except database.Error as error:
            app.show_error(error)

        super().__init__(app.root)
        self.app = app
        config = TABLES["PodatakOPrimanju"]
        self.title(f"PodatakOPrimanju - {'Unos' if record is None else 'Izmena'}")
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
        app.form_table = "PodatakOPrimanju"
        app.original_key = app.get_key_parameters("PodatakOPrimanju", record) if record is not None else None
        app.form_values = self.form_values
        app.form_widgets = self.form_widgets
        app.form_option_values = {}
        app.original_values = {}
        self.income_flag_labels = dict(FLAG_LABELS)
        self.income_flag_codes = {label: code for code, label in self.income_flag_labels.items()}
        self.income_flag_choices = {}
        app.income_flag_labels = self.income_flag_labels
        app.income_flag_codes = self.income_flag_codes
        app.income_flag_choices = self.income_flag_choices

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
            elif name == "idBanke":
                entry = self.create_bank_combobox(frame, variable, banks)
            elif name in ("racunURaiffeisen", "isplataGotovine"):
                entry = self.create_flag_combobox(frame, variable, name)
            else:
                # JMBG i iznosi se unose rucno; provere ostaju u bazi.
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

    def create_bank_combobox(self, frame, variable, banks):
        self.bank_labels = {str(key): f"{name} (ID: {key})" for key, name in banks}
        self.bank_ids = {label: key for key, label in self.bank_labels.items()}
        self.bank_ids[""] = ""
        self.bank_choice = tk.StringVar(master=self)
        entry = ttk.Combobox(
            frame, textvariable=self.bank_choice,
            values=("", *self.bank_labels.values()), state="normal",
        )
        self.app.form_option_values["idBanke"] = self.bank_ids
        self.app.bank_labels = self.bank_labels
        self.app.bank_ids = self.bank_ids
        self.app.bank_choice = self.bank_choice
        entry.bind("<<ComboboxSelected>>", self.select_bank)
        variable.trace_add("write", self.update_bank_label)
        self.update_bank_label()
        return entry

    def create_flag_combobox(self, frame, variable, field):
        choice = tk.StringVar(master=self)
        self.income_flag_choices[field] = choice
        entry = ttk.Combobox(
            frame, textvariable=choice, values=tuple(self.income_flag_codes), state="normal",
        )
        self.app.form_option_values[field] = self.income_flag_codes
        entry.bind("<<ComboboxSelected>>", lambda event: self.select_flag(field))
        variable.trace_add("write", lambda *args: self.update_flag_label(field))
        self.update_flag_label(field)
        return entry

    def select_employer(self, event=None):
        value = self.employer_choice.get()
        self.form_values["mbPoslodavca"].set(self.employer_ids.get(value, value))

    def update_employer_label(self, *args):
        employer_id = self.form_values["mbPoslodavca"].get()
        self.employer_choice.set(self.employer_labels.get(employer_id, employer_id))

    def select_bank(self, event=None):
        value = self.bank_choice.get()
        self.form_values["idBanke"].set(self.bank_ids.get(value, value))

    def update_bank_label(self, *args):
        bank_id = self.form_values["idBanke"].get()
        self.bank_choice.set(self.bank_labels.get(bank_id, bank_id))

    def select_flag(self, field):
        value = self.income_flag_choices[field].get()
        self.form_values[field].set(self.income_flag_codes.get(value, value))

    def update_flag_label(self, field):
        code = self.form_values[field].get()
        self.income_flag_choices[field].set(self.income_flag_labels.get(code, code))

    def save_record(self):
        # Zajednicki kod cuva podatke i obradjuje transakcije i poruke baze.
        self.app.save_record()
