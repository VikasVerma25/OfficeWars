<div align="center">

<img src="assets/art/officewars_title_logo.png" alt="OfficeWars" width="520">

### Settle it in the corner office.

A 2D fighting game about office life: deadlines explode, meetings block your way, and deployments go out on a Friday.

[![Play now](https://img.shields.io/badge/PLAY_NOW-in_your_browser-FFC21F?style=for-the-badge&labelColor=0B1020)](https://office-wars-alpha.vercel.app)

[![Tests](https://github.com/VikasVerma25/OfficeWars/actions/workflows/deploy.yml/badge.svg?branch=main)](https://github.com/VikasVerma25/OfficeWars/actions/workflows/deploy.yml)
![Godot 4.8](https://img.shields.io/badge/Godot-4.8-478CBF?logo=godotengine&logoColor=white)

<a href="https://office-wars-alpha.vercel.app"><img src="docs/media/gameplay.webp" alt="Devin and Morgan trade combos and both unleash their ultimates" width="800"></a>

**[office-wars-alpha.vercel.app](https://office-wars-alpha.vercel.app)** · free, nothing to install, about 26 MB to load · best on a computer with a keyboard

</div>

## The fighters

| | Fighter | Fights with | Ultimate |
|---|---|---|---|
| <img src="assets/characters/developer/face_smug.png" width="72" alt=""> | **Devin Null**<br>Software Developer | Traps and risky combos. Leaves a *Known Issue* on the floor for you to step on | **Production Deployment**: everything stops at 99% |
| <img src="assets/characters/project_manager/face_smug.png" width="72" alt=""> | **Morgan Gantt**<br>Project Manager | Pressure. Sticks a *Deadline* on you, then keeps shortening it | **Quarterly Review Apocalypse**: you meet no expectations |

Night-Shift Devin, in red and gold, is playable too. Still in hiring: Polly from HR, Regina from QA, Rex the CEO and Toby the intern.

<p align="center">
<img src="docs/media/ultimate.jpg" width="49%" alt="Morgan's ultimate, Quarterly Review Apocalypse">
<img src="docs/media/pause-menu.jpg" width="49%" alt="Pause menu with moves and combos">
</p>

## Controls

| | Keys | | Keys |
|---|---|---|---|
| Move | `A` `D` or `←` `→` | Light | `J` or `Z` |
| Jump | `W` or `↑` | Heavy | `K` or `X` |
| Crouch | `S` or `↓` | Special | `L` or `C` |
| Dash | `Shift` or double-tap | Throw | `J` + `K` |
| Guard | Hold back | Launcher | `S` + `K` |
| Pause | `P` | Ultimate | `U` or `V`, with 3 full power bars |

First combo to learn: `J` `J` `K` `L`. Press `P` in a fight for every move of your fighter.

---

# For developers

One player against the CPU, made in Godot 4.8. The fight rules run in their own deterministic simulation, separate from the graphics, so the same inputs always give the same fight.

## Run it

- **Editor:** open this folder in Godot 4.8 and press F5.
- **Browser:** export, then serve the build. Opening `index.html` directly does not work.

```
godot_console --headless --path . --export-release Web build/web/index.html
cp web/*.webp assets/fonts/BarlowCondensed-ExtraBoldItalic.ttf build/web/
python -m http.server 8123 --bind 127.0.0.1 -d build/web
```

Then open http://localhost:8123. Or run `vercel dev` in this folder and open http://localhost:3000: `vercel.json` points it at `build/web`. If `build/web` is missing, create it before exporting.

## Test

```
godot_console --headless --path . -s tests/test_combat.gd
godot_console --headless --path . -s tests/test_cpu.gd
godot_console --headless --path . -s tests/test_look.gd
node tests/test_download.mjs
```

`test_look` protects the approved look and movement, and `test_download` the loading page. `test_combat` prints a fingerprint of simulated fights. Opening the browser build with `?selftest` prints the same value in the console; they must match.

## Publish

Every push to `main` runs the tests, exports the game and publishes it on Vercel (`.github/workflows/deploy.yml`). A failed test stops it. Work on a branch and merge when it is ready for players.

It needs three secrets in GitHub under Settings > Secrets and variables > Actions: `VERCEL_TOKEN`, and `VERCEL_ORG_ID` and `VERCEL_PROJECT_ID` (the `orgId` and `projectId` in `.vercel/project.json`).

## Original artwork and audio

The source drawings, sprite atlases and audio pack are not in this repository; `.gitignore` keeps them on the owner's computer. The finished pictures and sounds in `assets/` are all the game needs. The scripts in `art_source/tools/` only work with the originals.

## Where things are

- `data/characters/*.tres`: all frame data, damage and hitboxes. Edit in the Godot Inspector.
- `scripts/combat/`: the fight rules, with no graphics.
- `scripts/view/`: figures, arena, camera, effects, HUD, menus.
- `web/`: the loading page and its pictures.
- `scripts/game/`: match flow, input, CPU opponent.
- `docs/`: design, combat system, architecture, roadmap, [HUD artwork](docs/HUD_ASSETS.md), [sounds and music](docs/AUDIO_ASSETS.md), [arenas](docs/ARENAS.md), and [the approved look](docs/APPROVED_LOOK.md).
