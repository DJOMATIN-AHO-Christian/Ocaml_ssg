# Bienvenue sur mon site !

Ceci est un site généré statiquement avec le générateur maison fait en **OCaml**.

## Fonctionnalités

- ✅ Lecture de fichiers Markdown (`.md`, `.txt`)
- ✅ Application d'un template HTML principal (`template/layout.html`)
- ✅ Remplacement des balises `{{TITLE}}` et `{{CONTENT}}`
- ✅ Génération de fichiers statiques complets dans `public/`

Vous pouvez ajouter d'autres fichiers Markdown dans le répertoire `content/`, ils seront automatiquement convertis en `.html` !

## Développement

Voici un petit test de bloc de code écrit en OCaml :

```ocaml
let hw = "Hello World" in
print_endline hw
```
