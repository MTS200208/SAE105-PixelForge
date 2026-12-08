#!/bin/bash

#zone avec fichier d'instalation
cd step/

#ajout des perm
chmod u+x perm-file.sh
bash perm-file.sh

#Copie des dossiers et scripts
chmod u+x copie-doc.sh
bash copie-doc.sh

#Instalation logiciel
chmod u+x install-software.sh
bash install-software.sh