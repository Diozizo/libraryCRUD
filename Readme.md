 Système de Gestion de Bibliothèque (Bash)

 Ce projet est un script Shell complet permettant la gestion d'une bibliothèque. Il inclut la gestion des livres (CRUD), la recherche avancée, la gestion des emprunts et des retours, ainsi que la génération de statistiques et de rapports.

 ## Membres du Groupe et Contributions

 Voici la liste des membres du projet et leurs contributions respectives :

 * **Dhiaeddine MERAD** (N° Étudiant : [22408235])
   * **Module :** Gestion des Livres
   * **Détails :** Implémentation de l'ajout (addBook), de la modification (modifyBook), de la suppression (deleteBook) et de l'affichage paginé des livres (listBooks).

 * **Roumaissa TIBBICHE** (N° Étudiant : [22407391])
   * **Module :** Recherche et Filtres
   * **Détails :** Développement des fonctionnalités de recherche par titre, auteur, genre, filtrage par plage d'années et recherche avancée.

 * **Ylies ABED** (N° Étudiant : [22201372])
   * **Module :** Gestion des Emprunts
   * **Détails :** Gestion du processus d'emprunt (emprunter_livre) et de retour (retourner_livre), vérification des retards, et historique des mouvements.

 * **Tuan An Ta** (N° Étudiant : [22208335])
   * **Module :** Statistiques et Rapports
   * **Détails :** Calcul des statistiques de la bibliothèque (top auteurs, répartition par genre/décennie), exportation des rapports en HTML et conversion en PDF.

 ---

 ## Prérequis

 Pour exécuter ce projet correctement, vous avez besoin d'un environnement compatible Bash (Linux/macOS ou WSL sur Windows).

 **Dépendance optionnelle :**
 Pour la fonctionnalité d'exportation en PDF (partie Statistiques), l'outil `wkhtmltopdf` doit être installé.
 * Installation sur Ubuntu/Debian : `sudo apt-get install wkhtmltopdf`

 ## Structure du Projet

 * `bibliotheque.sh` : Script principal (Menu principal et point d'entrée).
 * `lib_functions.sh` : Librairie contenant toutes les fonctions logiques du projet.
 * `livres.txt` : Base de données des livres (Format: ID|Titre|Auteur|Année|Genre|Statut).
 * `emprunts.txt` : Fichier de suivi des livres actuellement empruntés.
 * `historique.txt` : Historique complet des emprunts et retours.

 ## Installation et Lancement

 1. **Permissions :**
    Assurez-vous que les scripts ont les droits d'exécution :
    ```bash
    chmod +x bibliotheque.sh lib_functions.sh
    ```

 2. **Lancement :**
    Exécutez le script principal :
    ```bash
    ./bibliotheque.sh
    ```

 *Note : Les fichiers de données (.txt) seront créés automatiquement au premier lancement s'ils n'existent pas.*

 ## Fonctionnalités Détaillées

 ### 1. Gestion des Livres
 Ce module assure la maintenance de la base de données `livres.txt`.
 * **Ajout de livre :**
   * Génération automatique d'un ID unique (incrémental).
   * Vérification anti-doublon : le script vérifie si le couple Titre/Auteur existe déjà avant d'ajouter.
   * Validation des champs obligatoires (Titre et Auteur ne peuvent pas être vides).
 * **Affichage (Listing) :**
   * Système de pagination : Affiche les livres par groupe de 5 pour éviter de surcharger le terminal.
   * Navigation interactive : Options pour page suivante (n), précédente (p) ou quitter (q).
 * **Modification et Suppression :**
   * Recherche par ID pour cibler précisément le livre à modifier.
   * Possibilité de conserver les anciennes valeurs lors de la modification en appuyant simplement sur Entrée.
   * Suppression sécurisée avec demande de confirmation (y/n).

 ### 2. Recherche et Filtres
 Ce module utilise `awk` et `grep` pour extraire des informations précises.
 * **Recherche simple :** Recherche par mot-clé sur le Titre, l'Auteur ou le Genre (insensible à la casse).
 * **Filtrage temporel :** Permet d'afficher les livres publiés entre une année de début et une année de fin.
 * **Recherche Avancée :**
   * Permet de combiner plusieurs critères simultanément (ET logique).
   * Exemple : Trouver un livre dont le titre contient "Potter", l'auteur "Rowling" et le genre "Fantasy" en une seule requête.
   * Affichage formaté en tableau aligné pour une meilleure lisibilité.

 ### 3. Gestion des Emprunts
 Ce module gère le flux de circulation des livres entre `livres.txt`, `emprunts.txt` et `historique.txt`.
 * **Processus d'Emprunt :**
   * Vérifie si le livre est disponible avant de l'emprunter.
   * Validation stricte des dates (Format YYYY-MM-DD) et vérification que la date de retour est postérieure à la date d'emprunt.
   * Mise à jour automatique du statut du livre de "disponible" à "emprunté".
 * **Processus de Retour :**
   * Vérifie que le livre est bien marqué comme emprunté.
   * Réintègre le livre dans le stock (statut "disponible") et supprime la ligne du fichier `emprunts.txt`.
 * **Suivi et Historique :**
   * **Détection des retards :** Compare la date de retour prévue avec la date système actuelle pour lister les emprunts échus.
   * **Historique coloré :** Journalisation de toutes les actions (Emprunts en jaune, Retours en vert) dans `historique.txt`.

 ### 4. Statistiques et Rapports
 Ce module analyse les données textuelles pour produire des indicateurs de performance.
 * **Tableau de bord Console :**
   * Calcul du nombre total de livres.
   * **Top 5 Auteurs :** Algorithme de tri pour identifier les auteurs les plus prolifiques.
   * **Répartition par Genre :** Utilisation de tableaux associatifs AWK pour compter les livres par catégorie.
   * **Analyse par Décennie :** Regroupement mathématique des années de publication par décennies (ex: 1990s, 2000s).
 * **Exportation de Rapports :**
   * **HTML :** Génération d'un fichier `rapport_bu.html` contenant toutes les statistiques mises en forme avec des balises HTML standard.
   * **PDF :** Conversion automatique du rapport HTML en fichier PDF professionnel via l'outil `wkhtmltopdf` (vérification de la présence de l'outil avant exécution).

 ---
 Projet réalisé dans le cadre du cours de Système d'Exploitation / Scripting Bash.
