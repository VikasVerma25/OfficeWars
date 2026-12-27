# OfficeWars

A corporate 2.5D fighting game in Godot 4.8. Current state: **Deadline Duel**, the Stage 1 prototype: one player against the CPU, with placeholder characters.

## Play

- **Editor:** open this folder in Godot 4.8 and press F5.
- **Browser:** export, then serve the build. Opening `index.html` directly does not work.

```
godot_console --headless --path . --export-release Web build/web/index.html
python -m http.server 8123 --bind 127.0.0.1 -d build/web
```

Then open http://localhost:8123. Or run `vercel dev` in this folder and open http://localhost:3000: `vercel.json` points it at `build/web`. Press P in a fight for the controls. If `build/web` is missing, create it before exporting.

## Test

```
godot_console --headless --path . -s tests/test_combat.gd
godot_console --headless --path . -s tests/test_cpu.gd
godot_console --headless --path . -s tests/test_look.gd
```

The last one protects the approved look and movement. The first prints a fingerprint of simulated fights. Opening the browser build with `?selftest` prints the same value in the console; they must match.

## Original artwork and audio

The source drawings, 3D models, sprite atlases and audio pack are not in this repository; `.gitignore` keeps them on the owner's computer. The finished pictures and sounds in `assets/` are all the game needs. The scripts in `art_source/tools/` only work with the originals.

No permission is given to reuse the code, artwork or audio.

## Where things are

- `data/characters/*.tres`: all frame data, damage and hitboxes. Edit in the Godot Inspector.
- `scripts/combat/`: the fight rules, with no graphics.
- `scripts/view/`: figures, arena, camera, effects, HUD.
- `scripts/game/`: menus, match flow, input, CPU opponent.
- `docs/`: design, combat system, architecture, roadmap, [HUD artwork](docs/HUD_ASSETS.md), [sounds and music](docs/AUDIO_ASSETS.md), and [the approved look](docs/APPROVED_LOOK.md).
