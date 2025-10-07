FROM php:8.4-cli

# Installation des dépendances pour PIE (doc officielle : git autoconf automake libtool m4 make gcc)
# L'image PHP contient déjà : gcc, make, autoconf
RUN apt-get update && apt-get install -y git automake libtool m4 && rm -rf /var/lib/apt/lists/*

# Installation de PIE depuis l'image officielle
COPY --from=ghcr.io/php/pie:bin /pie /usr/bin/pie

# Installation de l'extension xdebug avec PIE
# PIE utilise un format vendor/package comme Composer
RUN pie install xdebug/xdebug

# Affichage de la version de PHP et des extensions installées
RUN php -v && echo "\n=== Extensions installées ===" && php -m | grep xdebug

# Test de la présence de xdebug (doit être installé)
CMD ["sh", "-c", "echo 'Méthode PIE : Test de xdebug...' && php -m | grep -q xdebug && echo '✅ OK : xdebug est installé et chargé' || echo '❌ ERREUR : xdebug n est PAS installé'"]

