#!/bin/bash

echo "🧹 Nettoyage des images Docker de la démo"
echo "========================================="
echo ""

# Supprimer toutes les images de la démo
docker rmi demo-vanilla demo-pecl demo-installer demo-pie demo-example demo-interactive 2>/dev/null

echo ""
echo "✅ Nettoyage terminé !"
echo ""
echo "Pour reconstruire les images, lancez :"
echo "  ./build-all.sh"
echo "Ou utilisez le Makefile :"
echo "  make build-all"

