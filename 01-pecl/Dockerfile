FROM php:8.4-cli

# Installation des dépendances système nécessaires pour compiler les extensions
RUN apt-get update && apt-get install -y autoconf build-essential libssl-dev pkg-config && rm -rf /var/lib/apt/lists/*

# Installation de l'extension xdebug avec PECL
RUN pecl install xdebug \
    && docker-php-ext-enable xdebug

# Affichage de la version de PHP et des extensions installées
RUN php -v && echo "\n=== Extensions installées ===" && php -m | grep xdebug

# Test de la présence de xdebug (doit être installé)
CMD ["sh", "-c", "echo 'Méthode PECL : Test de xdebug...' && php -m | grep -q xdebug && echo '✅ OK : xdebug est installé et chargé' || echo '❌ ERREUR : xdebug n est PAS installé'"]

