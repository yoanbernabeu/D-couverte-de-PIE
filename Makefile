.PHONY: help build-vanilla build-pecl build-installer build-pie build-example build-interactive build-all run-vanilla run-pecl run-installer run-pie run-example run-interactive run-all clean

# Couleurs pour l'affichage
BLUE := \033[0;34m
GREEN := \033[0;32m
YELLOW := \033[1;33m
NC := \033[0m

help: ## Affiche l'aide
	@echo "$(BLUE)Commandes disponibles :$(NC)"
	@echo ""
	@echo "$(GREEN)Build :$(NC)"
	@echo "  make build-vanilla    - Construire l'image PHP vanilla (sans extension)"
	@echo "  make build-pecl       - Construire l'image PECL"
	@echo "  make build-installer  - Construire l'image docker-php-extension-installer"
	@echo "  make build-pie        - Construire l'image PIE"
	@echo "  make build-example    - Construire l'image de l'exemple pratique"
	@echo "  make build-interactive - Construire l'image de l'exemple interactif (PIE)"
	@echo "  make build-all        - Construire toutes les images"
	@echo ""
	@echo "$(GREEN)Run :$(NC)"
	@echo "  make run-vanilla      - Exécuter l'image PHP vanilla"
	@echo "  make run-pecl         - Exécuter l'image PECL"
	@echo "  make run-installer    - Exécuter l'image docker-php-extension-installer"
	@echo "  make run-pie          - Exécuter l'image PIE"
	@echo "  make run-example      - Exécuter l'exemple pratique"
	@echo "  make run-interactive  - Exécuter l'exemple interactif (PIE)"
	@echo "  make run-all          - Exécuter toutes les images"
	@echo ""
	@echo "$(GREEN)Maintenance :$(NC)"
	@echo "  make clean            - Supprimer toutes les images"
	@echo "  make sizes            - Afficher la taille des images"
	@echo ""

# ============================================================
# Build des images
# ============================================================

build-vanilla: ## Construire l'image PHP vanilla
	@echo "$(BLUE)Construction de l'image PHP vanilla...$(NC)"
	@cd 00-vanilla && docker build -t demo-vanilla .
	@echo "$(GREEN)✓ Image demo-vanilla créée$(NC)"

build-pecl: ## Construire l'image PECL
	@echo "$(BLUE)Construction de l'image PECL...$(NC)"
	@cd 01-pecl && docker build -t demo-pecl .
	@echo "$(GREEN)✓ Image demo-pecl créée$(NC)"

build-installer: ## Construire l'image docker-php-extension-installer
	@echo "$(BLUE)Construction de l'image docker-php-extension-installer...$(NC)"
	@cd 02-docker-php-extension-installer && docker build -t demo-installer .
	@echo "$(GREEN)✓ Image demo-installer créée$(NC)"

build-pie: ## Construire l'image PIE
	@echo "$(BLUE)Construction de l'image PIE...$(NC)"
	@cd 03-pie && docker build -t demo-pie .
	@echo "$(GREEN)✓ Image demo-pie créée$(NC)"

build-example: ## Construire l'image de l'exemple pratique
	@echo "$(BLUE)Construction de l'exemple pratique...$(NC)"
	@cd exemple-pratique && docker build -t demo-example .
	@echo "$(GREEN)✓ Image demo-example créée$(NC)"

build-interactive: ## Construire l'image de l'exemple interactif
	@echo "$(BLUE)Construction de l'exemple interactif PIE...$(NC)"
	@cd exemple-pratique-2 && docker build -t demo-interactive .
	@echo "$(GREEN)✓ Image demo-interactive créée$(NC)"

build-all: build-vanilla build-pecl build-installer build-pie build-example build-interactive ## Construire toutes les images
	@echo ""
	@echo "$(GREEN)========================================$(NC)"
	@echo "$(GREEN)✓ Toutes les images ont été créées !$(NC)"
	@echo "$(GREEN)========================================$(NC)"
	@echo ""
	@make sizes

# ============================================================
# Exécution des images
# ============================================================

run-vanilla: ## Exécuter l'image PHP vanilla
	@echo "$(YELLOW)Test de l'image PHP vanilla :$(NC)"
	@docker run --rm demo-vanilla

run-pecl: ## Exécuter l'image PECL
	@echo "$(YELLOW)Test de l'image PECL :$(NC)"
	@docker run --rm demo-pecl

run-installer: ## Exécuter l'image docker-php-extension-installer
	@echo "$(YELLOW)Test de l'image docker-php-extension-installer :$(NC)"
	@docker run --rm demo-installer

run-pie: ## Exécuter l'image PIE
	@echo "$(YELLOW)Test de l'image PIE :$(NC)"
	@docker run --rm demo-pie

run-example: ## Exécuter l'exemple pratique
	@echo "$(YELLOW)Exécution de l'exemple pratique :$(NC)"
	@docker run --rm demo-example

run-interactive: ## Exécuter l'exemple interactif PIE
	@echo "$(YELLOW)Démo interactive PIE (composer.json) :$(NC)"
	@echo "$(BLUE)Vous allez entrer dans le conteneur. Tapez 'pie install' pour démarrer la démo$(NC)"
	@echo "$(BLUE)Tapez 'exit' pour quitter le conteneur$(NC)"
	@echo ""
	@docker run -it --rm --entrypoint /bin/bash demo-interactive

run-all: run-vanilla run-pecl run-installer run-pie run-example ## Exécuter toutes les images
	@echo ""
	@echo "$(GREEN)========================================$(NC)"
	@echo "$(GREEN)✓ Tous les tests sont terminés !$(NC)"
	@echo "$(GREEN)========================================$(NC)"

# ============================================================
# Maintenance
# ============================================================

clean: ## Supprimer toutes les images
	@echo "$(YELLOW)Nettoyage des images Docker...$(NC)"
	@docker rmi demo-vanilla demo-pecl demo-installer demo-pie demo-example demo-interactive 2>/dev/null || true
	@echo "$(GREEN)✓ Nettoyage terminé$(NC)"

sizes: ## Afficher la taille des images
	@echo "$(BLUE)Taille des images :$(NC)"
	@docker images | grep -E "REPOSITORY|demo-vanilla|demo-pecl|demo-installer|demo-pie|demo-example|demo-interactive" || echo "Aucune image trouvée"

# ============================================================
# Raccourcis
# ============================================================

all: build-all run-all ## Construire et exécuter tout

