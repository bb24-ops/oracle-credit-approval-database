# Oracle Application - Connection Check

This is the first application step: connect to the existing Oracle database and execute read-only SQL queries. It does not create a schema, load sample data or change existing records.

The planned interface uses Python and Tkinter. Database access uses `python-oracledb` directly, without an ORM.

## Requirements

- Python 3.14 for Windows, including pip and Tcl/Tk.
- The existing Oracle Database instance and listener must be running.
- The connection details used by the working SQL Developer connection.

## Setup

Open PowerShell in this `app` directory and run:

```powershell
py -3.14 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

Commands use the virtual environment's interpreter directly; activating it is optional.

To check Tkinter, run the following command and close the demonstration window afterwards:

```powershell
.\.venv\Scripts\python.exe -m tkinter
```

## Connect

```powershell
.\.venv\Scripts\python.exe check_connection.py
```

The program prompts for:

| Prompt | Default |
| --- | --- |
| Connection string | `localhost:1521/FREEPDB1` |
| Username | `BP3_NOVI` |
| Password | No default; entered with a hidden prompt |

Press Enter to accept a default. Use the host, port and service from your existing SQL Developer connection if they differ. The password is the database user's password, not the display name of the SQL Developer connection.

The program uses the default Thin mode, which does not require a separate Oracle Client installation. It prints the connected user, service, container, Oracle version and number of tables in the current schema. Database and driver errors are displayed with their original messages.

This program does not save the password. Keep `.venv` and local credentials out of the repository.

## Verification status

The source has been checked locally for Python syntax. A successful connection must be confirmed against your Oracle instance by running the program and entering the database password in your terminal.
