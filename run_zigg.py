"""Punto de entrada. Compilar con build_windows.bat."""
import ctypes
import os
import sys
import tkinter as tk
from tkinter import messagebox

from zigg import APP_NAME, config, paths
from zigg.ui import App


def single_instance() -> bool:
    """True si esta es la única copia abierta (mutex de Windows)."""
    if os.name != "nt":
        return True
    ERROR_ALREADY_EXISTS = 183
    ctypes.windll.kernel32.CreateMutexW(None, False, "ZiggRecord.SingleInstance")
    return ctypes.windll.kernel32.GetLastError() != ERROR_ALREADY_EXISTS


def main() -> None:
    root = tk.Tk()
    root.withdraw()
    if not single_instance():
        messagebox.showinfo(APP_NAME, "Zigg Record ya está abierto.")
        sys.exit(0)
    paths.migrate_from_victus()
    cfg = config.load()
    root.deiconify()
    App(root, cfg)
    root.mainloop()


if __name__ == "__main__":
    main()
