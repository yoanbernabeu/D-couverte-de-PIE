FROM php:8.4-cli

# Téléchargement et installation du script docker-php-extension-installer
ADD --chmod=0755 https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin/

# Installation de l'extension xdebug en une seule commande !
RUN install-php-extensions xdebug

# Affichage de la version de PHP et des extensions installées
RUN php -v && echo "\n=== Extensions installées ===" && php -m | grep xdebug

# Test de la présence de xdebug (doit être installé)
CMD ["sh", "-c", "echo 'Méthode docker-php-extension-installer : Test de xdebug...' && php -m | grep -q xdebug && echo '✅ OK : xdebug est installé et chargé' || echo '❌ ERREUR : xdebug n est PAS installé'"]

