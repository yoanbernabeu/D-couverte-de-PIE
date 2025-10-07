FROM php:8.4-cli

# Installation des dépendances pour PIE
RUN apt-get update && apt-get install -y git automake libtool m4 && rm -rf /var/lib/apt/lists/*

# Installation de PIE depuis l'image officielle
COPY --from=ghcr.io/php/pie:bin /pie /usr/bin/pie

# Installation de Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Copie du projet avec son composer.json
COPY composer.json /app/composer.json

WORKDIR /app

# Générer composer.lock (nécessaire pour PIE)
# On ignore les extensions manquantes car c'est justement le but de la démo PIE
RUN composer update --no-scripts --no-autoloader --ignore-platform-req=ext-redis --ignore-platform-req=ext-xdebug

# Créer un message d'aide affiché au démarrage du shell
RUN echo 'cat << "EOF"\n\
===========================================\n\
  🥧 Démo PIE Interactive\n\
===========================================\n\
\n\
Ce projet (composer.json) nécessite :\n\
  ✅ json (déjà installée)\n\
  ✅ mbstring (déjà installée)\n\
  ❌ redis (manquante)\n\
  ❌ xdebug (manquante)\n\
\n\
💡 Pour lancer la démo, tapez :\n\
   pie install\n\
\n\
PIE va scanner le composer.json et vous\n\
proposer d'\''installer les extensions manquantes.\n\
===========================================\n\
EOF' > /etc/profile.d/welcome.sh && chmod +x /etc/profile.d/welcome.sh

# Configurer bash pour afficher le message au démarrage
RUN echo 'source /etc/profile.d/welcome.sh' >> /root/.bashrc

# Point d'entrée par défaut (shell interactif)
CMD ["/bin/bash"]

