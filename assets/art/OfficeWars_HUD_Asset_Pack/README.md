# OfficeWars — Arcade HUD Art Pack

An original visual language for the OfficeWars fighting game: dark indigo and graphite metal, teal player-one energy, amber player-two energy, gold victory accents, and red critical warnings. The artwork is designed to complement colorful stylized office arenas and characters. No character artwork has been generated or altered.

## Contents

The pack includes 62 individual RGBA PNG sprites, five original source atlases, a JSON manifest of sprite IDs, paths, source rectangles and dimensions, and extraction/compositing scripts for reproducibility. Rebuilding is optional: the sprites are delivered ready to use. ImageMagick is required only if rebuilding the pack.

| Folder under `sprites/` | Count | Use |
|---|---:|---|
| health | 6 | 2 blank housings; teal, orange, critical red and delayed damage fills |
| health_stages | 12 | 100, 75, 50, 25, 10 and 0 percent for each player |
| portrait | 2 | Blank left and right portrait/nameplate frames |
| portrait_states | 8 | Guard, attack, critical and ultimate-ready variants per player |
| power | 8 | 0–3 filled power segments for each player; P2 mirrored |
| timer | 2 | Normal and urgent timer housings |
| quarters | 4 | Blank quarter label, empty score diamond and two team-colored won diamonds |
| status | 3 | Guard, attack and critical status badges |
| ultimate | 3 | Charging, ready and cooldown icons |
| callouts | 8 | Quarter 1, Fight, Counter, Critical, Combo, Ultimate Ready, Time Up, K.O. |
| results | 6 | You Win, You Lose, Draw, Perfect, Exceeds Expectations, Needs Improvement |

## State mapping

### Health

Prefer the independent layers for arbitrary health values. Start with `health_frame_p1.png` or `health_frame_p2.png`, then clip a full-length fill graphic inside the recess to the current health ratio.

| Health | Fill | Feedback |
|---|---|---|
| 76–100% | Normal team color | Stable |
| 51–75% | Normal team color | Brief hit reaction |
| 26–50% | Normal team color | Use damage-trail layer to animate recent losses |
| 11–25% | Critical red | Pulse red; show critical badge |
| 1–10% | Critical red | Faster but subtle pulse |
| 0% | Empty housing | Trigger KO once |

These cutoffs are proposed game design values, not required mechanics. The precomposed snapshots are examples at 100/75/50/25/10/0%; **do not quantize real health to six states** if the combat engine supports continuous health.

**Layer placement, pixels in the 887×226 housing sprite:**

- P1 fill recess: x=151, y=106, width=675, height=68.
- P2 fill recess: x=60, y=106, width=682, height=68.
- Normal fill source main-art crop: x=38, y=44, width=813, height=71.
- Critical/damage-trail source main-art crop: x=36, y=47, width=815, height=74.
- Mirror the fill horizontally for P2 before resizing to the recess dimensions. Preserve the full fill scale at all health values; clip to the appropriate width rather than horizontally stretching it as health decreases.
- Snapshots follow the supplied screenshot: P1 retains health toward the center/right end; P2 retains health toward the center/left end. Change the clip origin if preferred.
- Layer order: empty frame, delayed-damage fill behind the current-health fill, current health. Delayed damage should decay to the current health after a short delay (suggested 250–500 ms).

### Portrait/nameplate

Use the appropriate `portrait_nameplate_p*.png` as the base. Insert the character's existing portrait **behind** the transparent opening, and render their live name on the empty metal plate. Do not render the source atlas directly as a frame. Use the precomposed variants in `portrait_states/` to switch the status badge without changing the frame size:

| State | Filename suffix |
|---|---|
| Neutral | Base nameplate |
| Blocking | `guard` |
| Attack/boost | `attack` |
| Low HP or hit reaction | `critical` |
| Ultimate ready | `ultimate` |

Prioritize critical HP over ultimate readiness if both status conditions are true, and communicate readiness again in the bottom meter. Use the character's actual expression portrait to communicate fear, determination, victory or defeat rather than recoloring their face. The state sprites intentionally contain no character portraits.

