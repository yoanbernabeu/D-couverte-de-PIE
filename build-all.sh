#!/bin/bash

echo "🚀 Construction des images Docker pour la démo PIE"
echo "=================================================="
echo ""

# Couleurs pour l'affichage
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Cas 0 : PHP Vanilla
echo -e "${BLUE}📦 Cas 0 : PHP Vanilla (sans extension)${NC}"
echo "----------------------------------------"
cd 00-vanilla
docker build -t demo-vanilla . || { echo "❌ Échec de la construction Vanilla"; exit 1; }
cd ..
echo -e "${GREEN}✅ Image demo-vanilla créée${NC}"
echo ""

# Méthode 1 : PECL
echo -e "${BLUE}📦 Méthode 1 : Construction avec PECL${NC}"
echo "--------------------------------------"
cd 01-pecl
docker build -t demo-pecl . || { echo "❌ Échec de la construction PECL"; exit 1; }
cd ..
echo -e "${GREEN}✅ Image demo-pecl créée${NC}"
echo ""

# Méthode 2 : docker-php-extension-installer
echo -e "${BLUE}📦 Méthode 2 : Construction avec docker-php-extension-installer${NC}"
echo "---------------------------------------------------------------"
cd 02-docker-php-extension-installer
docker build -t demo-installer . || { echo "❌ Échec de la construction installer"; exit 1; }
cd ..
echo -e "${GREEN}✅ Image demo-installer créée${NC}"
echo ""

# Méthode 3 : PIE
echo -e "${BLUE}📦 Méthode 3 : Construction avec PIE${NC}"
echo "------------------------------------"
cd 03-pie
docker build -t demo-pie . || { echo "❌ Échec de la construction PIE"; exit 1; }
cd ..
echo -e "${GREEN}✅ Image demo-pie créée${NC}"
echo ""

# Exemple pratique 1
echo -e "${BLUE}📦 Exemple Pratique 1 : Application avec xdebug${NC}"
echo "------------------------------------------------"
cd exemple-pratique
docker build -t demo-example . || { echo "❌ Échec de la construction de l'exemple"; exit 1; }
cd ..
echo -e "${GREEN}✅ Image demo-example créée${NC}"
echo ""

# Exemple pratique 2
echo -e "${BLUE}📦 Exemple Pratique 2 : Installation interactive${NC}"
echo "-------------------------------------------------"
cd exemple-pratique-2
docker build -t demo-interactive . || { echo "❌ Échec de la construction de l'exemple interactif"; exit 1; }
cd ..
echo -e "${GREEN}✅ Image demo-interactive créée${NC}"
echo ""

# Affichage de la taille des images
echo -e "${YELLOW}📊 Comparaison de la taille des images :${NC}"
echo "========================================="
docker images | grep -E "demo-vanilla|demo-pecl|demo-installer|demo-pie|demo-example|demo-interactive|REPOSITORY"
echo ""

echo -e "${GREEN}🎉 Toutes les images ont été créées avec succès !${NC}"
echo ""
echo "Pour tester les images :"
echo "  docker run --rm demo-vanilla"
echo "  docker run --rm demo-pecl"
echo "  docker run --rm demo-installer"
echo "  docker run --rm demo-pie"
echo "  docker run --rm demo-example"
echo "  docker run -it --rm demo-interactive  # Mode interactif"
echo ""
echo "Ou utilisez le Makefile :"
echo "  make run-all"

