"""Forma Klijent: labele, polja i padajuce liste za mesto i pol."""

import tkinter as tk
from tkinter import ttk

import database
from tables import TABLES


# Oznake polja u formi. Zaglavlja glavne tabele su u table_definitions/klijent.py.
FIELD_LABELS = {
    "JMBG": "JMBG",
    "ime": "Ime",
    "imeRoditelja": "Ime roditelja",
    "prezime": "Prezime",
    "datumRodjenja": "Datum rođenja",
    "pol": "Pol",
    "ulica": "Ulica",
    "broj": "Broj",
    "idMesta": "Mesto",
}


class KlijentForm(tk.Toplevel):
    def __init__(self, app, record=None):
        places = []
        try:
            places = database.fetch_places(app.connection)
        except database.Error as error:
            app.show_error(error)

        super().__init__(app.root)
        self.app = app
        config = TABLES["Klijent"]
        self.title(f"Klijent - {'Unos' if record is None else 'Izmena'}")
        height = 170 + len(config["columns"]) * 35
        self.geometry(f"600x{height}")
        self.minsize(560, height)
        self.transient(app.root)
        frame = ttk.Frame(self, padding=20)
        frame.pack(fill="both", expand=True)
        frame.columnconfigure(1, weight=1)

        self.form_values = {}
        self.form_widgets = {}
        # Zajednicki save_record() cita ista polja i cuva stari JMBG za WHERE.
        app.form = self
        app.form_table = "Klijent"
        app.original_key = app.get_key_parameters("Klijent", record) if record is not None else None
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
            if name == "idMesta":
                entry = self.create_place_combobox(frame, variable, places)
            elif name == "pol":
                entry = self.create_gender_combobox(frame, variable)
            else:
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

    def create_place_combobox(self, frame, variable, places):
        self.place_labels = {str(key): f"{name} (ID: {key})" for key, name in places}
        self.place_ids = {label: key for key, label in self.place_labels.items()}
        self.place_ids[""] = ""
        self.place_choice = tk.StringVar(master=self)
        entry = ttk.Combobox(
            frame, textvariable=self.place_choice,
            values=("", *self.place_labels.values()), state="normal",
        )
        self.app.form_option_values["idMesta"] = self.place_ids
        self.app.place_labels = self.place_labels
        self.app.place_ids = self.place_ids
        self.app.place_choice = self.place_choice
        entry.bind("<<ComboboxSelected>>", self.select_place)
        variable.trace_add("write", self.update_place_label)
        self.update_place_label()
        return entry

    def create_gender_combobox(self, frame, variable):
        self.gender_labels = {"": "", "M": "M", "Z": "Z"}
        self.gender_codes = {label: code for code, label in self.gender_labels.items()}
        self.gender_choice = tk.StringVar(master=self)
        entry = ttk.Combobox(
            frame, textvariable=self.gender_choice,
            values=tuple(self.gender_codes), state="normal",
        )
        self.app.form_option_values["pol"] = self.gender_codes
        self.app.gender_labels = self.gender_labels
        self.app.gender_codes = self.gender_codes
        self.app.gender_choice = self.gender_choice
        entry.bind("<<ComboboxSelected>>", self.select_gender)
        variable.trace_add("write", self.update_gender_label)
        self.update_gender_label()
        return entry

    def select_place(self, event=None):
        value = self.place_choice.get()
        self.form_values["idMesta"].set(self.place_ids.get(value, value))

    def update_place_label(self, *args):
        place_id = self.form_values["idMesta"].get()
        self.place_choice.set(self.place_labels.get(place_id, place_id))

    def select_gender(self, event=None):
        value = self.gender_choice.get()
        self.form_values["pol"].set(self.gender_codes.get(value, value))

    def update_gender_label(self, *args):
        code = self.form_values["pol"].get()
        self.gender_choice.set(self.gender_labels.get(code, code))

    def save_record(self):
        # SQL, COMMIT, ROLLBACK i originalne greske obradjuje zajednicki kod.
        self.app.save_record()
