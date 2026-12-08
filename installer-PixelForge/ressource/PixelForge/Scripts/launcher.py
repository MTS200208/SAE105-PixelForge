import tkinter as tk
from tkinter import messagebox
from pathlib import Path
import subprocess
import shutil
import webbrowser

HOME = Path.home()
PIXELFORGE = HOME / "PixelForge"
SCRIPTS = PIXELFORGE / "Scripts"
GAMES = PIXELFORGE / "Jeux-godot"
SONGS = PIXELFORGE / "Song-lmms"
PIXEL_ART = PIXELFORGE / "Pixel-art"

RESOURCES_URL = "https://itch.io"

BG = "#111827"
PANEL = "#1F2937"
TEXT = "#F9FAFB"
MUTED = "#9CA3AF"
BLUE = "#2563EB"
GREEN = "#15803D"
PURPLE = "#7E22CE"
ORANGE = "#C2410C"

root = tk.Tk()
root.title("PixelForge")
root.geometry("900x660")
root.configure(bg=BG)
root.minsize(780, 620)


def notify_error(title, message):
    messagebox.showerror(title, message)


def launch_command(command):
    try:
        subprocess.Popen(command)
    except Exception as error:
        notify_error("Erreur", str(error))


def open_godot():
    godot = shutil.which("godot3") or shutil.which("godot")

    if godot:
        launch_command([godot])
    else:
        notify_error(
            "Godot introuvable",
            "Installe-le avec : sudo apt install godot3"
        )


def open_pixel_art():
    # Pixel art local : grafx2 (sinon message d'erreur)
    grafx2 = shutil.which("grafx2")

    if grafx2:
        launch_command([grafx2])
    else:
        notify_error("grafx2 introuvable", "Vérifie son installation.")


def open_lmms():
    lmms = shutil.which("lmms")

    if lmms:
        launch_command([lmms])
    else:
        notify_error("LMMS introuvable", "Vérifie son installation.")


def open_folder(folder):
    folder.mkdir(parents=True, exist_ok=True)
    launch_command(["xdg-open", str(folder)])


def open_resources():
    webbrowser.get("midori %s").open(RESOURCES_URL)


def run_script(name):
    script = SCRIPTS / name

    if not script.is_file():
        notify_error("Script introuvable", str(script))
        return

    # Les scripts posent des questions : on les ouvre dans un terminal
    launch_command(["lxterminal", "-e", "bash", str(script)])


def make_button(parent, title, description, color, action, height=3):
    return tk.Button(
        parent,
        text=f"{title}\n{description}",
        command=action,
        bg=color,
        fg=TEXT,
        activebackground=color,
        activeforeground=TEXT,
        font=("Arial", 13, "bold"),
        relief="flat",
        bd=0,
        cursor="hand2",
        height=height
    )


# En-tête
header = tk.Frame(root, bg=BG)
header.pack(fill="x", padx=30, pady=(22, 8))

tk.Label(
    header,
    text="PIXELFORGE",
    bg=BG,
    fg=TEXT,
    font=("Arial", 27, "bold")
).pack(anchor="w")

tk.Label(
    header,
    text="2D GAME DEVELOPMENT STATION",
    bg=BG,
    fg=MUTED,
    font=("Arial", 10)
).pack(anchor="w")

# Zone principale
main = tk.Frame(root, bg=BG)
main.pack(fill="both", expand=True, padx=22, pady=6)

# Titres des deux colonnes
column_titles = tk.Frame(main, bg=BG)
column_titles.pack(fill="x")
column_titles.columnconfigure((0, 1), weight=1, uniform="actions")

tk.Label(
    column_titles, text="CRÉATION",
    bg=BG, fg=MUTED, font=("Arial", 10, "bold")
).grid(row=0, column=0, sticky="w", padx=8)

tk.Label(
    column_titles, text="EXPLORER",
    bg=BG, fg=MUTED, font=("Arial", 10, "bold")
).grid(row=0, column=1, sticky="w", padx=8)

# Deux colonnes de trois boutons, tailles identiques et alignées
actions = tk.Frame(main, bg=BG)
actions.pack(fill="both", expand=True)
actions.columnconfigure((0, 1), weight=1, uniform="actions")
actions.rowconfigure((0, 1, 2), weight=1, uniform="rows")

make_button(
    actions, "GODOT", "Développer un jeu", BLUE, open_godot
).grid(row=0, column=0, sticky="nsew", padx=8, pady=7)

make_button(
    actions, "LMMS", "Créer la musique", GREEN, open_lmms
).grid(row=1, column=0, sticky="nsew", padx=8, pady=7)

make_button(
    actions, "GRAFX2", "Créer des sprites", PURPLE, open_pixel_art
).grid(row=2, column=0, sticky="nsew", padx=8, pady=7)

make_button(
    actions, "EXPLORER LES JEUX", "Dossier des jeux",
    PANEL, lambda: open_folder(GAMES)
).grid(row=0, column=1, sticky="nsew", padx=8, pady=7)

make_button(
    actions, "EXPLORER LES SONS", "Dossier des musiques",
    PANEL, lambda: open_folder(SONGS)
).grid(row=1, column=1, sticky="nsew", padx=8, pady=7)

make_button(
    actions, "EXPLORER LES PIXEL ARTS", "Dossier des dessins",
    PANEL, lambda: open_folder(PIXEL_ART)
).grid(row=2, column=1, sticky="nsew", padx=8, pady=7)

# Outils
tk.Label(
    main, text="OUTILS",
    bg=BG, fg=MUTED, font=("Arial", 10, "bold")
).pack(anchor="w", padx=8, pady=(12, 0))

tools = tk.Frame(main, bg=BG)
tools.pack(fill="x")
tools.columnconfigure((0, 1), weight=1, uniform="tools")

make_button(
    tools, "NOUVEAU JEU", "Créer un projet Godot",
    PANEL, lambda: run_script("new-game.sh"), height=2
).grid(row=0, column=0, sticky="nsew", padx=8, pady=6)

make_button(
    tools, "PROJET GRAFX2", "Créer un dossier de dessin",
    PANEL, lambda: run_script("new-pixelart.sh"), height=2
).grid(row=0, column=1, sticky="nsew", padx=8, pady=6)

make_button(
    tools, "PROJET LMMS", "Créer un dossier de musique",
    PANEL, lambda: run_script("new-lmms.sh"), height=2
).grid(row=1, column=0, sticky="nsew", padx=8, pady=6)

make_button(
    tools, "SAUVEGARDE USB", "Copier mes projets sur une clé USB",
    PANEL, lambda: run_script("backup-usb.sh"), height=2
).grid(row=1, column=1, sticky="nsew", padx=8, pady=6)

# Ressources (pleine largeur)
make_button(
    main, "RESSOURCES", "Ouvrir itch.io dans le navigateur",
    ORANGE, open_resources, height=2
).pack(fill="x", padx=8, pady=(0, 8))

# Pied de page
tk.Label(
    root,
    text="PIXELFORGE  |  RASPBERRY PI 3  |  VERSION 1.0",
    bg=BG,
    fg=MUTED,
    font=("Arial", 8)
).pack(pady=10)

root.mainloop()
