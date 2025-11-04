# Quelle image de python on veut utiliser
FROM python:3.11-slim

# Definir le répertoire de travail qui va etre générer dans ce conteneur
WORKDIR /app

# Copier cette application web dans ce dossier
COPY . .

# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt 

# Exposer le port sur lequel flask va tourner
EXPOSE 5000

# Lancer l'application
CMD ["python", "app.py"]
