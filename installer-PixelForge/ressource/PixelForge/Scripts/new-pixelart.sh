#!/bin/bash

# PIXELFORGE - Nouveau projet pixel art

PROJECTS="$HOME/PixelForge/Pixel-art"

echo "================================"
echo "       PIXELFORGE"
echo "     NOUVEAU PROJET PIXEL ART"
echo "================================"
echo

# Demander le nom du projet
read -p "Nom du projet : " PROJECT_NAME

# Vérifier le nom (lettres, chiffres, - et _ uniquement)
if [[ ! "$PROJECT_NAME" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    echo "Erreur : utilise uniquement lettres, chiffres, - et _."
    read -p "Appuie sur Entrée pour fermer..."
    exit 1
fi

PROJECT="$PROJECTS/$PROJECT_NAME"

# Vérifier si le projet existe
if [ -e "$PROJECT" ]; then
    echo "Erreur : ce projet existe déjà."
    read -p "Appuie sur Entrée pour fermer..."
    exit 1
fi

echo
echo "Création de $PROJECT_NAME..."

# Créer les dossiers
mkdir -p "$PROJECT"/{sprites,backgrounds,animations}

# Créer le README
cat > "$PROJECT/README.txt" << EOF
# $PROJECT_NAME

Projet pixel art créé avec PixelForge.

## Organisation
- sprites : personnages et objets
- backgrounds : décors
- animations : images d'animation

Enregistre tes images dans ce dossier.
EOF

echo
echo "Projet créé avec succès !"
echo "Emplacement : $PROJECT"
echo

# Ouvrir l'outil de dessin si disponible
GRAFX2="$(command -v grafx2)"

if [ -n "$GRAFX2" ]; then
    echo "Ouverture de grafx2..."
    echo "Pense à enregistrer tes images dans : $PROJECT"
    nohup "$GRAFX2" > /dev/null 2>&1 &
    disown
else
    echo "grafx2 introuvable : ouvre l'outil pixel art manuellement."
fi

echo
read -p "Appuie sur Entrée pour fermer..."
