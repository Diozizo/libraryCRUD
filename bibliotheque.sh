#!/bin/bash

if [ -f "./lib_functions.sh" ]; then
	source ./lib_functions.sh
else
	echo "Erreur : lib_functions.sh est manquant."
	exit 1
fi

check_files
backup_data

while true; do
	clear
	echo -e "${BLUE}============================================${NONE}"
	echo -e "${YELLOW}   SYSTÈME DE GESTION DE BIBLIOTHÈQUE   ${NONE}"
	echo -e "${BLUE}============================================${NONE}"
	echo "1. Gestion des Livres (Ajout, Suppr, Modif, Liste)"
	echo "2. Recherche et Filtres"
	echo "3. Gestion des Emprunts (Emprunt, Retour, Hist)"
	echo "4. Statistiques et Rapports"
	echo "5. Quitter"
	echo -e "${BLUE}============================================${NONE}"

	read -p "Votre choix : " choix

	case $choix in
	1)
		gestion_livres
		;;
	2)
		rechercher_livre
		;;
	3)
		emprunt_menu
		;;
	4)
		menu_statistiques
		;;
	5)
		echo "Au revoir !"
		exit 0
		;;
	*)
		echo -e "${RED}Choix invalide.${NONE}"
		pause
		;;
	esac
done
