# Générateur de Site Web Statique en OCaml

Ce projet est un générateur de site web statique simple et efficace écrit en OCaml. Il parcourt un dossier contenant des fichiers Markdown (`.md`), les convertit en HTML, incorpore le contenu dans un modèle HTML personnalisé (`template/layout.html`) et sauvegarde les fichiers finaux rendus dans le dossier `public/`.

## Fonctionnement

1. **`content/`** : Placez tous vos fichiers Markdown (`.md` ou `.txt`) ici.
2. **`template/layout.html`** : Contient le squelette HTML de votre site. Le programme remplace automatiquement `{{TITLE}}` par le nom du fichier (capitalisé) et `{{CONTENT}}` par le HTML généré à partir du Markdown.
3. **`public/`** : Les fichiers HTML finaux y sont déposés, prêts à être hébergés.

## Prérequis

Pour compiler et exécuter ce projet, vous aurez besoin de :

- **OCaml**
- **Dune** (Le système de build OCaml)
- Le gestionnaire de paquets **Opam**

## Installation des dépendances

Le projet utilise les bibliothèques `omd` (pour l'analyse du Markdown) et `str` (pour les expressions régulières et le remplacement de chaînes).
Installez la dépendance requise :

```bash
opam install omd
```

## Compilation et exécution

### via Docker (Recommandé sur Windows)

Si vous avez Docker d'installé, vous pouvez facilement exécuter le projet sans avoir à installer OCaml sur votre machine.

```bash
docker-compose up
```
Cette commande va lancer un conteneur temporaire, compiler le projet et générer votre site web dans le dossier `public/`.

### via OCaml en natif

À la racine du projet (`ocaml_ssg`), utilisez dune pour compiler et lancer le programme d'un seul coup :

```bash
dune exec ssg
```

Le programme indiquera dans la console quels fichiers ont été générés. Pour voir le résultat, ouvrez simplement `public/index.html` dans votre navigateur web !
