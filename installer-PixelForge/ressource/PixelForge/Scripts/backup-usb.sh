#!/bin/bash

# PIXELFORGE - Sauvegarde USB

# Dossiers à sauvegarder (dans ~/PixelForge)
SOURCES=(
    "Jeux-godot"
    "Pixel-art"
    "Song-lmms"
)

BASE="$HOME/PixelForge"

echo "=== PIXELFORGE BACKUP ==="
echo

# Détection de la clé USB (montée automatiquement dans /media/<utilisateur>/)
CANDIDATES=("/media/$USER"/*/)
USB=""

if [ ${#CANDIDATES[@]} -eq 1 ] && [ -d "${CANDIDATES[0]}" ]; then
    USB="${CANDIDATES[0]%/}"
    echo "Clé USB détectée : $USB"
else
    echo "Périphériques :"
    lsblk -o NAME,LABEL,MOUNTPOINT,RM
    echo
    read -p "Chemin de montage de la clé USB : " USB
fi

if ! mountpoint -q "$USB"; then
    echo "Erreur : clé USB non montée."
    read -p "Appuie sur Entrée pour fermer..."
    exit 1
fi

DEST="$USB/PixelForge"
mkdir -p "$DEST"

echo
echo "Dossiers sélectionnés :"

for FOLDER in "${SOURCES[@]}"; do
    SOURCE="$BASE/$FOLDER"

    if [ -d "$SOURCE" ]; then
        echo "- $FOLDER"
    else
        echo "- $FOLDER (absent, ignoré)"
    fi
done

echo
read -p "Lancer la sauvegarde ? (o/n) : " CONFIRM

if [[ "$CONFIRM" != "o" && "$CONFIRM" != "O" ]]; then
    echo "Annulation."
    exit 0
fi

for FOLDER in "${SOURCES[@]}"; do
    SOURCE="$BASE/$FOLDER/"
    TARGET="$DEST/$FOLDER/"

    if [ -d "$SOURCE" ]; then
        mkdir -p "$TARGET"

        echo "Sauvegarde de $FOLDER..."

        rsync -rtv --progress "$SOURCE" "$TARGET"
    fi
done

sync

echo
echo "Sauvegarde terminée !"
echo "Destination : $DEST"
echo
read -p "Appuie sur Entrée pour fermer..."
