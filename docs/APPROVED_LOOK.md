# Approved look and movement

Approved on 27 December 2026. Keep all of this in later work. `tests/test_look.gd` plays the real game and fails if any of it changes. Change the test only when the owner has agreed to the new look.

## Fighters

- Fighters are the drawings themselves (`SpriteFigure`).
- **A drawing is never bent or stretched.** It tilts as a whole from the feet. Squash stays within about 10%.
- **Size stays constant.** The head is the same size in every drawing (`RESIZE`), attackers don't step towards the camera, and the camera holds still until fighters are far apart.
- **Each fighter has a personal height** and keeps it in every pose, within 2.5%: see "One size" in [characters/README.md](characters/README.md).
- Bodies are solid: no see-through clothes left over from cutting out the background.

## Movement

| Moment | What happens |
|---|---|
| Attack | Lean back, snap forward, coloured after-image. The attacker is drawn in front, and stays there until the other one attacks |
| Heavy | Laptop wind-up, then the glowing shield on contact |
| Rising heavy | The attacker leaves the floor |
| Getting hit | White flash, lean back 3 to 12 degrees, return to guard |
| Launch, throw or K.O. | Tumble through the air, land, bounce, lie flat. Survivors crouch, then stand |
| Walk | Steps pass through the guard drawing |
| Back-dash | Its own drawing, never the forward dash |
| Victory | Winner sits with the laptop |

## Effects

- Star flash in front of both fighters, with sparks pointing the way they fly.
- Camera shake, stronger on heavy hits.
- Portraits change expression with the fight.

## Trails

**Every fighter leaves a glow in their own colour** when they dash or attack, once per move even when it hits several times, plus something of their own (the "After-image" row in [characters/README.md](characters/README.md)). No two share a colour, and it must show in front of every arena: pale gold for Morgan, because deeper gold vanished in the sunset.

## Shadows

A soft, dark plum ellipse under each fighter (`StageView.SHADOW`): two triangles, no texture and no shadow map.

- As wide as the feet in the current drawing (`SpriteFigure.FOOTPRINT`). A new drawing needs its feet measured.
- Lighter and blurrier in the air, briefly tighter and darker on landing, wide and flat under a fallen fighter.

## Screen display (HUD)

Approved on 27 December 2026. New artwork follows [HUD_ASSETS.md](HUD_ASSETS.md).

- Metal frames from the asset pack: **teal on the left, orange on the right**, whoever is fighting.
- Health and power move smoothly. A bar hides part of its picture and never squeezes it. Health drains towards the centre, with a gold trail for recent damage, and turns red at 25%.
- Diamonds show quarters won, the gold plate shows the current quarter, and the clock turns red from 5:50 PM.
- Badges: a warning sign at low health, otherwise a shield while guarding.
- Big moments use pictures, and **the office joke stays as the caption** (K.O.! with "OFFBOARDED").
- The keys at the bottom are gold caps with white words on a dark strip (`KeyHints`), between the power bars. The strip glows only after the match, when everything else is still.
- All text uses Barlow Condensed. Glows pulse slower than three times per second.

## Ultimates

Production Deployment was approved on 27 December 2026. Morgan's Quarterly Review Apocalypse (`QuarterlyReview`) was approved the same day in a simpler form; the version made from the full art pack was approved on 27 December 2026. Both play at 75% speed (`ULTIMATE_SPEED` in `match.gd`), except while the attack travels. Both build on `UltimateScene`: a change there must leave Devin's scene as it is.

- The camera pushes in on the attacker while the fight holds still. This is the one exception to the steady camera.
- **Production Deployment** (`ProductionDeployment`): a close-up of the eyes, Devin floats and types, the wave drags the fight into a broken world, everything stops at 99% while the camera leans in, then a punch forces it to 100% and the blast brings the arena back. The glitch effect appears only here: rows of the opponent slip and bands of energy run up the body. No black and magenta checkers: the owner rejected them.
- Every character's ultimate has **its own world**, so it works in any arena. The opponent is never hidden by the energy.
- Screen-wide changes stay slower than three per second, with a single soft flash at the end, because fast flashing can trigger seizures.

## Every character is one of a kind

Each fighter needs their own movement, abilities, actions, power and attitude. The rules above about size, stretching and solid bodies apply to everyone; **the movement table describes Devin only** and must not be copied to others. Morgan moves in `MorganFigure`, checked by the `_morgan` tests; approved on 27 December 2026. See [characters/README.md](characters/README.md).

## Blue and red Devin

Both versions stay. Blue is **Devin Null**; red and gold is **Night-Shift Devin**, with identical moves. `CharacterData.alternate` sets the version, and `SpriteFigure.RECOLOUR` is the only place the colours are defined. Fighter, after-image, bug and portrait must all match. Any new effect belonging to a fighter must use `SpriteFigure.paint()`.
