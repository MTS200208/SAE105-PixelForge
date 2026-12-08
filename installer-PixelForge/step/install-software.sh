
#!/bin/bash

# ==========================================
# PIXELFORGE - Installation des logiciels
# Raspberry Pi OS
# ==========================================

echo "=================================="
echo "      PIXELFORGE INSTALLER"
echo "=================================="

# Mise à jour de la liste des paquets
echo ""
echo "[1/6] Actualisation des dépôts..."
sudo apt update

# Installation des logiciels
echo ""
echo "[2/6] Installation de Midori..."
sudo apt install -y midori

echo ""
echo "[3/6] Installation de Python 3..."
sudo apt install -y python3

echo ""
echo "[4/6] Installation de Godot 3..."
sudo apt install -y godot3

echo ""
echo "[5/6] Installation de GrafX2..."
sudo apt install -y grafx2

echo ""
echo "[6/6] Installation de LMMS..."
sudo apt install -y lmms

echo ""
echo "=================================="
echo "   INSTALLATION TERMINEE !"
echo "=================================="


touch ../instalation-terminé
