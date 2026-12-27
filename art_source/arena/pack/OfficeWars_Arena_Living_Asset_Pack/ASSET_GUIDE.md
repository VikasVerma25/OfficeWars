# Per-asset integration guide

Each asset has a standalone RGBA PNG at the listed artwork path, plus an optimized **runtime/** equivalent. Source/Runtime/Display dimensions are width x height in pixels. Display dimensions refer to the original 1672 x 941 stage art. Keyframes are local transform suggestions at 30 FPS, not raster frames.

## coffee — 6 sprites

| Asset | Game layer | Source / runtime / display px | Animation components | Suggested frames (30 fps) | Playback | Trigger |
|---|---|---|---|---|---|---|
| coffee_mug | background_prop | 345×319 / 76×70 / 38×35 | Body separate from steam, splash and puddle; pivot at base. | 0 upright; 5 angle=12°; 12 angle=70°; 18 rest tipped; reset at new match. | static + one-shot tip | Desk-local heavy hit; rare gag |
| coffee_steam | prop_overlay | 230×494 / 38×82 / 19×41 | Semi-transparent curl, bottom pivot at mug opening; fade and rise. | 0 alpha=0 y=0 scale=.75; 12 alpha=.37 y=-4; 30 alpha=.2 y=-15 scale=1.1; 45 alpha=0 y=-23. | loop | Idle mug until tipped |
| coffee_puddle | floor_decal | 477×155 / 136×44 / 68×22 | Expand on floor then remain stationary; no physics effect. | 0 scale=.25 alpha=0; 8 scale=1 alpha=.8; stay until reset (or slow fade after 4 s). | one-shot then persistent | Mug spills / rare humorous heavy hit |
| coffee_splash | debris_background | 390×381 / 90×88 / 45×44 | Arc from cup; faded splash; optional rotate to hit direction. | 0 scale=.25 alpha=0; 4 scale=.8 alpha=.8; 10 scale=1.1 y=-10; 16 fade. | one-shot | Mug tip |
| executive_duck | background_prop | 323×363 / 76×85 / 38×43 | Tiny tie-wearing mascot, bounce and tilt. | 0 scaleY=1; 4 scaleY=.78; 9 y=-8 angle=-7°; 17 y=0 angle=5°; 24 rest. | static + one-shot gag | Rare combo 6+ or quarter end |
| gold_trophy | background_prop | 341×395 / 118×137 / 59×68 | Fixed award or small celebratory wiggle; separate from desk/books. | 0 angle=0°; 6 angle=-5°; 12 +4°; 20 0°; optional 1 brief glint. | static + one-shot | Quarter win or heavy desk-local hit |

## equipment — 6 sprites

| Asset | Game layer | Source / runtime / display px | Animation components | Suggested frames (30 fps) | Playback | Trigger |
|---|---|---|---|---|---|---|
| stapler | background_prop | 373×273 / 84×61 / 42×31 | Rigid small desk prop; rattle on impact. | 0 angle=0°; 4 x=3 angle=-5°; 8 x=-2 angle=4°; 15 rest. | static + one-shot | Heavy hit near desk |
| desk_phone | background_prop | 475×326 / 136×93 / 68×47 | Rattling office phone; optional gentle low-amplitude vibration. | 0 angle=0°; 3 -2°; 6 +2°; 9 -2°; 12 0°; stop. | static + one-shot | Rare quarter transition / heavy hit nearby |
| desk_fan_cage | background_prop | 414×469 / 172×195 / 86×97 | Fixed housing/stand and open guard. Draw in front of rotor. | 0 static; no movement required; optional ±1° whole-fan pivot. | static | Ambient desk prop |
| desk_fan_rotor | prop_overlay | 413×385 / 126×117 / 63×59 | Rotate on hub, draw behind transparent cage. Register with cage hub. | 0 angle=0°; 30 angle=360°; repeat linear; reduce speed as needed. | loop | Ambient once fan is visible |
| paper_stack | background_prop | 473×311 / 112×74 / 56×37 | Stable documents; spawn loose papers near stack; do not duplicate baked stack. | 0 static; 3 small upward shift; 9 rest; spawn 1–3 loose sheets. | static + one-shot | Heavy desk-local hit |
| swivel_chair | background_prop | 356×484 / 190×258 / 95×129 | Full isolated chair; translate side-to-side along edge, not arena center. | 0 x=0; 8 x=8 angle=-2°; 20 x=25; 38 x=28 angle=0°; reset at match. | static + one-shot | Strong wall impact / optional gag |

## impacts — 8 sprites

| Asset | Game layer | Source / runtime / display px | Animation components | Suggested frames (30 fps) | Playback | Trigger |
|---|---|---|---|---|---|---|
| window_crack_core | glass_decal | 373×325 / 170×148 / 85×74 | Fine transparent crack decal. Clip to glass pane; opacity avoids obscuring gameplay. | 0 scale=.3 alpha=0; 3 scale=1 alpha=.65; 10 alpha=.42; persist until round/match reset. | one-shot then persistent | Very heavy wall bounce / ultimate near pane |
| window_crack_branch | glass_decal | 385×276 / 120×86 / 60×43 | Overlay branch beside core to accumulate one extra damage stage. | 0 alpha=0; 4 alpha=.5; 12 alpha=.42; persist; never swap core geometry. | one-shot then persistent | Second extreme impact on same pane |
| glass_shard_wide | debris_background | 236×228 / 32×31 / 13×13 | Small fragment spins and fades. Use muted alpha. | 0 launch alpha=.7; 8 y=-10 angle=60°; 20 y=10 angle=190°; 32 alpha=0. | one-shot | Rare extreme wall impact, 2–3 fragments maximum |
| glass_shard_narrow | debris_background | 182×207 / 32×36 / 10×11 | Independent narrow shard. Rotate/scale copies. | 0 launch; 10 x=12 y=-7 angle=-90°; 24 y=15; 32 fade. | one-shot | Same as wide shard, alternate |
| floor_crack | floor_decal | 477×98 / 210×43 / 105×22 | Shallow dark plum crack. Align to floor perspective; keep short. | 0 scale=.35 alpha=0; 4 scale=1 alpha=.7; 12 alpha=.5; persist until round/match reset. | one-shot then persistent | Rare high-strength slam / ultimate |
| dust_puff | floor_vfx | 432×274 / 152×96 / 76×48 | Feathered warm dust curl; flip left/right or reuse scaled. | 0 scale=.35 alpha=0; 3 alpha=.58; 9 scale=1.0; 17 scale=1.3 alpha=0. | one-shot | Heavy landing or slam |
| floor_shock_ring | floor_vfx | 482×112 / 224×52 / 112×26 | Shallow oval authored in floor perspective; scale out, don't pitch twice. | 0 scale=.2 alpha=0; 3 alpha=.7; 10 scale=1.2 alpha=.4; 18 scale=1.65 alpha=0. | one-shot | Strong knockdown or ultimate floor slam |
| impact_sparks | debris_background | 301×241 / 96×77 / 48×38 | Small cluster of amber sparks, subtle at walls/desk edges. | 0 scale=.3 alpha=.8; 4 scale=1; 10 y=-6 alpha=.35; 15 fade. | one-shot | Heavy environment impact; not normal hit flash |

## paper — 6 sprites

| Asset | Game layer | Source / runtime / display px | Animation components | Suggested frames (30 fps) | Playback | Trigger |
|---|---|---|---|---|---|---|
| loose_paper | debris_background | 442×332 / 68×51 / 34×26 | Physics-like drift and tumble; use scaleX near .25 as edge-on flip. | 0 launch; 8 x=20 y=-25 angle=35°; 24 x=45 y=-8 scaleX=.35; 42 x=65 y=30 angle=170°; 55 fade. | one-shot | Heavy hit landing; periodic air draft |
| folded_paper | debris_background | 394×359 / 60×55 / 30×27 | Independent tumbling folded sheet. | 0 launch; 10 y=-24 angle=-35°; 30 y=20 angle=170°; 48 fade. | one-shot | Heavy hit; quarter transition |
| sticky_note_yellow | debris_background | 310×295 / 38×36 / 19×18 | Flutter/spin; optional fixed edge until launched. | 0 alpha=1; 8 y=-9 angle=30°; 20 x=15 y=15 scaleX=.55; 36 land; 48 fade. | one-shot | Wall bounce near whiteboard |
| sticky_note_magenta | debris_background | 317×302 / 38×36 / 19×18 | Independent flutter, alternate phase with yellow note. | 0 launch; 10 x=-12 y=-15 angle=-40°; 25 y=18; 46 fade. | one-shot | Wall bounce near whiteboard |
| paper_ball | prop_floor | 353×321 / 54×49 / 27×25 | Bounce/roll with squash at contact; also usable as static clutter. | 0 y=0; 8 y=-8; 16 y=0 scaleY=.85; 26 y=0 angle=130°; 42 stop. | one-shot or static | Hard floor impact or knockdown |
| blue_binder | background_prop | 499×278 / 140×78 / 70×39 | Wobble and slide, independent of paper stack. | 0 angle=0°; 4 -7°; 11 +4°; 18 0°; optional small slide capped at 10 px. | one-shot or static | Heavy hit near desk or left wall |

## plants — 8 sprites

| Asset | Game layer | Source / runtime / display px | Animation components | Suggested frames (30 fps) | Playback | Trigger |
|---|---|---|---|---|---|---|
| bush_core | plant_base | 427×300 / 220×155 / 110×77 | Fixed broad foliage anchor; overlay separate sprays. | 0 fixed; no animation unless whole root receives gentle hit recoil. | static | Optional modular plant root |
| palm_core | plant_base | 384×351 / 210×192 / 105×96 | Fixed upright palm stem and leaf core; overlay fronds. | 0 fixed. | static | Optional modular plant root |
| broad_spray_left | plant_leaf | 399×326 / 130×106 / 65×53 | Pivot around lower-right stem. Use on foliage core or as small tip overlay. | Ambient 0 angle=-2°; 45 +2°; 90 -2°; recoil 0 0°; 5 -9°; 14 +4°; 24 0°. | loop + one-shot recoil | Wind; heavy hit near plant |
| broad_spray_right | plant_leaf | 401×323 / 130×105 / 65×52 | Pivot around lower-left stem. | Ambient 0 +2°; 45 -2°; 90 +2°; recoil 0 0°; 5 +9°; 14 -4°; 24 0°. | loop + one-shot recoil | Wind; heavy hit near plant |
| palm_frond_left | plant_leaf | 441×333 / 144×109 / 72×54 | Root pivot lower-right; keep bending/rotation subtle. | 0 angle=-3°; 42 +3°; 84 -3°; hit 5 -10°, 14 +4°, 25 0°. | loop + one-shot recoil | Ambient air; nearest wall impact |
| palm_frond_right | plant_leaf | 442×342 / 144×111 / 72×56 | Root pivot lower-left; independent phase. | 0 angle=+3°; 42 -3°; 84 +3°; hit 5 +10°, 14 -4°, 25 0°. | loop + one-shot recoil | Ambient air; nearest wall impact |
| detached_leaf | debris_background | 255×184 / 32×23 / 14×10 | Falling leaf; slow tumble and drift. | 0 y=0 angle=0°; 12 x=10 y=-15 angle=70°; 48 x=30 y=40 angle=240°; 60 fade. | one-shot | Rare near-plant impact (max 1–2) |
| planter | plant_base | 435×266 / 270×165 / 135×83 | Fixed pot; render pot in front of foliage root. | 0 static; no global stage redesign. | static | Optional new edge prop or localized clean plate replacing existing pot |

## skyline — 6 sprites

| Asset | Game layer | Source / runtime / display px | Animation components | Suggested frames (30 fps) | Playback | Trigger |
|---|---|---|---|---|---|---|
| airliner | sky_window | 360×119 / 180×60 / 90×30 | Slow flight pan; fixed side-view sprite. | 0 off-left; 300 mid-window; 600 off-right (20 s), constant small upward drift. | repeat with randomized delay | Ambient every 45–80 s |
| distant_bird | sky_window | 217×139 / 50×32 / 25×16 | Transform-only glide with subtle vertical bob and wing-like scale variation. | 0 y=0 scaleY=1; 8 y=-2 scaleY=.88; 16 y=0 scaleY=1; repeat while moving. | repeat with randomized delay | Ambient every 18–35 s; 2–4 pooled birds |
| sunset_cloud_wisp | sky_window | 477×146 / 340×104 / 170×52 | Slow translation, low opacity. | 0 x=-15 alpha=.16; 450 x=15 alpha=.22; 900 x=45 alpha=.16; wrap offscreen. | loop | Ambient; only in exposed sky |
| tower_window_warm | skyline_light | 192×179 / 32×30 / 6×6 | Local warm window illumination; fit to existing window rectangle. | 0 alpha=0; 12 alpha=.7; 90 alpha=.7; 102 alpha=0; hold. | repeat with randomized delay | Ambient every 2–8 s per chosen window |
| tower_window_cool | skyline_light | 193×180 / 32×30 / 6×6 | Local cool window illumination. | 0 alpha=0; 12 alpha=.55; 120 alpha=.55; 132 alpha=0; hold. | repeat with randomized delay | Ambient, independent of warm windows |
| window_glint | glass_surface | 374×267 / 250×178 / 125×89 | Thin glass reflection on masked pane; low opacity. | 0 alpha=0 x=-12; 15 alpha=.18; 40 x=+12; 60 alpha=0. | repeat with randomized delay | Ambient every 12–25 s; optional quarter transition |

## Registered masks

- **masks/sky_motion_mask.png** — sky_window; 1672×941 px; 1 = allowed sky, 0 = occluded. Conservative window/sky tracing, designed for airplane, cloud and birds.
- **masks/glass_pane_mask.png** — glass_surface/glass_decal; 1672×941 px; 1 = allowed glass, 0 = frame/foreground exclusion. Conservative safe glass areas. Use for crack decals and reflection streaks.
- **masks/foliage_sway_mask.png** — backdrop_shader; 1672×941 px; continuous amplitude mask, 0 = no displacement. Approximate soft mask around existing foliage tips. Use for very subtle UV sway, inspect against original art.
