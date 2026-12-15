# 🛰️ Présentation — HUD holographique 3D

Présentation interactive façon **interface holographique futuriste** : un hologramme central entouré de panneaux flottants disposés à 360°, le tout sur un **fond de galaxie spirale** animée.

> Ouvre `index.html` dans un navigateur, ou active GitHub Pages pour la voir en ligne depuis n'importe quel appareil.

## ✨ Fonctionnalités

- **Vue à 360°** : les slides sont disposées en cercle autour de l'hologramme — on tourne autour avec la souris ou le doigt
- **Fond galaxie** : galaxie spirale de 90 000 étoiles, nébuleuses et ciel étoilé complet
- **Hologramme central** : globe filaire, anneaux HUD rotatifs, graduations et grille au sol
- **Effet néon** : bloom lumineux, lignes de scan, coins HUD, horloge et compteur FPS
- **Séquence de démarrage** animée
- **Responsive** : fonctionne sur ordinateur, tablette et mobile
- **Hors ligne** : Three.js est embarqué dans `vendor/` (plus de CDN)
- **Mode fond** : `?mode=fond` → sans HUD, défilement automatique des slides (`&delay=14` pour la durée en s)

## 🎮 Contrôles

| Action | Contrôle |
|---|---|
| Slide suivante | `→`, `Espace`, `Page ↓` ou bouton **SUIV.** |
| Slide précédente | `←`, `Page ↑` ou bouton **PRÉC.** |
| Première slide | `Début` |
| Tourner autour | Glisser (souris / doigt) |
| Zoomer | Molette / pincer |
| Aller à une slide | Cliquer sur un panneau ou un losange en bas |

Après 20 s d'inactivité, la caméra reprend une rotation automatique lente.

## ✏️ Modifier le contenu

Tout le contenu est dans le bloc `DECK` en haut du script de `index.html` :

```js
const DECK = {
  title: 'PRÉSENTATION',
  slides: [
    { tag: 'INTRO', title: 'Bienvenue', lines: ['Ligne 1', 'Ligne 2', 'Ligne 3'] },
    { tag: 'DONNÉES', title: 'Les chiffres', stats: [['+42%', 'Croissance'], ['3x', 'Productivité']] },
  ],
};
```

- `lines` : jusqu'à 4 puces de texte
- `stats` : jusqu'à 3 chiffres clés `[valeur, libellé]` (remplace `lines`)
- Le nombre de slides est libre : le cercle s'adapte automatiquement

## 🖥️ Fond d'écran / économiseur d'écran (macOS)

```bash
./mac/install.sh
```

Installe un petit serveur local (lancé à la connexion), Plash (fond d'écran animé) et WebViewScreenSaver (économiseur) sur `http://localhost:8765/?mode=fond`. Désinstaller : `./mac/uninstall.sh`. Pour appliquer une modification de contenu, relancer `install.sh`.

## 🌍 Mettre en ligne (GitHub Pages)

1. **Settings** → **Pages**
2. Source : **Deploy from a branch** → branche `main`, dossier `/ (root)`
3. Enregistrer — la présentation sera disponible sur  
   `https://bdland-creator.github.io/presentation/`

## 🧱 Stack

- [Three.js](https://threejs.org/) r160 (WebGL, OrbitControls, UnrealBloomPass)
- HTML / CSS / JavaScript vanilla
- Polices Orbitron & Rajdhani (Google Fonts)

## 📁 Structure

```
presentation/
├── index.html   # La présentation complète
├── vendor/      # Three.js embarqué
├── mac/         # install.sh / uninstall.sh (fond d'écran + économiseur)
└── README.md
```
