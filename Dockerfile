# Utilisation de l'image officielle Python
FROM python:3.9-slim-buster

# Définir le répertoire de travail dans le conteneur
WORKDIR /app

# Copier le fichier requirements.txt et installer les dépendances
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copier le reste du code de l'application
COPY . .

# Créer le dossier uploads qui sera un volume
RUN mkdir -p uploads

# Exposer le port sur lequel l'application Flask va s'exécuter
EXPOSE 5000

# Définir les variables d'environnement (ne pas mettre de données sensibles ici)
ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_RUN_PORT=5000

# Commande pour démarrer l'application Flask
CMD ["flask", "run"]