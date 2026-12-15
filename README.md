# 🛰️ Présentation — HUD holographique 3D

Présentation interactive façon **interface holographique futuriste** : un hologramme central entouré de panneaux flottants disposés à 360°, le tout sur un **fond de galaxie spirale** animée.

> Ouvre `index.html` dans un navigateur, ou active GitHub Pages pour la voir en ligne depuis n'importe quel appareil.

## ✨ Contenu — Mandala Team Lead SDR

La galaxie représente le mandala : **100 % des démos held chaque mois**.

- **Hologramme central + panneau haut** = l'objectif (25/40 held en novembre d'après HubSpot, 2 held en décembre au 15/12, show rate, calls par SDR…)
- **8 systèmes planétaires** = les 8 piliers (Pilotage pipe, Coaching calls, 1:1 et suivi, Prospection, Enablement, Reporting, Onboarding, Animation), chacun avec son panneau
- **64 planètes** = les 64 moyens. Couleur = automatisation (vert auto · orange semi-auto · gris manuel), anneau rose = case prioritaire Pareto (12)
- **Clic sur une planète** → fiche : QUOI / COMMENT / TIMEBOX / KPI
- Hologramme, bloom néon, galaxie spirale, Voie lactée, séquence de démarrage, responsive
- **Hors ligne** : Three.js est embarqué dans `vendor/`
- **Mode fond** : `?mode=fond` → sans HUD ; parcourt objectif → piliers → chaque moyen avec sa fiche (`&delay=8` : secondes par étape)

## 🎮 Contrôles

| Action | Contrôle |
|---|---|
| Pilier suivant | `→`, `Espace`, `Page ↓` ou bouton **SUIV.** |
| Pilier précédent | `←`, `Page ↑` ou bouton **PRÉC.** |
| Objectif | `Début` |
| Tourner autour | Glisser (souris / doigt) |
| Zoomer | Molette / pincer |
| Fiche d'un moyen | Cliquer sur une planète (`Échap` pour fermer) |
| Aller à un pilier | Cliquer sur un panneau ou un losange en bas |

Après 20 s d'inactivité, la caméra reprend une rotation automatique lente.

## ✏️ Modifier le contenu

Les données sont dans les blocs `OBJECTIF` et `PILLARS` en haut du script de `index.html`. Un moyen = `[nom, niveau, pareto, quoi, comment, timebox, kpi]` (niveau : `A` auto · `S` semi-auto · `M` manuel ; pareto : `1` ou `0`). Chaque pilier compte 8 moyens.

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
