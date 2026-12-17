import tkinter as tk

from ui import DatabaseApp


def main():
    root = tk.Tk()
    DatabaseApp(root)
    root.mainloop()


if __name__ == "__main__":
    main()
