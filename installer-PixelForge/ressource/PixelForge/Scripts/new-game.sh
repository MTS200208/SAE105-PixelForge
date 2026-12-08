#!/bin/bash

# PIXELFORGE - Nouveau projet Godot 3

PROJECTS="$HOME/PixelForge/Jeux-godot"

echo "================================"
echo "       PIXELFORGE"
echo "       NOUVEAU JEU"
echo "================================"
echo

# Demander le nom du projet
read -p "Nom du jeu : " GAME_NAME

# Vérifier le nom (lettres, chiffres, - et _ uniquement)
if [[ ! "$GAME_NAME" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    echo "Erreur : utilise uniquement lettres, chiffres, - et _."
    read -p "Appuie sur Entrée pour fermer..."
    exit 1
fi

PROJECT="$PROJECTS/$GAME_NAME"

# Vérifier si le projet existe
if [ -e "$PROJECT" ]; then
    echo "Erreur : ce projet existe déjà."
    read -p "Appuie sur Entrée pour fermer..."
    exit 1
fi

echo
echo "Création de $GAME_NAME..."

# Créer les dossiers
mkdir -p "$PROJECT"/{scenes/levels,scripts,art/sprites,art/backgrounds,art/animations,music/songs,music/sounds,fonts,resources}

# Créer la scène principale
cat > "$PROJECT/scenes/main.tscn" << 'EOF'
[gd_scene format=2]

[node name="Main" type="Node2D"]
EOF

# Créer le fichier du projet Godot 3
cat > "$PROJECT/project.godot" << EOF
; PixelForge - Projet Godot 3
config_version=4

[application]

config/name="$GAME_NAME"
run/main_scene="res://scenes/main.tscn"

[rendering]

quality/driver/driver_name="GLES2"
EOF

# Créer le README
cat > "$PROJECT/README.md" << EOF
# $GAME_NAME

Projet de jeu vidéo créé avec PixelForge.

## Moteur
Godot 3

## Organisation
- scenes : scènes du jeu
- scripts : scripts GDScript
- art : graphismes
- music : musiques et sons
- fonts : polices
- resources : ressources diverses
EOF


echo
echo "Projet créé avec succès !"
echo "Emplacement : $PROJECT"
echo

# Ouvrir le projet dans l'éditeur Godot si disponible
GODOT="$(command -v godot3)"

if [ -n "$GODOT" ]; then
    echo "Ouverture de Godot..."
    nohup "$GODOT" -e --path "$PROJECT" > /dev/null 2>&1 &
    disown
else
    echo "Godot introuvable : ouvre le projet manuellement."
fi

echo
echo "Bon développement sur PixelForge !"
sleep 3