Suggested portrait aperture for P1: x≈160–350, y≈68–235 on the 887×309 sprite. P2 uses the right-hand opening (approximately mirrored). Clip the character portrait to the chamfered inner aperture; verify placement with your specific character art. Place names in the outer wing: P1 x≈420–775, P2 x≈110–465. Use medium/large uppercase or title-case condensed font with white fill, dark 1–2 px stroke and subtle shadow. Fit long names by shrinking sensibly or using a shorter display name instead of wrapping.

### Power and ultimate

Use `power_p1_0.png` through `power_p1_3.png` and the corresponding P2 images. All sprites in this set share dimensions (887×215). Stage 3 adds a gold energized frame. The P2 images have been mirrored in the extracted assets.

- 0: no complete segment.
- 1: one complete segment.
- 2: two complete segments.
- 3: all complete; trigger the ready transition.

Use the independent ultimate charging/ready/cooldown icon alongside the meter. Only display the ready icon or text when the ability is actually available; show cooldown after use if supported by the game. If partial segment charge is needed, render it dynamically with a masked tint/overlay rather than stretching the stage sprites. Suggested animation: 120–180 ms pulse on each filled segment; one gold/teal flash when full, then a calm glow. Avoid continuous excessive flashing.

### Timer and quarters won

- `timer_normal.png`: render the **live** game time or clock in its interior.
- `timer_urgent.png`: switch during the final seconds / end-of-quarter warning.
- `quarter_label.png`: blank gold badge for any quarter number or live round label. The large Quarter 1 announcement is supplied; render Quarter 2+ dynamically with a matching bold condensed display font.
- Use an empty diamond for an unclaimed quarter and a colored diamond for each quarter won. Keep the total diamond count aligned with the game's existing winning condition, rather than assuming a fixed rule.

### Event callouts and appraisals

| Trigger | Asset |
|---|---|
| Opening of the first quarter | quarter_1 |
| Start of active combat | fight |
| Counterattack is registered | counter |
| Critical hit | critical |
| Combo threshold | combo (live combo number can be rendered nearby) |
| Ultimate becomes usable | ultimate_ready_text |
| Clock expires | time_up |
| Fighter reaches 0 HP | ko |
| Final victory | you_win |
| Final defeat | you_lose |
| Tied final result | draw |
| Meets game's perfect victory condition | perfect |
| High performance appraisal | exceeds_expectations |
| Low performance appraisal | needs_improvement |

Show combat callouts briefly with a short scale-in and fade-out. Place them away from the fighters and avoid letting them obscure the action. Use the result banners for end-of-match overlays only; you can pair a primary result with an appraisal banner beneath it. Make input hints such as "Enter • Rematch" and "P • Pause / Quit" ordinary UI text or place them in a blank plate; don't bake keybindings into art.

## Suggested screen arrangement (16:9)

- Keep existing characters, stage, camera and combat rules unchanged.
- Top left/right: portrait frame toward the outside, health bar extending toward the timer, character name in the plate, quarter diamonds adjacent to the nameplate.
- Top center: timer frame and live value; optional quarter badge below.
- Lower left/right: three-segment power meter, with the circular ultimate icon close by.
- Reserve the center for combat callouts and results. Size match-result banners to approximately 35–55% of screen width, with appraisal banners around 30–45%. Keep the bottom control hints smaller and unobtrusive.

Anchor HUD elements to viewport edges and scale from a single reference resolution (e.g. 1600×900). Avoid stretching square icons. The source cells have transparent padding to keep state variants aligned; use these dimensions consistently, and crop where your engine expects tightly packed sprites.

Suggested colors for dynamic text: off-white #EDF6FF, team teal #00E0D5, opponent orange #FF9D27, critical #FF3658, gold #FFD66A, outline #10142C. Choose a legible, bold condensed sans-serif display typeface; the original banners are rendered raster art, not an installable font.

## Technical notes

- PNG with alpha on all sprites; atlas source images and crop coordinates also supplied.
- Fixed state snapshot dimensions allow direct texture swaps for health, power and portrait cards.
- The original generative art can contain tiny glow/edge irregularities; several high-energy callouts extend close to cell edges. Keep the source atlases for art refinements, and preview at your actual HUD scale before release.
- The package is engine-agnostic. No changes have been made to the game's renderer or code and no live gameplay test has been performed.

## Rebuild

From this directory, with PowerShell and ImageMagick installed:

```powershell
./extract-assets.ps1
./build-health-states.ps1
./build-portrait-states.ps1
```

The output files are already included, so rebuilding is not necessary.
