# Technical architecture and browser validation

## 1. Platform decisions

Checked against the Godot 4.8 documentation (its "stable" version on 2026-12-26).

| Decision | Reason |
|---|---|
| Pin Godot 4.8, standard (non-.NET) build | C# projects cannot be exported to web |
| Compatibility renderer from day one, on desktop too | It is the only renderer that works on web; using another would hide problems |
| Single-threaded web export | The default and recommended option. It needs no special server headers and works better on Safari |
| Default web audio (Sample mode) | Low latency, which punches need |
| glTF (`.glb`) for characters | Native Godot import, clean Blender export |

### What the web renderer changes

| Want | Status | Approach |
|---|---|---|
| Glow, fog, tonemapping, fullscreen shaders | Supported | Use directly. Glitch and colour-drain effects are fullscreen shaders |
| Decals | Supported, limited | Fine for cracks and stamps |
| Background blur | No depth-of-field | Pre-blur the background art |
| Particle trails | Not supported | Ribbon meshes for punch and swoosh trails |
| Many lights | 8 per mesh by default | One key light, one rim light, baked arena lighting |
| Compute shaders, volumetric fog | Not supported | Avoid |

### What web audio changes

Sample mode has no runtime audio effects: no reverb, filters or doppler, and no procedural sound. So:
- Bake reverb and distortion into sound files. A boardroom voice line is a separate file.
- Slow-motion audio is a prepared sound, not live processing.
- Music intensity changes by cross-fading matching tracks. How well they stay in sync is tested in W4.

## 2. Code structure

```
office-wars/
├── project.godot
├── docs/
├── data/                characters, attacks, matchups (.tres)
├── assets/              characters, arenas, vfx, audio, ui
├── scenes/              match.tscn, fighter_view.tscn, menus later
├── scripts/
│   ├── combat/          CombatSim, FighterState, data classes. No nodes
│   ├── view/            fighter view, camera, VFX, audio
│   └── game/            match flow, input, CPU
└── tests/               headless combat tests
```

Folders are created when they have something in them.

**Per frame**
1. `match.gd` runs in `_physics_process` at 60 Hz, gathers input and calls `CombatSim.step()`.
2. It passes the returned events to the VFX, audio and camera scripts.
3. In `_process`, views interpolate between the last two states, so motion stays smooth on 120 and 144 Hz screens.

**Animation follows combat.** The view seeks each animation to the simulation's current move frame. Hit-stop therefore freezes poses automatically, and an animation can never change when a hit lands.

**CPU opponent.** It produces the same input bits as a player, so every rule applies to it. Difficulty sets how often it guards, follows up and anti-airs, and how long it pauses between decisions. It can react to an attack the moment it starts, which a person can't, so guard chance is what keeps it beatable.

## 3. Asset pipeline

1. Concept sheet per character (image generation is fine here).
2. One stylised model on a **shared humanoid skeleton**, so common animations can be reused.
3. Rig, then animate or retarget, in Blender.
4. Export `.glb`, import, and check in the game at fighting distance.

- **Faces:** swap between drawn face textures, like expressive stickers. It is cheap, readable and funny, and needs no facial rig. Mouth flaps follow voice volume measured in advance.
- **Budget per fighter (to be tested in W3):** 15,000 triangles, 60 bones, two materials, 1024 px textures.
- **Library animations** such as Mixamo can fill in generic movement. Forum answers quoting Adobe say commercial games are allowed if raw files are not redistributed; I have not read Adobe's own terms, so confirm them before release. Keep raw files out of any public repository.
- Signature moves need custom animation. That is where the personality lives.

## 4. Browser export validation plan

Done with the first prototype, **before** any art is commissioned. Pass marks are proposed targets.

**Machines:** this PC on the NVIDIA GPU, and again on its integrated AMD graphics as a stand-in for an ordinary office laptop. Browsers: Chrome, Edge, Firefox. Safari needs a borrowed Mac.

| # | Experiment | Pass mark | If it fails |
|---|---|---|---|
| W1 | Export an empty 3D scene and open it from a real host | Runs in Chrome, Edge and Firefox with no console errors | Stop and fix before anything else |
| W2 | Film key press to on-screen reaction, desktop vs browser | Browser adds no more than 2 frames (33 ms) | Tune startup frames, revisit VSync |
| W3 | Two budget-sized skinned models, glow, 500 particles, fullscreen glitch shader | 60 fps on integrated graphics, worst 1% of frames under 25 ms | Cut glow, then particles, then polygons |
| W4 | 10 overlapping sounds, cross-faded music, first sound after a click | No audible delay, crackle or drift | Stream mode for music only |
| W5 | Heavy load, then check the simulation | Game slows evenly; same inputs give the same state hash as desktop | Limit catch-up steps |
| W6 | First-use effects during a fight | No visible hitch on the first special | Render every effect once behind the loading screen |
| W7 | Compressed download size | Prototype under 15 MB, release under 60 MB | Custom export template, stream voices per character |
| W8 | Gamepad and keyboard | All inputs register; dropped combinations are documented | Add remapping |

**Results so far (Stage 1 prototype, 2026-12-26, automated headless browsers on this PC, served locally)**

| # | Result |
|---|---|
| W1 | Chrome, Edge and Firefox run it with no console errors. Not yet tried from a real host |
| W3 | Placeholder characters in the painted arena, integrated AMD graphics: about 59 fps in Chrome, Edge and Firefox, worst 1% about 17 ms. Repeat with real models |
| W5 | Fight results are identical on desktop and all three browsers. Heavy load not yet tried |
| W7 | About 11.4 MB with gzip, including drawn Devin |
| W2, W4, W6, W8 | Need a person: input delay, sound, first-hit stutter, gamepad |

**Browser behaviour the game must handle**
- Sound and gamepads need a first interaction. A "Press any key to clock in" screen solves both.
- Fullscreen can start only from a real input event.
- Background tabs pause. The game shows a pause screen on return.
- Gamepads need HTTPS (localhost is exempt).

**Hosting:** itch.io for early sharing, since single-threaded export needs no special headers. The Godot docs say itch.io does not compress files on the fly, so measure real download size there.

## Sources

- [Godot: Exporting for the Web](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_web.html)
- [Godot: Overview of renderers](https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html)
- [Adobe community: Mixamo licensing FAQ](https://community.adobe.com/questions-696/mixamo-faq-licensing-royalties-ownership-eula-and-tos-589400)
