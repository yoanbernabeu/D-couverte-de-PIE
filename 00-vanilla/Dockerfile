FROM php:8.4-cli

# Aucune extension ajoutée - PHP vanilla
# C'est l'état de base sans aucune modification

# Affichage de la version de PHP
RUN php -v && echo "\n=== Extensions installées ===" && php -m | grep xdebug || echo "❌ xdebug n'est PAS installé"

# Test de la présence de xdebug (doit être absent)
CMD ["sh", "-c", "echo 'PHP Vanilla : Test de xdebug...' && php -m | grep -q xdebug && echo '❌ ERREUR : xdebug est installé alors qu il ne devrait pas' || echo '✅ OK : xdebug n est PAS installé - état de base correct'"]

