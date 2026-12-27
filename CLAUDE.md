# OfficeWars

- The look and movement in `docs/APPROVED_LOOK.md` are approved by the owner. Don't remove or change them without asking.
- Pushing to `main` publishes the game to players. Work on a branch, and merge only when the owner agrees.
- The GitHub repository is public. Original artwork and audio stay out of it: `.gitignore` covers `art_source/` and the atlases, so never force-add them.
- After any change, run all the tests listed in `README.md`. Never loosen `tests/test_look.gd` just to make it pass.
- Every character must have unique movements, abilities, actions, power and attitude (`docs/characters/README.md`). Never reuse Devin's motion for someone else.
- **One size, always:** each fighter has a personal height ("One size" in `docs/characters/README.md`) and keeps it in every drawing: standing, hitting, falling, lying down. Measure every new or redrawn pose, and give each new fighter a size test like `_morgan_keeps_one_size`.
- The owner tests only in the browser: after a visible change, re-export `build/web` (command in `README.md`) and check that it runs in a browser.
- New HUD or menu artwork follows `docs/HUD_ASSETS.md`; new sounds and music follow `docs/AUDIO_ASSETS.md`; anything that moves in an arena follows `docs/ARENAS.md`.
- Fight music belongs to one arena. Never reuse it for another: every new arena brings its own track.
- `docs/characters/*.md` are generated: edit `art_source/tools/character_docs.py`.
