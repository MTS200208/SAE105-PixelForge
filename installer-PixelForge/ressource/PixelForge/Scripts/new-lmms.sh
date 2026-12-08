#!/bin/bash

# PIXELFORGE - Nouveau projet LMMS

PROJECTS="$HOME/PixelForge/Song-lmms"

echo "================================"
echo "       PIXELFORGE"
echo "       NOUVEAU PROJET LMMS"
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
mkdir -p "$PROJECT"/{samples,exports}

# Créer le README
cat > "$PROJECT/README.txt" << EOF
# $PROJECT_NAME

Projet musical créé avec PixelForge.

## Organisation
- samples : sons utilisés dans le projet
- exports : fichiers audio exportés (mp3, wav...)

Enregistre ton projet LMMS (.mmp) dans ce dossier.
EOF

echo
echo "Projet créé avec succès !"
echo "Emplacement : $PROJECT"
echo

# Ouvrir LMMS si disponible
LMMS="$(command -v lmms)"

if [ -n "$LMMS" ]; then
    echo "Ouverture de LMMS..."
    echo "Enregistre ton projet (.mmp) dans : $PROJECT"
    nohup "$LMMS" > /dev/null 2>&1 &
    disown
else
    echo "LMMS introuvable : ouvre le logiciel manuellement."
fi

echo
read -p "Appuie sur Entrée pour fermer..."
