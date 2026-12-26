# Character asset brief (3D, set aside)

**Not in use.** Fighters are drawings: use [characters/](characters/README.md). Keep this only in case 3D is tried again.

What to hand a modeller, animator or AI tool so a character drops into the game. Start with **Morgan Gantt only**. Designs and prompts are in [characters/](characters/README.md).

## Look

- Reference: `assets/art/title.jpg`. Stylised, painterly, big hands, strong silhouette, exaggerated face.
- Realism is not the goal. The model must sit in `assets/art/arena.jpg` and read clearly at about 350 pixels tall.

## Model

| Item | Requirement |
|---|---|
| Format | One `.glb`, plus the editable source file (`.blend` or similar) |
| Pose, scale | A-pose or T-pose, height as listed per character, feet at the origin |
| Skeleton | Standard humanoid, up to about 60 bones, with fingers. The same skeleton for every character |
| Budget | About 15,000 triangles, two materials, 1024 px textures (raise only if browser tests allow) |
| Face | Eye, brow and mouth blend shapes, or separate face textures: neutral, smug, angry, hurt, shocked, triumphant, plus two personal ones per character |
| Separate parts | Tie, glasses, watch and props, so they can move or be swapped |
| Rights | Written permission for commercial use and modification |

## Animations

60 frames per second, no forward movement baked in. The game controls distance. Contact must fall on the listed frame; the rest is the animator's choice.

| Clip | Contact frame | Total frames |
|---|---|---|
| Light: Quick Ping | 4 | 15 |
| Heavy: Scope Creep Punch | 10 | 34 |
| Low | 4 | 16 |
| Rising heavy (launcher) | 6 | 37 |
| Air attack | 6 | 34 |
| Throw | 5 | 31 |
| Special: Deadline Notice | 14 (release) | 36 |

Loops and reactions: idle, walk forward, walk back, crouch, jump, dash, back dash, guard high, guard low, hurt high, hurt low, launched, knocked down, get up, K.O., intro, taunt, victory.

Anticipation and follow-through sell the hit. Light attacks have almost no wind-up, so they need one extreme pose held on contact.

## Order of work

1. Turnaround sheet (front, side, back) from the title art. Approve it before any 3D work.
2. Model only. Check it in the game before rigging.
3. Rig plus idle, walk and light attack. Check in the browser.
4. Everything else.
