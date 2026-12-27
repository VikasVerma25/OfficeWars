# HUD artwork

The current pack is `assets/art/OfficeWars_HUD_Asset_Pack`. Code: `scripts/view/hud.gd`. The approved result is described in [APPROVED_LOOK.md](APPROVED_LOOK.md).

## What new content needs

| Adding | HUD needs |
|---|---|
| A fighter | `assets/characters/<id>/face_neutral.png`, 160 x 160. Also `angry`, `hurt`, `shocked`, `smug` and `triumphant`, or the portrait never reacts. An entry in `ENDINGS` in `match.gd`. A name that fits the plate |
| A fighter on the first screen | `assets/art/select/<id>.png`: 836 x 520, transparent, waist up, **looking right**, the hand or prop nearest the rival within 700 px of the left edge. Then an entry in `ROSTER` in `match.gd` and in `LOOKS` in `fighter_select.gd` (job, and where the face is). Their card unlocks by itself |
| A fighter in the pause menu | Their moves and combos in `MOVES` in `pause_menu.gd`. The tests play every one |
| An arena | Nothing on screen, but its own fight music: see [AUDIO_ASSETS.md](AUDIO_ASSETS.md) |
| A callout | One picture, one line in `Hud.CALLOUTS`, then pass its name to `announce()` |

## Rules for new pictures

- PNG with real transparency, no background and no characters.
- Same sizes as the pack: callouts about 620 x 320, results 768 x 330, icons 362 x 362, bars 887 wide.
- Same style: dark indigo metal, teal left, orange right, gold for victory, red for danger.
- Player 2's frames mirror player 1's exactly.
- No key names, numbers or fighter names in the picture. The game writes those.
- Bars come as an empty frame plus a full fill. The game hides part of the fill, so no 25% or 50% versions are needed.
- Finished pictures go in `sprites/`, not `atlases/`, which the game ignores.
- Large pictures sit in the middle, above the fighters' heads or between them.

## Import settings

In Godot's Import tab set **Compress > Mode: Lossy, 0.85** and **Mipmaps > Generate: on**. Without the first the browser download doubles; without the second the edges look jagged. Put an empty `.gdignore` file in any folder the game doesn't use, so it isn't exported.

## Loading page

`web/shell.html` shows a clock that runs from 9:00 AM to 5:00 PM as the game downloads. The clock is `web/loading_clock.webp`; the page draws the hands and prints the time on the card. Players wait for these pictures too, so keep them small: WebP, under 150 KB each, in `web/`.

## Wanted, most useful first

1. Deadline Missed, Delivered on Time, Meeting Declined, and one for each ultimate's ending
2. A first-screen picture for each new fighter: see the table above
3. One emblem per fighter to replace the shared ultimate symbol
4. A thumbnail for each new arena

## First screen

`scripts/view/fighter_select.gd` follows the owner's picture `art_source/menu/fighter_select.png` and uses its pixels, 1672 x 941. `art_source/tools/fighter_select.py` cuts the fighters, the VS and the locked cards out of it. Frames, plates, buttons and writing are drawn by the game, so they fit any name.

## Pause menu

`scripts/view/pause_menu.gd` follows `art_source/menu/pause.png` in the same way; `art_source/tools/pause_menu.py` cuts out the title and the icons. Both screens draw with `menu_screen.gd`. A changed control must be changed there too.

## Screen shapes

The HUD keeps its 1280 x 720 layout in the middle of a wider window. Pictures that cover the whole screen are widened to the edges by `Hud.fit()`: up to 1728 x 720, so keep anything important in the middle.
