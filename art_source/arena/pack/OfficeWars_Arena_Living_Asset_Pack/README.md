# OfficeWars — Living Corner Office Arena

An original modular art kit for the existing golden-hour arena. It keeps the painted `arena.jpg`, fighters, HUD, camera, combat rules and perspective intact. All artwork is delivered as individual alpha PNGs. The large source imagery was only used as a style/placement reference; no alternative arena is included.

## Deliverables

- **40 independent RGBA artwork sprites** in `sprites/`, divided into skyline (6), plants (8), paper/debris (6), coffee/corporate gags (6), equipment (6), and environmental impact (8).
- Identical downscaled, web-optimized versions in `runtime/` (same normalized pivots). Prefer these in the game and keep the full-resolution art for future refinement.
- **3 individually usable 1672×941 alpha masks** in `masks/`, authored for the exact reference `C:\dev\OfficeWars\assets\art\arena.jpg`.
- `asset-manifest.json` — the integration data for every sprite: filenames, game layer, original/runtime texture dimensions, recommended display dimensions, normalized pivot, animation components, suggested 30 FPS keyframes, playback, trigger.
- `ASSET_GUIDE.md` — the same asset-level information in a readable table.
- `placements.json` — starter positions and path suggestions in reference-art pixels.
- `asset-preview.jpg` — labeled visual catalog, only for browsing, **not a game texture**.

## Integration priority

Implement these in small steps, rather than adding all 40 assets to one game scene:

1. **Always-on subtle ambience:** a rare plane crossing, 1–3 distant birds, isolated building windows turning on/off, gently swaying plants, steam over a mug, optional fan rotor.
2. **Reactive environment:** papers, sticky notes, leaves and little desk props react to sufficiently strong nearby hits. On a hard landing or slam, add a brief dust puff and small ground shockwave.
3. **Escalating damage:** persistent restrained glass crack decals, one additional branch on repeated severe impacts, and rare floor cracks. Clear them at the chosen round or match reset. A broken visual does not create a collision or damage mechanic.
4. **Corporate humor:** executive duck bouncing on a high combo, coffee mug tipping with a splash and floor puddle, telephone vibrating, trophy wiggling, a chair rolling slightly away from the action. Keep these rare so they feel like rewards, not distractions.

## Godot integration notes for the current project

The inspected renderer uses a single 1672×941 image on a 3D quad, with `BACKDROP_WIDTH = 17.0`, attached to the camera-parallax motion in `scripts/view/stage_view.gd`. The arena art, skyline, architectural mullions, plants and existing furniture are all **baked into that texture**. The new assets are overlays, not a fully separated 3D stage. This is why masks and careful placements matter.

### Coordinate mapping

Reference art coordinates start at the top-left (1672×941); X increases right, Y increases down. The placement JSON is independent of the cropped viewport. For a flat front-facing overlay parented to the existing `_backdrop` quad (positive local Z toward camera):

```gdscript
const ART_SIZE := Vector2(1672.0, 941.0)
const ART_TO_WORLD := 17.0 / 1672.0
func art_to_backdrop_local(p: Vector2, z := 0.015) -> Vector3:
    return Vector3(
        (p.x - ART_SIZE.x * 0.5) * ART_TO_WORLD,
        (ART_SIZE.y * 0.5 - p.y) * ART_TO_WORLD,
        z
    )
```

Use the manifest's recommended on-art width to scale the texture; preserve its aspect ratio. Set the node offset/pivot according to `pivot_normalized` (top-left = 0,0). If using `Sprite3D`, size it using pixel size = display_width_px * ART_TO_WORLD / actual_texture_width_px. Parent all art-registered ambience to the moving backdrop so it shares parallax. Use regular game/world coordinates for floor effects emitted at the fighters' actual feet. The snippet is illustrative and has not been installed or tested in the game.

### Layering and masks

| Order | Layer | Purpose |
|---|---|---|
| 0 | Existing backdrop | Keep the original arena and its dusk/corruption shader. |
| 1 | sky_window | Aircraft, bird, cloud. Clip their alpha to the **sky motion mask**. Use low saturation/opacity and let the aircraft vanish behind mullions and skyline. |
| 2 | skyline_light | Tiny distant warm/cool window rectangles, aligned to unused existing lit-window coordinates; do not overlay whole buildings. |
| 3 | glass_surface / glass_decal | Short glints and crack decal layers, clipped to the **glass pane mask**, not over foreground columns/furniture. |
| 4 | plant_base / plant_leaf / background_prop / prop_overlay | Foliage and small movable props. Use the **foliage sway mask** on existing art for the most economical plant animation. Fan rotor should draw behind the cage, steam above the mug. |
| 5 | floor_decal / floor_vfx / debris_background / prop_floor | Small reactions at floor level or near the relevant desk/wall, never on top of HUD. |
| 6 | Existing fighters and combat FX | Preserve their silhouette, hit readability, and visual priority. |
| 7 | Existing HUD | Keep all stage artwork below the interface. |

For glass or skyline masking, sample the mask alpha at **backdrop-space UV**, not the individual sprite UV. The masks encode alpha=1 where visible and alpha=0 where occluded. The masks are conservative, manually registered approximations to the supplied backdrop instead of a source-layer reconstruction. Tune the shapes or placement to suit actual camera movement. For the plant mask, alpha is a soft amplitude, not an occlusion stencil.

