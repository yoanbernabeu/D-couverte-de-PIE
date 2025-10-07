FROM php:8.4-cli

# Installation des dépendances pour PIE (doc officielle : git autoconf automake libtool m4 make gcc)
# L'image PHP contient déjà : gcc, make, autoconf
RUN apt-get update && apt-get install -y git automake libtool m4 && rm -rf /var/lib/apt/lists/*

# Installation de PIE depuis l'image officielle
COPY --from=ghcr.io/php/pie:bin /pie /usr/bin/pie

# Installation de xdebug avec PIE
# PIE utilise un format vendor/package comme Composer
RUN pie install xdebug/xdebug

# Copie de l'application de démo
COPY app.php /app/app.php

WORKDIR /app

# Exécution de l'application
CMD ["php", "app.php"]

