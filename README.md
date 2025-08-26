Application de Gestion des Allergies (API Flask) - Docker Image

Ce dossier contient les fichiers nécessaires pour construire, exécuter et tester l'application Flask de gestion des allergies en tant qu'images et conteneurs Docker.
Ce que fait l'application

L'application est une API RESTful qui permet de :

    Gérer les informations sur les personnes, les aliments et les ingrédients.

    Enregistrer les consommations d'aliments par les personnes et indiquer si une réaction allergique a eu lieu.

    Stocker et télécharger des images liées aux aliments.

    Calculer la probabilité qu'une personne soit allergique à un aliment donné, basée sur l'historique des consommations.

    La base de données est pré-remplie avec des données par défaut lors du premier démarrage.

Comment construire, exécuter et tester l'image Docker
Pré-requis

    Docker Desktop (incluant Docker Engine et Docker Compose) installé sur votre machine.

Fichiers Clés

    Dockerfile : Définit l'image Docker de l'application Flask.

    docker-compose.yml : Orchestre l'application Flask et sa base de données PostgreSQL.

    .env : Contient les variables d'environnement (connexion DB, dossier d'upload).

    default_data.json : Fichier de données pour le chargement initial de la base de données.

    uploads/ : Dossier contenant les images par défaut qui seront chargées dans l'application au démarrage.

Instructions de Démarrage

    Naviguer vers ce dossier :
    Ouvrez un terminal et naviguez jusqu'à ce dossier (Python_Docker_Image).

        

    Lancer les conteneurs Docker Compose :
    Cette commande construira l'image Docker de votre application Flask et démarrera l'application ainsi qu'une base de données PostgreSQL. Le paramètre --volumes --rmi all est crucial pour s'assurer que la base de données est réinitialisée et que les données par défaut sont chargées lors du premier démarrage ou après un nettoyage.

    docker compose down --volumes --rmi all # Supprime toutes les données et images Docker précédentes
    docker compose build --no-cache         # Reconstruit l'image de l'application (important après des modifications du Dockerfile ou dépendances)
    docker compose up -d                    # Démarre les services en arrière-plan

    Vérifier le démarrage (Optionnel mais Recommandé) :
    Vous pouvez surveiller les logs de l'application pour confirmer que tout a démarré correctement et que les données par défaut ont été chargées :

    docker compose logs app

    Recherchez des messages tels que "Connexion à la base de données réussie", "Tables de base de données créées ou déjà existantes.", et "Chargement des données par défaut TERMINÉ.".

Tester l'Application Dockerisée

L'API sera accessible sur http://localhost:8080/.

Vous pouvez utiliser un outil comme Postman, Insomnia ou curl pour tester les endpoints.

    Vérification de base :

    curl http://localhost:8080/
    # Attendu : "Bienvenue sur l'API AllergieApp (Flask) !"

    Récupérer toutes les personnes (avec données par défaut) :

    curl http://localhost:8080/api/personnes
    # Attendu : Une réponse JSON listant les personnes par défaut.

    Télécharger une image par défaut :

    curl -o gateau.jpeg http://localhost:8080/api/images/download/gateau.jpeg
    # Attendu : L'image 'gateau.jpeg' sera téléchargée dans votre répertoire courant.

