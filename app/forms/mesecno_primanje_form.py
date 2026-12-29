"""Forma MesecnoPrimanje: labele i polja za rucni unos mesecnih iznosa."""

import tkinter as tk
from tkinter import ttk

from tables import TABLES


# Oznake u formi; zaglavlja i SQL su u table_definitions/mesecno_primanje.py.
FIELD_LABELS = {
    "idPodatkaOPrimanju": "ID podatka o primanju",
    "godina": "Godina",
    "mesec": "Mesec",
    "brutoIznos": "Bruto iznos",
    "netoIznos": "Neto iznos",
}


class MesecnoPrimanjeForm(tk.Toplevel):
    def __init__(self, app, record=None):
        super().__init__(app.root)
        self.app = app
        config = TABLES["MesecnoPrimanje"]
        self.title(f"MesecnoPrimanje - {'Unos' if record is None else 'Izmena'}")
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
        app.form_table = "MesecnoPrimanje"
        app.original_key = app.get_key_parameters("MesecnoPrimanje", record) if record is not None else None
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
            ttk.Label(frame, text=label).grid(row=index, column=0, sticky="w", padx=(0, 14), pady=7)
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

    def save_record(self):
        # Postojeci zajednicki kod izvrsava SQL i obradjuje transakcije i greske.
        self.app.save_record()
