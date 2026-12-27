# Sounds and music

The original pack is `art_source/audio/OfficeWars_Audio_Pack.zip`, kept on the owner's computer and not in git. `art_source/tools/audio.py` turns it into the files in `assets/audio`: it evens out the announcer's loudness, trims silence and compresses the music. `StageView` in `scripts/view/stage_view.gd` plays everything.

## Every arena has its own fight music

| Arena | Track |
|---|---|
| The current dusk office (`assets/art/arena.jpg`) | `arena_corner_office.ogg`: 90 s, 128 BPM, 48 bars |

**Never reuse a fight track in another arena.** A new arena isn't finished until it has its own, named `arena_<name>.ogg`. Title, victory and defeat music are shared by all arenas.

shortcut: `StageView.MUSIC` holds one arena track because there is one arena; move it into the arena's own data when the second arena is built.

## Asking for a new arena track

- 60 to 90 seconds, instrumental, no voices, no fade-in or fade-out.
- A whole number of bars, so the end runs straight into the start. At 128 BPM, 90 seconds is exactly 48 bars.
- About -15 LUFS, 48 kHz WAV. The game plays it quieter, under the hits and the announcer.

## Announcer lines

- One WAV per line, no music or echo. Loudness is evened out by the script.
- **Name the file after the words in it, and listen before sending.** In the first pack four files held each other's lines; `audio.py` swaps them back, so don't "fix" that zip.
- The game name of a line matches its picture in `Hud.CALLOUTS`: `quarter_1`, `ko`, `you_win`.

## Planned: every character gets their own sounds

Decided by the owner on 27 December 2026, to be made later. Today all fighters share the sounds below, which stand in until then. Like movement, **one character's sounds are never reused for another**.

| Event | Shared sound now | Devin's own, for example |
|---|---|---|
| Light, heavy, jump, dash | `whoosh` | Quick cloth and key clicks |
| Hits landing | `hit_light`, `hit_heavy` | Keyboard crunch, flying keycaps |
| Throw | `grab` | |
| Special placed, triggered | `place`, `hit_heavy` | Bug chirp, error buzz |
| Ultimate: close-up and laptop | `ult_start` | Laptop snap, rising charge |
| Ultimate: wave and each hit | `ult_beam` | Data surge |
| Ultimate: stuck at 99% | `ult_stuck` | Power-down, then near silence |
| Ultimate: the punch | `hit_heavy` + `ult_start` | Laptop crunch, instant recharge |
| Ultimate: the blast | `ult_end` | Huge digital explosion |
| Hurt, K.O., victory | none, `ko` | Voice lines in `docs/characters/` |

shortcut: `StageView.SOUNDS` is one shared list; look a sound up in the character's own folder first when the first set arrives.

## Import settings

Looping tracks (title and arenas) need **Loop: on** in Godot's Import tab. Jingles need it off.

## Wanted, most useful first

1. Announcer: "Draw!" and "Ultimate ready!"
2. Devin's own sounds, starting with the ultimate (table above)
3. Voices for Devin and Morgan (section 5 of each file in `docs/characters/`)
4. A fight track for each new arena
