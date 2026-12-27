# Arenas

## The rule

**Nothing in an arena moves without a reason.** Every reaction needs a cause in the fight and a place that already exists in the painting. Damage stays until the match ends. Never scatter props or copy something the painting already shows.

Each arena has its own script, props and [music](AUDIO_ASSETS.md). None of the Corner Office's props belong in another arena.

Anything that stays (cracks, spills) belongs to the painting, not to the fighters' floor. The painting moves slower than the fighters when the camera follows them, so it would slide.

## Corner Office

Code: `scripts/view/corner_office.gd`. Pictures: `assets/art/corner_office`. Places are pixels in `assets/art/arena.jpg`.

| Cause | Reaction |
|---|---|
| Always | Plants sway, coffee steams, clouds drift, tower lights change. A plane or birds pass now and then: the plane behind the towers, the birds in front |
| New quarter | Light sweeps across the windows |
| Heavy hit or hard fall | The mug and duck rattle if they are close |
| Hard fall | Dust and a ring on the floor. The first one near the mug spills the coffee |
| Driven into the left wall | Plants whip, a leaf drops, notes fly off the whiteboard |
| Driven into the right wall | Plants whip, a leaf drops, papers fly off the desk |
| Ultimate | The window behind the victim cracks, more the second time. Birds take off. The floor cracks where they land |
| K.O. | The floor cracks where the loser lands |
| 5-hit combo or K.O. | The executive duck hops |

`masks.png` holds three masks for the painting: red is sky down to the exact roofs, green is glass, blue is the leaves, cut out exactly so the room behind them never bends. `behind_plants.jpg` is the painting without leaves. `art_source/tools/arena_masks.py` makes both. Repainting `arena.jpg` means tracing the roofs again in that script, redrawing the glass mask, running the script and checking every place in `corner_office.gd`.

Not used from the pack: chair, trophy, planter, plants, binder, paper stack and paper ball are already painted. The fan, phone and stapler have no free space on the desks.

## A new arena needs

1. One painting, 1672 x 941, with the wall meeting the floor 69% of the way down. Wide windows (up to 21:9) show almost all of its width, so finish it to the edges; `_fills_the_window` in `tests/test_look.gd` checks that it reaches.
2. Masks for anything that moves in it.
3. Four to six props that belong to that room, each with a cause. Fighters at the walls stand in front of x = 440 and x = 1230, so put wall reactions there.
4. Its own fight music.
