# Character pack

Everything needed to generate each fighter: nature, body language, moves, expressions, and ready-to-paste prompts for images and voices.

| Fighter | Role | Plays as | Height | Main colours |
|---|---|---|---|---|
| [Morgan Gantt](morgan.md) | Project Manager | Pressure with countdowns | 1.80 m | cream #F1EDE4, burgundy #A3202E |
| [Devin Null](devin.md) | Software Developer | Traps and risky combos | 1.72 m | navy-violet #3D336B, teal #26D9C7 |
| [Polly Cee](polly.md) | HR Manager | Defence and punishment | 1.78 m | royal blue #24408E, ivory #F4EFE6 |
| [Regina Ression](regina.md) | QA Tester | Counters and precision | 1.68 m | forest green #2F6B4F, mustard #D8A62B |
| [Rex Structure](rex.md) | CEO | Slow, armoured, huge damage | 2.05 m | charcoal #24242B, gold #E8B23A |
| [Toby Hired](toby.md) | Intern | Fast, visible randomness | 1.70 m | orange #FF7A2F, sky blue #8CC8F0 |

## Every character is one of a kind

Nobody may be a repaint of somebody else. Each fighter needs their own stance, walk, dash, reaction, fall, way of getting up, power, ultimate and attitude. The test: **you should recognise them from a black silhouette, and from how they move with the sound off.** (Night-Shift Devin is the one deliberate exception: a second version of the same person.)

| | Morgan | Devin | Polly | Regina | Rex | Toby |
|---|---|---|---|---|---|---|
| **Walk** | Even heel-to-toe strides, no bob | Low prowl, stepping through the guard | Glides at one speed | Uneven: creeps, stops, creeps | Heavy sway, the floor shakes with each step | Trips every few steps and recovers |
| **Dash / back-dash** | Glides without moving the legs / one polite step with a raised finger | Diving lunge / tucked hop | Ushering slide / side-step that lets the attack pass | Instant lunge / hop while taking notes | Shoulder charge / smug lean back | Stumbling sprint / panicked backpedal |
| **Getting hit** | Leans only 3 to 6 degrees and snaps back upright, where Devin whips back | Whips far backwards | Turns the cheek, barely moves | Small sharp recoil, eyes never leave the opponent | Light hits don't move him at all | Spins right round |
| **Fall** | Stiff as a plank, one heavy thud, no bounce, papers settle afterwards | Tumbles, bounces, lands face down on the laptop | Slow graceful faint | Spins sideways | Topples like a tree, the whole screen shakes | Cartwheels and bounces twice |
| **Getting up** | Straightens the tie first | One hand on the floor, springs up | Rises like a lift, already composed | Puts her glasses on, then stands | Slow, but can't be stopped | Kips up by accident |
| **After-image** | Gold glow one step behind, with torn-off calendar pages | Teal glow, or red for Night-Shift Devin | Royal blue glow, drawn out like a ribbon | Green glow with a scan line | Black glow that breaks into marble shards | Orange glow with coffee drops |
| **Impact** | Gold clock-face burst | White and gold star, flying keycaps | Gold wax seal stamp | Small precise target ring | Shower of gold coins | Coffee splash |
| **Power** | The deadline countdown: every move should threaten or shorten it | Bugs on the floor and a deployment that stalls at 99% | Punishes repetition: the more a move is used, the more she has on file | Files moves she has seen; filed moves are weaker against her | Spends and steals power bars like money | A visible list of random tasks |
| **Attitude** | Smiles wider as health drops | Tired until it gets dangerous, then delighted | Politer the angrier she gets | More delighted the more goes wrong | Laughs at damage until he is losing | Happier the worse it goes |

## One size

**A fighter is the same size in every drawing, whatever they are doing.** Each has a personal height, which also decides how tall they look beside the others: 260 canvas pixels for every metre.

| Fighter | Height | On the canvas, sole to hair, standing up |
|---|---|---|
| Morgan Gantt | 1.80 m | 468 px |
| Devin Null | 1.72 m | 447 px |
| Polly Cee | 1.78 m | 463 px |
| Regina Ression | 1.68 m | 437 px |
| Rex Structure | 2.05 m | 533 px |
| Toby Hired | 1.70 m | 442 px |

Devin is approved as drawn: 458 px, because of the bun.

**In every image prompt**, for every fighter: one file per pose, 1600 x 1600, standing height exactly 1120 px from soles to hair, soles on y = 1500, hips on x = 800. The fighter's own height comes from the game, so a tall fighter is not drawn larger. The same rule goes into every ultimate pack: see `art_source/morgan/ULTIMATE_PACK_PROMPT.md`.

- Measure **every drawing on its own**, never one for the whole sheet: drawings on one sheet differed by up to 35%.
- Standing: from the soles to the top of the hair, ignoring raised hands. Lying down: along the floor. Both stay within 2.5% of the personal height, and within 1% when two drawings swap while standing still.
- Bent, kneeling or in the air: compare the head with the head in the guard.
- Corrections go in the fighter's tool (`FIT` in `art_source/tools/morgan.py`), and a test in `tests/test_look.gd` measures the finished pictures.

## Order of work

Devin and Morgan are in the game and approved. **Polly is next.**

1. **Master figure (4.1).** Regenerate until the face, outfit and hands are right.
2. **`move`, `react`, `strikes_1` and `strikes_2`** (4.2). With these four I can put the fighter in the game.
3. **`specials`, `ultimate`, `effects` and `story`** (4.2).
4. **Expression sheet (4.3).** These become the live portraits.
5. **Voice (section 5).** Any time.

Put everything in `art_source/<name>/`, for example `art_source/polly/polly_move.zip`.

## What we learned from Devin

Each of these went wrong once, and the prompts now ask for it. Check every sheet before you accept it.

| Check | Because |
|---|---|
| **The head and body are the same size in every drawing.** Lay the standing poses over each other: soles, hips and hair line up | Devin grew and shrank between moves, some of Morgan's drawings were 35% too big, and even 3.4% was visible in a pose Morgan holds while standing still |
| **Real transparency** for poses; for faces, effects and the master a flat background in a colour the clothes don't have, never dark, no gradient | Devin's black T-shirt vanished with the dark background |
| **No glow or energy on the body.** Effects go on their own sheet | Glow is cut out as half see-through and can't be moved separately |
| **At the moment of contact, the fist or foot is furthest right** and the eyes look at it | Devin's heavy attack faced away from the opponent |
| **Wind-up, contact and follow-through** for each attack | One drawing per move makes the motion snap |
| **Falling and lying: head left, feet right** | Fighters fall away from the opponent; the other way round flips mid-fall |
| **Same eye colour, earrings and wristbands** as the master | Devin's eyes were brown on one sheet and teal on another |
| **No brand marks.** Plain laptops, watches and cups | An Apple logo had to be painted out |
| Five fingers per hand, both feet visible, no writing | The game adds all text itself |

## Tips

- Always attach the master image. Text alone gives a different person each time.
- If one drawing is wrong, attach the sheet and ask to change that drawing only.
- If a tool can't manage 8 or 9 good drawings at once, ask for two or three files at a time, always with the master and the first finished pose attached. That pose is the ruler for size.
- If a tool can't make transparent files, ask for the plain background colour of the master instead. Keep one pose per file and the same measurements.
- Don't add "Street Fighter" or an artist's name to a prompt. It pulls the design towards someone else's characters.
- Use a plan that allows commercial use, and keep a note of the tool, plan and date for each file.