The easiest way to animate foliage already baked into the background is to add a very small horizontal UV sway to the existing backdrop shader only where `foliage_sway_mask.png` has nonzero alpha. Start with 1–2 source pixels and a 2.5–4 s period; avoid warping the window frame or pots. Temporarily increase to 3–4 pixels for a short hit recoil. The additional broad sprays and palm fronds are modular overlays (pivot near their stem) or replacement plant components for a future local clean plate. Do not animate a whole new opaque plant on top of an unchanged baked plant: it will leave a duplicate silhouette.

### Suggested event hooks

The current match controller already has useful presentation events in `scripts/game/match.gd`: `hit` with `e.heavy` and `e.pos`, `land`, `ultimate_end`, `round_end`, `match_end`. Use these from the presentation layer, without changing combat determinism.

- For normal hits: no environmental effect. For a heavy hit near a side prop (or `abs(x)` near the stage wall, current simulation wall is 6000 in integer units), request 1–3 paper/sticky note particles, optional plant recoil, and at most one short prop rattle. Convert `e.pos` from integer units to world units as the existing spark method does.
- For `land`: make ordinary jump landings subtle or skip them. When the previous state was launched/knockdown or the impact is otherwise severe, trigger dust/shock ring behind the fighter.
- For strong wall / ultimate impacts: add one window crack decal only if the selected glass pane has space. The second severe impact on the same pane can overlay the branch. Use 2–3 tiny glass fragments at most; the branch and core remain separate.
- For `round_end`: optional mascot or trophy wiggle, then reset short-lived effects and decide which damage decals persist until match reset.
- Use cosmetic timers/randomness outside `CombatSim`; pause them with the presentation pause. Do not add collision shapes, affect hitboxes, or modify gameplay because of decorative props.

### Animation recipes (no costly frame sequences)

The textures are **single reusable source components**. The animation metadata supplies suggested keyframes at 30 FPS; animate translation, rotation, opacity, and scale through `Tween` or `AnimationPlayer`. Reusing the exact same texture avoids geometry drift from independently generated animation frames. The plant stems, fan, steam, coffee splash/puddle, and damage stages are separate files specifically for layering.

- **Desk fan:** use the cage manifest pivot as the fan hub. Put the rotor behind the cage at the same hub. At ~86 px cage width use ~63 px rotor width, tune the hub alignment by a pixel if needed, and rotate the rotor linearly one revolution per second. The guard has transparent gaps. Use the hub as the alignment point, not the bottom of the cage; the cage/stand does not spin.
- **Plant:** place the left/right spray stem pivots at the desired attachment point. Wind is a slow oscillation of 2–3 degrees, with independent phases. On heavy impact near that plant, trigger a single spring-back motion of ±7–10 degrees. Keep underlying plant still or apply the very small masked sway.
- **Coffee:** mug, steam, splash and puddle are four separate sprites. Start steam opacity low and loop a rise/fade. On rare spill, stop steam, tip mug, briefly spawn splash, expand the floor puddle; then the puddle stays faint until reset.
- **Paper:** reuse the same loose/folded pages with tiny angle/scale variations. Animate `scale.x` during a tumble to suggest edge-on perspective. Use low counts and short lifetimes.
- **Damage:** use core then separate branch, avoiding geometry jumps; scale-in in a few frames, fade to a lower stationary opacity. Decals are cosmetic only and can be cleared between rounds.

## Performance and readability

- Prefer `runtime/` PNGs; the full-resolution alternatives are for editing or close-ups. Runtime copies use roughly twice the intended display width, never above 384 px. They preserve proportion and alpha.
- Reference display sizes are suggestions in 1672×941 backdrop pixels (world-scale equivalent for floor effects), **not a demand to stretch to these sizes**. For example, use an airliner at ~50–90 px width and birds at ~15–25 px, not fighter scale.
- Start with fewer than 10–12 visible ambient components excluding fixed backdrop, and a pool of ~8 short-lived environmental particles. Pool nodes and share loaded textures; no extra physics bodies, shadowmaps, or particles that collide with fighters.
- Draw sky and background overlays unshaded; if necessary apply the existing backdrop tint so they do not stand out during ultimate mood changes. Keep glare/window lights muted and avoid rapid flashes.
- A high-resolution PNG with alpha is not inherently a performance problem, but many large alpha-blended quads may be. Keep sprite bounds tight, limit overdraw, and avoid full-screen translucent objects.
- Optional higher-quality props are supplied to support choice, not to overcrowd the stage. Add them to unused desk/cabinet edge areas or a properly cleaned-up localized prop site. The middle fighting lane stays clear.

### Reset policy

On round start: stop temporary tweens, clear dust/debris/papers, restore prop poses and optionally clear small cracks. On match start: clear all persistent cracks/puddles and reset ambient timers. Objects should never be permanently destroyed in the simulation.

## Notes and limitations

- Original generated artwork was extracted into separate transparent PNGs; source extraction sheets are intentionally **not** included as game assets. The preview catalog is browsing-only.
- The animation frame numbers are **recommended transform keyframes**, not pre-rendered PNG animation sequences. Actual animated components are separate sprites, so they remain geometrically consistent.
- Minor generated-art edge and material differences can remain, especially compared to props painted directly into the background. Use the optimized runtime size and inspect in-game.
- Masks were aligned to the current 1672×941 source image; any cropping/replacement of that source requires updating their registration.
- This is a game-engine-ready **art and integration package**, not a committed Godot implementation. No files under `C:\dev\OfficeWars` were modified and no in-game rendering/performance test has been run.
