# PIE : L'alternative moderne à PECL pour les extensions PHP

> Démo comparative des trois approches d'installation d'extensions PHP dans Docker

📺 **Ce repository accompagne une vidéo YouTube (à venir)** de la chaîne [YoanDev](https://www.youtube.com/@yoandevco) : [Installer vos extensions PHP HYPER SIMPLEMENT avec PIE](https://youtu.be/-qH4YLFlj6M)

---

## 🎯 Contexte : 30 ans d'évolution PHP

PHP fête ses 30 ans en 2025 ! Durant ces trois décennies, l'écosystème s'est considérablement enrichi :

- **1999** : PEAR pose les bases de la réutilisation de code
- **2003** : PECL facilite l'intégration d'extensions compilées
- **2012** : Composer révolutionne la gestion des dépendances
- **2024** : PIE arrive comme alternative moderne à PECL

Cette démo compare **l'état de base** de PHP puis les **trois méthodes** actuelles pour installer des extensions PHP (ici **xdebug** sur PHP 8.4).

---

## 📦 Cas 0 : PHP Vanilla - L'état de base

Avant toute installation d'extension, voici l'état de base de PHP 8.4.

### Dockerfile

📄 **Voir le code source** : [`00-vanilla/Dockerfile`](00-vanilla/Dockerfile)

### Utilisation avec Makefile

```bash
make build-vanilla    # Construire l'image
make run-vanilla      # Tester l'image
```

### 📊 Constat

- **Taille** : 541MB (la plus petite)
- **Extensions** : Seulement les extensions par défaut (OPcache)
- **xdebug** : ❌ Non installé
- **État** : Configuration de base, prête pour ajout d'extensions

---

## 🔧 Méthode 1 : PECL - L'approche traditionnelle

PECL est utilisé depuis plus de 20 ans pour l'installation des extensions PHP, mais présente aujourd'hui des limites.

### Dockerfile

📄 **Voir le code source** : [`01-pecl/Dockerfile`](01-pecl/Dockerfile)

### Utilisation avec Makefile

```bash
make build-pecl    # Construire l'image
make run-pecl      # Tester l'image
```

### ❌ Limites de PECL

- **Complexité** : Installation manuelle des dépendances système
- **Processus verbeux** : Multiples étapes nécessaires
- **Gestion séparée** : Pas d'intégration avec l'écosystème moderne PHP
- **Courbe d'apprentissage** : Nécessite une connaissance approfondie
- **Maintenance** : Nettoyage manuel des packages temporaires

---

## 🚀 Méthode 2 : docker-php-extension-installer - La solution communautaire

Un excellent outil créé par la communauté spécifiquement pour Docker.

### Dockerfile

📄 **Voir le code source** : [`02-docker-php-extension-installer/Dockerfile`](02-docker-php-extension-installer/Dockerfile)

### Utilisation avec Makefile

```bash
make build-installer    # Construire l'image
make run-installer      # Tester l'image
```

### ✅ Avantages

- **Simplicité** : Une seule ligne de commande
- **Automatisation** : Gestion complète des dépendances
- **Optimisation** : Nettoyage automatique, image allégée
- **Fiabilité** : Largement testé par la communauté
- **Spécialisé Docker** : Parfait pour les conteneurs

---

## 🎯 Méthode 3 : PIE - L'avenir de PHP (PHP Foundation)

PIE (PHP Installer for Extensions) est le **nouveau standard officiel** développé par la PHP Foundation pour moderniser l'installation des extensions PHP.

### Pourquoi PIE ?

PIE vise à simplifier et moderniser l'installation des extensions PHP, **de la même manière que Composer a révolutionné la gestion des dépendances** pour les projets PHP. Les extensions proviennent directement de **Packagist**, garantissant une intégration transparente avec l'écosystème PHP moderne.

### Dockerfile

📄 **Voir le code source** : [`03-pie/Dockerfile`](03-pie/Dockerfile)

### Utilisation avec Makefile

```bash
make build-pie    # Construire l'image
make run-pie      # Tester l'image
```

### 🌟 Les avantages de PIE

#### 1. **Expérience similaire à Composer**
PIE traite les extensions comme des éléments de première classe dans l'écosystème PHP avec une syntaxe familière :

```bash
pie install xdebug/xdebug          # Format vendor/package
pie install xdebug/xdebug:^3.3     # Gestion des versions
```

#### 2. **Intégration avec Packagist**
Les extensions peuvent être déclarées comme des dépendances dans vos projets, facilitant leur gestion via l'écosystème Composer.

#### 3. **Installation simplifiée**
Une seule commande pour installer des extensions :

```bash
pie install xdebug/xdebug
```

#### 4. **Gestion moderne des versions**
PIE permet d'installer facilement des versions spécifiques, garantissant une compatibilité optimale :

```bash
pie install xdebug/xdebug:^3.3.0
```

#### 5. **Adapté aux workflows modernes**
PIE s'intègre parfaitement dans les pipelines CI/CD et les environnements de développement actuels.

#### 6. **Support officiel**
Développé par la **PHP Foundation** en collaboration avec les mainteneurs d'extensions, PIE est destiné à devenir le nouveau standard.

### 📦 Extensions disponibles

Toutes les extensions disponibles peuvent être trouvées sur [Packagist.org/extensions](https://packagist.org/extensions).

---

## 📊 Comparaison complète

| Critère | Vanilla | PECL | docker-php-extension-installer | PIE |
|---------|---------|------|-------------------------------|-----|
| **Extensions** | ❌ Aucune | ✅ xdebug | ✅ xdebug | ✅ xdebug |
| **Taille** | 541MB | 571MB | 542MB | 617MB |
| **Année** | Base | 2003 | ~2020 | 2024 |
| **Simplicité** | ⭐⭐⭐⭐⭐ | ⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| **Syntaxe** | - | `pecl install xdebug` | `install-php-extensions xdebug` | `pie install xdebug/xdebug` |
| **Format** | - | Nom simple | Nom simple | `vendor/package` (Composer) |
| **Source** | - | pecl.php.net | PECL | Packagist |
| **Gestion dépendances** | - | Manuel | Automatique | ? |
| **Gestion versions** | - | Limitée | Limitée | Avancée (semantic versioning) |
| **Support officiel** | PHP | PECL | Communauté | **PHP Foundation** |
| **Intégration** | - | Séparée | Docker | Packagist/Composer |
| **Cible** | Base | Universel | **Docker** | Universel |
| **Futur** | Permanent | Maintenance | Actif | **Standard futur** |

---

## 🚀 Utilisation avec Makefile

Le projet inclut un Makefile pour simplifier les opérations :

### Build individuel
```bash
make build-vanilla       # Construire l'image PHP vanilla (sans extension)
make build-pecl          # Construire l'image PECL
make build-installer     # Construire l'image docker-php-extension-installer
make build-pie           # Construire l'image PIE
make build-example       # Construire l'exemple pratique 1
make build-interactive   # Construire l'exemple pratique 2 (interactif)
make build-all           # Construire toutes les images
```

### Exécution individuelle
```bash
make run-vanilla         # Exécuter l'image PHP vanilla
make run-pecl            # Exécuter l'image PECL
make run-installer       # Exécuter l'image installer
make run-pie             # Exécuter l'image PIE
make run-example         # Exécuter l'exemple pratique 1
make run-interactive     # Exécuter l'exemple pratique 2 (shell interactif)
make run-all             # Exécuter toutes les images
```

### Maintenance
```bash
make clean            # Supprimer toutes les images
make sizes            # Afficher la taille des images
make all              # Construire ET exécuter tout
```

### Aide
```bash
make help             # Afficher l'aide complète
```

---

## 💼 Exemples Pratiques

### 📝 Exemple Pratique 1 : Application PHP avec xdebug

Cet exemple montre une application PHP réelle utilisant xdebug installé via PIE.

#### Structure et fichiers

```
exemple-pratique/
├── Dockerfile        # Installation de PIE et xdebug
├── app.php          # Application de démonstration
└── README.md        # Documentation
```

📄 **Fichiers sources** :
- [`exemple-pratique/Dockerfile`](exemple-pratique/Dockerfile)
- [`exemple-pratique/app.php`](exemple-pratique/app.php)
- [`exemple-pratique/README.md`](exemple-pratique/README.md)

#### Construction et exécution

```bash
make build-example    # Construire l'image
make run-example      # Exécuter l'application
```

#### Ce que l'application fait

L'application démontre l'utilisation de xdebug pour :
- ✅ Tracer les appels de fonctions
- ✅ Obtenir des informations sur les performances
- ✅ Vérifier que l'extension est correctement chargée

---

### 🎯 Exemple Pratique 2 : Installation Interactive avec composer.json

Cet exemple démontre la capacité de PIE à analyser un fichier `composer.json` et à proposer **interactivement** l'installation des extensions PHP manquantes.

#### Fonctionnalité démontrée

Lorsque vous exécutez `pie install` dans un répertoire de projet contenant un `composer.json`, PIE :
1. 📋 Scanne les dépendances du projet
2. ✅ Vérifie les extensions déjà installées
3. ⚠️ Identifie les extensions manquantes
4. 💬 Vous propose **interactivement** de les installer

#### Structure et fichiers

```
exemple-pratique-2/
├── Dockerfile        # Installation de PIE et Composer
├── composer.json     # Dépendances du projet (redis, xdebug)
└── composer.lock     # Généré automatiquement dans le Dockerfile
```

📄 **Fichiers sources** :
- [`exemple-pratique-2/Dockerfile`](exemple-pratique-2/Dockerfile)
- [`exemple-pratique-2/composer.json`](exemple-pratique-2/composer.json)

#### Construction et exécution interactive

```bash
# 1. Construire l'image (génère composer.lock automatiquement)
make build-interactive

# 2. Lancer le conteneur en mode interactif
make run-interactive
```

#### Ce qui se passe

Une fois dans le conteneur, vous verrez un message d'accueil :

```
===========================================
  🥧 Démo PIE Interactive
===========================================

Ce projet (composer.json) nécessite :
  ✅ json (déjà installée)
  ✅ mbstring (déjà installée)
  ❌ redis (manquante)
  ❌ xdebug (manquante)

💡 Pour lancer la démo, tapez :
   pie install

PIE va scanner le composer.json et vous
proposer d'installer les extensions manquantes.
===========================================
```

#### Utilisation interactive

Une fois dans le conteneur, tapez :

```bash
pie install
```

PIE va alors scanner le `composer.json`, détecter les extensions manquantes (`redis` et `xdebug`), et vous proposer interactivement de les installer.

#### Pourquoi c'est important ?

Cette fonctionnalité est **puissante** pour :
- 🔍 **Audit de projet** : Vérifier rapidement quelles extensions manquent
- 🚀 **Onboarding** : Faciliter la configuration pour nouveaux développeurs
- 🔧 **CI/CD** : Détecter les dépendances manquantes avant le déploiement
- 📦 **Gestion de dépendances** : Traiter les extensions comme des packages Composer

**💡 Point technique** : Le `composer.lock` est généré automatiquement dans le Dockerfile en ignorant les extensions manquantes (via `--ignore-platform-req`), car c'est justement le but de cette démo de les installer avec PIE de manière interactive !

---

## 🎬 Démo rapide

### Démo complète (toutes les méthodes)

```bash
# 1. Construire toutes les images
make build-all

# 2. Tester toutes les images
make run-all

# 3. Comparer les tailles
make sizes
```

### Démo de l'exemple pratique 1 (application avec xdebug)

```bash
# Construire et exécuter l'application
make build-example
make run-example
```

### Démo interactive (exemple pratique 2)

```bash
# 1. Construire l'image interactive
make build-interactive

# 2. Lancer le conteneur en mode interactif
make run-interactive

# 3. Dans le conteneur, taper :
pie install

# 4. Suivre les instructions interactives pour installer redis et xdebug

# 5. Quitter le conteneur
exit
```

---

## 🌟 Pourquoi choisir PIE ?

### Pour les nouveaux projets
PIE représente **l'avenir de l'installation d'extensions PHP**. Avec son support officiel de la PHP Foundation et son intégration avec Packagist, c'est le choix naturel pour tout nouveau projet.

### Pour les projets existants
La transition est fluide si vous utilisez déjà Composer. La syntaxe `vendor/package` est familière et intuitive.

### Pour les pipelines CI/CD
PIE s'intègre parfaitement dans les workflows modernes et automatisés, facilitant la reproductibilité des environnements.

---

## 📚 Ressources

### Documentation officielle
- **PIE** : [github.com/php/pie](https://github.com/php/pie)
- **PHP Foundation** : [thephp.foundation](https://thephp.foundation/)
- **Packagist** : [packagist.org](https://packagist.org/)

### Outils communautaires
- **docker-php-extension-installer** : [github.com/mlocati/docker-php-extension-installer](https://github.com/mlocati/docker-php-extension-installer)

### Articles de référence
- [SensioLabs : Introduction à PIE](https://sensiolabs.com/fr/blog/2024/introduction-a-pie-installateur-pour-les-extensions-php)
- [JoliCode : À la découverte de PIE](https://jolicode.com/blog/a-la-decouverte-de-pie-lalternative-moderne-a-pecl-pour-les-extensions-php)

---

## 🎯 Conclusion

### L'évolution logique de l'écosystème PHP

Tout comme **Composer** a remplacé PEAR pour la gestion des bibliothèques, **PIE** est destiné à remplacer PECL pour la gestion des extensions. Cette évolution naturelle apporte :

- Une **expérience unifiée** avec Composer
- Une **intégration transparente** avec Packagist
- Une **gestion moderne** des versions
- Un **support officiel** de la PHP Foundation

### Recommandations

| Situation | Outil recommandé |
|-----------|------------------|
| **Nouveau projet** | ✅ **PIE** - C'est le futur |
| **Projet Docker** | ✅ docker-php-extension-installer OU PIE |
| **Projet legacy** | PECL (migration vers PIE recommandée) |
| **CI/CD moderne** | ✅ **PIE** - Intégration fluide |

### L'avenir est maintenant

PIE en est encore à ses débuts, mais la communauté l'adopte rapidement. La PHP Foundation continue d'améliorer PIE et d'étendre la prise en charge pour davantage d'extensions.

**Dites adieu aux étapes d'installation manuelles complexes et profitez d'un outil moderne pour vos extensions PHP !**

---

**Prêt à passer au niveau supérieur ?** 🚀

Testez PIE dès aujourd'hui et rejoignez le futur de l'écosystème PHP !
