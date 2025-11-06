


set shell := ["bash", "-cu"]

# Lancer le serveur de développement
serve:
    python3 manage.py runserver

# Appliquer les migrations
migrate:
    python3 manage.py migrate

# Créer une nouvelle migration pour une app donnée
# Usage: just makemigrations nom_de_l_app
makemigrations name:
    python3 manage.py makemigrations {{name}}

# Créer un superutilisateur
createsuperuser:
    python3 manage.py createsuperuser

# Ouvrir le shell Django
shell:
    python3 manage.py shell

# Vérifier les erreurs
check:
    python3 manage.py check

# Collecter les fichiers statiques
collectstatic:
    python3 manage.py collectstatic --noinput

# Tester le projet
test:
    python3 manage.py test

# Lancer les migrations et le serveur
up:
    just migrate
    just serve
