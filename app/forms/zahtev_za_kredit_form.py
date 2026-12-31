"""Forma ZahtevZaKredit: labele, polja i izbor vrste, valute i opstih informacija."""

import tkinter as tk
from tkinter import ttk

import database
from tables import TABLES


# Zaglavlja glavne tabele i SQL su u table_definitions/zahtev_za_kredit.py.
FIELD_LABELS = {
    "brojZahteva": "Broj zahteva",
    "idVrsteKredita": "Vrsta kredita",
    "trazeniIznos": "Traženi iznos",
    "idValute": "Valuta",
    "rokMeseci": "Rok otplate (meseci)",
    "grejsMeseci": "Grejs period (meseci)",
    "depozitProcenat": "Depozit (%)",
    "ucesceProcenat": "Učešće (%)",
    "brojRacuna": "Broj tekućeg računa",
    "idPodatkaOPrimanju": "ID podatka o primanju",
    "JMBG": "JMBG vlasnika računa",
    "idInformacija": "Opšte informacije",
}


class ZahtevZaKreditForm(tk.Toplevel):
    def __init__(self, app, record=None):
        lookups = {field: [] for field in ("idVrsteKredita", "idValute", "idInformacija")}
        try:
            lookups = database.fetch_request_lookups(app.connection)
        except database.Error as error:
            app.show_error(error)

        super().__init__(app.root)
        self.app = app
        config = TABLES["ZahtevZaKredit"]
        self.title(f"ZahtevZaKredit - {'Unos' if record is None else 'Izmena'}")
        height = 170 + len(config["columns"]) * 35
        self.geometry(f"760x{height}")
        self.minsize(720, height)
        self.transient(app.root)
        frame = ttk.Frame(self, padding=20)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(1, weight=1)

        self.form_values = {}
        self.form_widgets = {}
        app.form = self
        app.form_table = "ZahtevZaKredit"
        app.original_key = app.get_key_parameters("ZahtevZaKredit", record) if record is not None else None
        app.form_values = self.form_values
        app.form_widgets = self.form_widgets
        app.form_option_values = {}
        app.original_values = {}

        self.lookup_labels = {
            "idVrsteKredita": {str(key): f"{name} (ID: {key})" for key, name in lookups["idVrsteKredita"]},
            "idValute": {str(key): f"{code} - {name} (ID: {key})" for key, code, name in lookups["idValute"]},
            "idInformacija": {str(key): f"{category} (ID: {key})" for key, category in lookups["idInformacija"]},
        }
        self.lookup_ids = {
            field: {"": "", **{label: key for key, label in labels.items()}}
            for field, labels in self.lookup_labels.items()
        }
        self.lookup_choices = {}
        app.request_lookup_labels = self.lookup_labels
        app.request_lookup_ids = self.lookup_ids
        app.request_lookup_choices = self.lookup_choices

        for index, (name, column_label, _) in enumerate(config["columns"]):
            value = record[index] if record is not None else None
            variable = tk.StringVar(master=self, value="" if value is None else str(value))
            self.form_values[name] = variable
            app.original_values[name] = variable.get()
            label = FIELD_LABELS.get(name, column_label)
            ttk.Label(frame, text=label).grid(row=index, column=0, sticky="w", padx=(0, 14), pady=7)
            if name in self.lookup_labels:
                entry = self.create_lookup_combobox(frame, variable, name)
            else:
                # JMBG, broj racuna i ID primanja ostaju rucni unos.
                entry = ttk.Entry(frame, textvariable=variable)
            self.form_widgets[name] = entry
            entry.grid(row=index, column=1, sticky="ew", pady=7)
            if index == 0:
                entry.focus_set()

        ttk.Label(
            frame,
            text="Liste su predlozi. Za ručni izbor veze unesi ID/MB; za DA/NE možeš uneti i 1/0.",
            wraplength=700,
        ).grid(row=len(config["columns"]), column=0, columnspan=2, sticky="w", pady=(12, 0))
        buttons = ttk.Frame(frame)
        buttons.grid(row=len(config["columns"]) + 1, column=0, columnspan=2, sticky="e", pady=(16, 0))
        ttk.Button(buttons, text="Odustani", command=self.destroy).pack(side="left", padx=(0, 8))
        self.save_button = ttk.Button(buttons, text="Sačuvaj", command=self.save_record)
        self.save_button.pack(side="left")
        app.save_button = self.save_button
        self.grab_set()

    def create_lookup_combobox(self, frame, variable, field):
        choice = tk.StringVar(master=self)
        self.lookup_choices[field] = choice
        entry = ttk.Combobox(
            frame, textvariable=choice, values=tuple(self.lookup_ids[field]), state="normal",
        )
        self.app.form_option_values[field] = self.lookup_ids[field]
        entry.bind("<<ComboboxSelected>>", lambda event: self.select_lookup(field))
        variable.trace_add("write", lambda *args: self.update_lookup_label(field))
        self.update_lookup_label(field)
        return entry

    def select_lookup(self, field):
        value = self.lookup_choices[field].get()
        self.form_values[field].set(self.lookup_ids[field].get(value, value))

    def update_lookup_label(self, field):
        key = self.form_values[field].get()
        self.lookup_choices[field].set(self.lookup_labels[field].get(key, key))

    def save_record(self):
        # Zajednicki kod izvrsava SQL, obradjuje transakcije i prikazuje poruke baze.
        self.app.save_record()
