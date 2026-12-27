# OfficeWars

A corporate 2D fighting game with hand-drawn style fighters, made in Godot 4.8. Current state: one player against the CPU. Devin and Morgan are playable, each with their own drawings, movement, powers and ultimate. On the title screen, R changes your rival.

## Play

- **Editor:** open this folder in Godot 4.8 and press F5.
- **Browser:** export, then serve the build. Opening `index.html` directly does not work.

```
godot_console --headless --path . --export-release Web build/web/index.html
cp web/*.webp assets/fonts/BarlowCondensed-ExtraBoldItalic.ttf build/web/
python -m http.server 8123 --bind 127.0.0.1 -d build/web
```

Then open http://localhost:8123. Or run `vercel dev` in this folder and open http://localhost:3000: `vercel.json` points it at `build/web`. Press P in a fight for the controls. If `build/web` is missing, create it before exporting.

## Test

```
godot_console --headless --path . -s tests/test_combat.gd
godot_console --headless --path . -s tests/test_cpu.gd
godot_console --headless --path . -s tests/test_look.gd
node tests/test_download.mjs
```

The last one protects the approved look and movement. The first prints a fingerprint of simulated fights. Opening the browser build with `?selftest` prints the same value in the console; they must match.

## Publish

Every push to `main` runs the tests, exports the game and publishes it on Vercel (`.github/workflows/deploy.yml`). A failed test stops it. Work on a branch and merge when it is ready for players.

It needs three secrets in GitHub under Settings > Secrets and variables > Actions: `VERCEL_TOKEN`, and `VERCEL_ORG_ID` and `VERCEL_PROJECT_ID` (the `orgId` and `projectId` in `.vercel/project.json`).

## Original artwork and audio

The source drawings, sprite atlases and audio pack are not in this repository; `.gitignore` keeps them on the owner's computer. The finished pictures and sounds in `assets/` are all the game needs. The scripts in `art_source/tools/` only work with the originals.



## Where things are

- `data/characters/*.tres`: all frame data, damage and hitboxes. Edit in the Godot Inspector.
- `scripts/combat/`: the fight rules, with no graphics.
- `scripts/view/`: figures, arena, camera, effects, HUD.
- `web/`: the loading page and its pictures.
- `scripts/game/`: menus, match flow, input, CPU opponent.
- `docs/`: design, combat system, architecture, roadmap, [HUD artwork](docs/HUD_ASSETS.md), [sounds and music](docs/AUDIO_ASSETS.md), [arenas](docs/ARENAS.md), and [the approved look](docs/APPROVED_LOOK.md).
