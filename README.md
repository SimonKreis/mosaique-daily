# Mosaïque Daily

**[English](#english) · [Français](#français)**

![The seven fields drawn by Mosaïque Daily](docs/apercu.jpg)

---

## English

An [Omarchy](https://omarchy.org) plugin that gives you **a new generative
wallpaper every day, with nothing to choose**. It is the automatic fork of
[Mosaïque](https://github.com/SimonKreis/mosaique).

Each day, the date picks a **stationary, isotropic and ergodic random field**
(a texture whose law is the same everywhere and in every direction: no centre,
no grid, no repeating motif), a spectral multi-colour gradient, a style
(circles, ASCII, squares, pixels) and a cell size. The image is rendered at your largest screen's exact
resolution, saved to the current theme's background folder, and set as your
wallpaper.

### Install

```bash
omarchy plugin add https://github.com/SimonKreis/mosaique-daily --enable
```

Requirements: Python 3 and Chromium (both ship with Omarchy). Any other
Chromium-based browser works too.

### What it does, exactly

- Every 5 minutes, and when you log in, the plugin checks whether today's
  wallpaper exists. If not, it renders it (about 1 second) and applies it with
  `omarchy theme bg set`. Polling, rather than a 24-hour timer, keeps it right
  across suspend.
- Images are named `mosaique-daily-YYYY-MM-DD.png` and saved in
  `~/.config/omarchy/backgrounds/<theme>/`, so they also show up in the
  background picker and in `omarchy theme bg next`. Only the last 7 are kept;
  the plugin never touches any other file.
- Everything runs locally. No network access.
- The same date always gives the same image.

### Commands

```bash
omarchy-shell mosaique-daily status   # today's image and its description
omarchy-shell mosaique-daily again    # another variation for today
omarchy-shell mosaique-daily pause    # stop the daily rotation
omarchy-shell mosaique-daily resume
```

The renderer also works on its own: `bin/mosaique-daily --help`.

### The choices it makes for you

| | Drawn from | Weight |
|---|---|---|
| Field | Ink, Flow, 1/f fractal, Caustics, Turing, Crackle, Physarum | Ink ×2 |
| Gradient | Cubehelix (a new gradient each day), Spectrum, Turbo, Viridis, Plasma, Magma, Inferno | Cubehelix ×3, Spectrum ×2 |
| Style | circles, ASCII, squares, pixels | circles ×3, ASCII ×2 |
| Cell size | divisors of gcd(width, height) between 12 and 32 px | equal |

The preferences sit at the top of `bin/mosaique-daily`. Only fields that
satisfy the formal rule are drawn; the definitions, the rules of application
and the source of every field are in [docs/METHODE.md](docs/METHODE.md).

### Uninstall

```bash
omarchy plugin remove mosaique-daily
```

Rendered images stay in your backgrounds folder until you delete them.

---

## Français

Un plugin [Omarchy](https://omarchy.org) qui donne **un nouveau fond d'écran
génératif chaque jour, sans rien choisir**. C'est le fork automatique de
[Mosaïque](https://github.com/SimonKreis/mosaique).

Chaque jour, la date tire un **champ aléatoire stationnaire, isotrope et
ergodique** (une texture dont la loi est la même partout et dans toutes les
directions : pas de centre, pas de grille, pas de motif qui se répète), un
dégradé spectral multicolore, un rendu (cercles, ASCII, carrés, pixels) et une
taille de cellule. L'image est rendue à la
résolution exacte de ton plus grand écran, enregistrée dans le dossier de
fonds d'écran du thème actif et appliquée.

### Installer

```bash
omarchy plugin add https://github.com/SimonKreis/mosaique-daily --enable
```

Il faut Python 3 et Chromium (fournis avec Omarchy). Tout autre navigateur
basé sur Chromium fonctionne aussi.

### Ce qu'il fait, exactement

- Toutes les 5 minutes, et à l'ouverture de session, le plugin vérifie si le
  fond du jour existe. Sinon, il le rend (environ 1 seconde) et l'applique avec
  `omarchy theme bg set`. Vérifier souvent plutôt qu'armer un minuteur de
  24 h le garde juste après une mise en veille.
- Les images s'appellent `mosaique-daily-AAAA-MM-JJ.png` et vont dans
  `~/.config/omarchy/backgrounds/<thème>/` : elles apparaissent aussi dans le
  sélecteur de fonds et dans `omarchy theme bg next`. Seules les 7 dernières
  sont gardées ; le plugin ne touche à aucun autre fichier.
- Tout se passe en local. Aucun accès réseau.
- La même date donne toujours la même image.

### Commandes

```bash
omarchy-shell mosaique-daily status   # l'image du jour et sa description
omarchy-shell mosaique-daily again    # une autre variation pour aujourd'hui
omarchy-shell mosaique-daily pause    # suspend la rotation quotidienne
omarchy-shell mosaique-daily resume
```

Le moteur fonctionne aussi seul : `bin/mosaique-daily --help`.

### Les choix qu'il fait pour toi

| | Tiré parmi | Poids |
|---|---|---|
| Champ | Encre, Flux, Fractal 1/f, Caustiques, Turing, Craquelure, Physarum | Encre ×2 |
| Dégradé | Cubehelix (un nouveau dégradé chaque jour), Spectre, Turbo, Viridis, Plasma, Magma, Inferno | Cubehelix ×3, Spectre ×2 |
| Rendu | cercles, ASCII, carrés, pixels | cercles ×3, ASCII ×2 |
| Cellule | diviseurs du PGCD de la résolution, entre 12 et 32 px | égaux |

Les préférences sont en tête de `bin/mosaique-daily`. Seuls les champs qui
satisfont la règle formelle sont tirés ; les définitions, les règles
d'application et la source de chaque champ sont dans [docs/METHODE.md](docs/METHODE.md).

### Désinstaller

```bash
omarchy plugin remove mosaique-daily
```

Les images déjà rendues restent dans ton dossier de fonds d'écran jusqu'à ce
que tu les supprimes.

---

## License / Licence

MIT
