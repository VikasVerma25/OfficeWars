# Combat architecture and data model

## 1. The main decision

**Combat is a pure simulation. Everything you see and hear is a reaction to it.**

```
keyboard / pad / CPU / replay
            │  input bits, one per player per frame
            ▼
      CombatSim.step()        integers only, no nodes, no engine physics
            │
            ├── state   → fighter poses, HUD
            └── events  → VFX, audio, camera, moods, voice
```

- 60 fixed steps per second.
- Positions are integers in millimetres, and velocities are millimetres per frame. This avoids floating-point drift.
- Any chance (the Intern's task list) comes from one random generator seeded at match start and stored in the state.
- View code never writes to the simulation.

What this gives us: reproducible combos, automated combat tests without graphics, and bug reports as input recordings.

We don't use Godot's `CharacterBody3D` or `Area3D` for fighting. Hit checks are a handful of rectangle overlaps. Engine physics is allowed for decoration, such as flying staplers.

## 2. One simulation step

1. Record inputs into each player's buffer. Presses stay valid for 8 frames.
2. If hit-stop or a cinematic is active, count it down and stop here. Buffering still happened, so cancels feel generous.
3. Choose state changes: finish, cancel or start an action.
4. Apply movement and gravity.
5. Separate overlapping bodies and clamp to the arena and maximum fighter distance.
6. Advance projectiles and traps.
7. Collect **all** contacts for both players.
8. Apply them together, so simultaneous hits trade and player 1 gets no hidden advantage. Two simultaneous throws break each other.
9. Tick statuses, Stress and meter.
10. Check for K.O. or time out.

## 3. Fighter states

| State | Can act? | Leaves when |
|---|---|---|
| IDLE, WALK, CROUCH | Yes | Any input |
| PREJUMP (4 frames) | No | Timer ends; cannot be thrown |
| AIRBORNE | Air attacks | Lands |
| DASH | No | Timer ends |
| ATTACK | Cancels only | Move ends |
| BLOCK | Yes | No longer holding away, or no attack nearby |
| BLOCKSTUN, HITSTUN | No | Timer ends |
| LAUNCHED | No | Lands, then KNOCKDOWN |
| KNOCKDOWN | No | Timer ends; invulnerable while rising |
| THROWN, STUNNED | No | Script or timer ends |
| KO | No | Round resets |

It is one `enum` and one `match` statement. Burnout, Developer crash and meeting-chair are all STUNNED with different data, not new states.

## 4. Frame rules

- **Startup** is the number of frames before the first active frame.
- Advantage when hitting on the first active frame = `stun + 1 - active - recovery`.

Starting values, with 1000 health:

| Move | Startup | Active | Recovery | Damage | Hitstun | Blockstun | On hit | On block | Hit-stop |
|---|---|---|---|---|---|---|---|---|---|
| Light | 4 | 3 | 8 | 40 | 14 | 10 | +4 | 0 | 6 |
| Heavy | 10 | 4 | 20 | 90 | 24 | 15 | +1 | -8 | 11 |
| Throw | 5 | 2 | 24 | 110 | knockdown | n/a | n/a | n/a | 8 |

So a blocked Light is neutral, and a blocked Heavy can be punished with a Light. A throw can be broken by pressing throw within 8 frames.

**Cancels.** Each move lists what it may cancel into, and on which frames. A cancel needs contact (hit or block), so missed attacks stay punishable.

**Combo limits**
- Damage per successive hit: 100%, 90%, 80% and so on, with a floor of 30%.
- Each launch spends juggle points. At zero, further hits pass through until landing.
- Hitstun shrinks by 1 frame per hit after the sixth.

**Power meter (built).** Three bars of 1000, kept between rounds. The attacker gains 2 per point of damage dealt, the victim 1 per point taken, and both gain 40 on a block. Only the ultimate spends it so far.

**Ultimates.** `AttackData` adds `title`, `cost`, `freeze`, `cinematic` and `beats` (frame, damage). Starting one spends the meter, holds the fight still for `freeze` frames, and makes the user invulnerable until the active frames end. It can be blocked or dodged. Beats never knock out; only the final blow can. A heavy cancels into it. On contact the simulation enters a CINEMATIC of fixed length. Damage lands on authored frames, and the view plays the matching sequence. Skipping the visuals never changes the outcome.

## 5. Data model

Godot `Resource` files (`.tres`), not YAML or JSON. Godot loads them natively, types are checked, and you can tune them in the Inspector. YAML would need a parser.

The classes in `scripts/combat/` are the reference:

| Class | Holds |
|---|---|
| `CharacterData` | Health, movement, hurtboxes, and attacks by slot: `light`, `heavy`, `low`, `rising`, `air`, `throw`, `special`, and optionally `special_forward` and `special_down` (without them, every direction gives `special`) |
| `AttackData` | Startup, active, recovery, hitbox, lunge, cancel list, `rehit` for moves that strike several times, and a hit and/or a projectile |
| `HitData` | Height, damage, stun, hit-stop, knockback, launch, status applied, and `hurry`: frames taken off a countdown the victim already carries. Shared by strikes, throws, projectiles and expiring statuses |
| `ProjectileData` | Box, speed, arming time, lifetime, hit. A trap is a projectile with no speed. `count` and `spacing` place several at once |
| `StatusData` | Duration, whether landing a hit clears it, and the hit delivered on expiry |

Matchup rows and general effect operations are added in Stage 2, when a move first needs them.

Views look up poses, sounds and projectile pictures by id. A missing one logs an error, and a missing projectile picture also shows as bright magenta, so nothing is silently substituted.

### Example: the Deadline needs no special code

| Data | Value |
|---|---|
| `deadline_notice` | Spawns the `sticky_note` projectile |
| `sticky_note` hit | `APPLY_STATUS deadline` |
| `deadline` status | 240 frames, one stack, cleared when the holder lands a hit, 120 damage on expiry |
| `hurry` on every PM attack | A clean hit takes 10 to 60 frames off the countdown. At zero it goes off |
| PM vs Developer row (Stage 2) | Adds a longer stun when it expires |

If a signature mechanic fits badly as data (HR reading move history is a likely case), it gets a small named function rather than a scripting language hidden inside data.

## 6. Tests

A headless Godot script feeds recorded inputs to `CombatSim` and asserts:

- The same inputs twice give an identical state hash.
- Mirrored inputs give mirrored results (no player 1 advantage).
- Hit and block advantage match the table above.
- No attack has invalid data, such as an unknown cancel.
- Random attack mashing, midscreen and cornered, never produces an endless combo.

`tests/test_cpu.gd` plays CPU-vs-CPU matches: they must finish, higher difficulty must win, and neither character may dominate.

## 7. Decisions deliberately left out

- **Online rollback.** The deterministic design keeps it possible, but nothing is built for it now.
- **Per-limb hurtboxes.** Standing, crouching and per-move boxes are enough to start.
- **Entity-component framework, event bus, plugin system.** Two fighters and a few projectiles don't need them.
