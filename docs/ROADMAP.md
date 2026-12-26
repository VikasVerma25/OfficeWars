# Roadmap, risks and first prototype

## 1. First prototype: "Deadline Duel"

**Status:** built on 2026-12-26 and passing automated tests. The "continue if" checks below need real players.

**Question it answers:** is OfficeWars fun with grey boxes? If it isn't, art won't save it.

**Included**
- One flat arena, and PM and Developer as clearly labelled block figures with moving limbs.
- Walk, jump, crouch, dash, high and low block, light, heavy, throw.
- Light → Heavy → Special combos with real frame data, hitstun, knockback and hit-stop.
- **One special each:** the PM's Deadline Notice and the Developer's Known Issue trap.
- Health bars, best of three, timer.
- One player against a CPU with three difficulty levels, plus a training dummy.
- Basic impact: flash, spark, camera kick, a few temporary sounds.
- A browser build passing W1, and measurements for W2, W4, W5 and W8.

**Not included:** meter, ultimates, parry, Stress, voices, models, cinematics.

Why these two specials: the Deadline forces the Developer to attack, and the trap punishes careless attacking. That tension is the smallest honest test of "the joke is the mechanic".

**Continue if**
- Testers ask for another round without being prompted.
- They can explain the Deadline after one match, without instructions.
- Hits feel heavy with the sound off.
- A player who loses can say why.

If not, change the combat, not the graphics.

## 2. Stages

Your six stages are kept, with three changes:
- **Frame data, hitstun and hit-stop move from Stage 2 to Stage 1.** Adding them later would mean rewriting the attacks.
- **Basic impact effects move to Stage 1,** because feel can't be judged without them.
- **One finished character comes before two in Stage 3,** to find the true cost of a character first.

| Stage | Work | Exit criteria |
|---|---|---|
| **1. Prototype** | Deadline Duel, combat tests, browser build | You can fight the CPU in a browser, and the checks above pass |
| **2. Combat engine** | Meter, upgraded specials, parry, Stress, juggling, combo escape, full PM and Developer movesets in placeholder form, stronger CPU, matchup rules | The CPU is a fair fight, and both characters win in different ways |
| **3a. One finished character** | PM: drawings, movement, faces, voice, sound. Run W3 and W6 | Looks and sounds right in the browser at 60 fps; cost is known |
| **3b. Second character** | Developer through the same pipeline | Two distinct personalities with complete movesets |
| **4. Cinematics** | Intros, ultimates, camera, music, victory scenes, first finished arena | A full match feels like a polished arcade fighter |
| **5. Content** | HR, then QA, then CEO, then Intern; arenas, character select, difficulty, arcade mode | Six characters, and no matchup outside about 40–60% win rate |
| **6. Release** | Loading, compression, settings, instructions, mobile assessment, launch | Anyone can open a link and play |

HR and QA come first in Stage 5 because they reuse statuses and counters already built. The Intern is last because the visible-random system is unique to that character.

**A good public demo is the end of Stage 4:** two characters, one arena, fully polished.

**Stage 2 so far:** power meter and both ultimates are playable. Still to do: upgraded specials, combo escape, parry, Stress, the other two specials each, and matchup rules.

### Current choice: drawn fighters

Fighters are the drawings themselves, one per pose, moved by `SpriteFigure` (leaning, squashing, tumbling, bouncing, after-images). More drawings per move make it smoother.

- `Devin_3D_gameplay_v1` was tried in the game and set aside: low texture detail, no moving face or fingers, stiff clips. The code is kept in `art_source/devin/cut/model_view/`.
- 3D is worth another try only with a hand-finished model: fingers, facial shapes, 2K or better textures and fighting-game animation.
- Night-Shift Devin (red and gold) is a permanent second version. Until Morgan has drawings, playing Devin always faces them.
- The approved look is described in [APPROVED_LOOK.md](APPROVED_LOOK.md) and protected by `tests/test_look.gd`.

## 3. Risks and experiments

| Risk | Impact | Experiment or mitigation |
|---|---|---|
| **Character art and animation is the largest cost.** Code can be written quickly; good fighting animation can't | High | Stage 3a prices one character before promising six |
| Combat feels flat | High | Prototype gate above |
| Browser input lag | High | W2 |
| Poor performance on office laptops | High | W3 on integrated graphics |
| Stalling PM is boring to fight | Medium | In the prototype, compare clearing the Deadline on hit only vs hit or block |
| Developer's special-to-special cancels create infinites | Medium | Combo limits plus a test that every route ends |
| Matchup rules make some fights unwinnable | Medium | One rule per pair, 10% damage cap, CPU-vs-CPU win rates |
| Effects hitch on first use | Medium | W6 |
| Voices: rights and consistency | Medium | Test one character with three candidate voices; keep licence records |
| Humour lands badly (POSH, layoffs) | Medium | Tone rule in the design document, plus early readers |
| Too similar to Street Fighter | Medium | Take design principles only; no copied names, poses, sounds or interface |
| **Project inside OneDrive** | Medium | Syncing can lock or duplicate files as Godot rewrites its cache. Done: moved to `C:\dev\OfficeWars` |

## 4. Assumptions to validate

1. Players accept simple inputs in place of motion commands.
2. A 240-frame (4-second) Deadline creates pressure rather than annoyance.
3. Single-threaded web export holds 60 fps with two skinned characters.
4. Each character can have their own movement without the code growing out of hand.
5. Face textures are expressive enough for close-up cinematics.
6. International players understand POSH (India's workplace-harassment law). The name may need a short on-screen expansion or a regional alternative.
7. AI-generated drawings stay consistent enough across six characters. See [characters/](characters/README.md).

## 5. Setup

Godot 4.8 and its single-threaded web templates are installed, and the project lives in `C:\dev\OfficeWars`.
