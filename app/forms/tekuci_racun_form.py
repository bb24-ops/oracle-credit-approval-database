"""Forma TekuciRacun: status iz liste, a JMBG vlasnika se unosi rucno."""

import tkinter as tk
from tkinter import ttk

from tables import TABLES


FIELD_LABELS = {
    "brojRacuna": "Broj računa",
    "datumOtvaranja": "Datum otvaranja",
    "datumZatvaranja": "Datum zatvaranja",
    "statusRacuna": "Status računa",
    "JMBG": "JMBG vlasnika",
}

# Predlozi za izbor; rucni unos ostaje dozvoljen, a vrednosti proverava baza.
STATUS_OPTIONS = ("", "AKTIVAN", "BLOKIRAN", "ZATVOREN")


class TekuciRacunForm(tk.Toplevel):
    def __init__(self, app, record=None):
        super().__init__(app.root)
        self.app = app
        config = TABLES["TekuciRacun"]
        self.title(f"TekuciRacun - {'Unos' if record is None else 'Izmena'}")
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
        app.form_table = "TekuciRacun"
        app.original_key = app.get_key_parameters("TekuciRacun", record) if record is not None else None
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
            if name == "statusRacuna":
                entry = self.create_status_combobox(frame, variable)
            else:
                # JMBG je obicno tekstualno polje, bez ucitavanja liste klijenata.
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

    def create_status_combobox(self, frame, variable):
        return ttk.Combobox(
            frame, textvariable=variable, values=STATUS_OPTIONS, state="normal",
        )

    def save_record(self):
        # Zajednicki kod izvrsava SQL i obradjuje transakcije i greske baze.
        self.app.save_record()
