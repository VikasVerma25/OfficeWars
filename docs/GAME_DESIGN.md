# OfficeWars: Game Design Document

> The office is peaceful until someone schedules a meeting.

Status: proposal. Every number is a starting value for playtesting. Items marked **[new]** are my additions to the brief.

## 1. The game

A side-view 1v1 fighter with drawn characters. It aims for the weight, readability and drama of Street Fighter IV, with original characters, moves and presentation.

**Pillars, in priority order**

1. **It feels good to hit someone.** Fast response, heavy impact, clear consequences.
2. **The joke is the mechanic.** A deadline is a real countdown on your opponent, not a fireball with a paper texture.
3. **Every matchup tells a story.** PM vs Developer plays differently from HR vs Developer because of written rules, not hidden dice.
4. **Readable chaos.** Effects never hide whose turn it is or what is about to hit.

**Test for every new move:** remove the office theme. If the move still makes complete sense, redesign it.

## 2. Match flow

| Moment | Office version |
|---|---|
| Rounds | Best of three: "Q1", "Q2", "Q3 – FINAL QUARTER" |
| Timer **[new]** | Wall clock running from 5:00 PM to 6:00 PM in 60 seconds. Time out: "END OF BUSINESS DAY", higher health wins |
| Announcer **[new]** | A relentlessly cheerful conferencing-software voice: "Your opponent has joined the meeting." "You are on mute." |
| K.O. | "OFFBOARDED" |
| Perfect round | "EXCEEDS EXPECTATIONS" |
| Win by a sliver | "MEETS EXPECTATIONS" |
| Results screen | A performance review with real match stats: hits, parries, longest combo, deadlines missed |

Sequence: intros (skippable) → matchup banter → round → K.O. slow motion → next round → victory celebration → review.

## 3. Controls

Single player against the CPU. Based on the OfficeWarsDummy project.

| Input | Action |
|---|---|
| A / D or left / right | Walk |
| W or up | Jump (neutral, forward, back) |
| S or down | Crouch |
| Hold away from the opponent | Guard. Add down against low attacks. With no attack nearby you walk back |
| Double-tap a direction, or Shift | Dash. Back dashes are briefly invulnerable |
| J or Z | Light. Chains up to three times |
| K or X | Heavy. With down it launches |
| L or C | Special. Direction + special gives the other two from Stage 2 |
| J + K | Throw |
| U or V | Ultimate, when all three power bars are full |
| P or Esc, M | Pause and controls, mute |

No quarter-circle motions: depth comes from timing, spacing and character mechanics.

## 4. Universal mechanics

**Core triangle:** strikes beat throws, throws beat block, block beats strikes. Jumps avoid throws, and anti-air heavies beat jumps.

| Mechanic | Rule | Purpose |
|---|---|---|
| Block | Standing block stops mid and overhead. Crouch block stops mid and low | High/low guessing |
| Parry, **"Per My Last Email"** [new name] | Start holding away within 5 frames before impact. No damage, and the attacker is left open. Re-pressing within 20 frames gives a normal block only | Rewards reads, prevents mashing |
| **Stress → Burnout** [new] | Blocking raises Stress; it falls when you stop blocking. At 100 you are stunned for 60 frames, the screen loses colour, and Stress resets | Stops turtling |
| **Escalation meter** | Three bars, gained by dealing, taking and blocking hits | Comeback and drama |
| **High Priority!** special [new] | One bar upgrades a special | Everyday use for meter |
| **Out of Office** [new] | Two bars: burst out of a combo. Once per round | Combo escape |
| Ultimate | Three bars | Match-deciding spectacle |
| Combos | Light → Heavy → Special → Ultimate through cancel windows | Simple to learn, varied by character |
| Combo limits | Falling damage per hit plus a juggle limit | No infinites |

The meter forces a choice: upgraded specials now, an escape held in reserve, or the ultimate.

## 5. Characters

Each has one **signature mechanic**, which defines how they play and how opponents must respond. Full profiles, all move names and generation prompts are in [characters/](characters/README.md).

### 5.1 Project Manager, Morgan Gantt: The Deadline Overlord
*Control, pressure, medium speed. Perfect posture, smartwatch, terrifying calm.*

**Signature: Deadlines.** Specials pin a visible countdown on the opponent. They clear it by landing a clean hit on the PM. If it reaches zero, it explodes. The PM wants to stall, so the opponent must attack into a prepared PM.

| Move | Effect |
|---|---|
| Light: Quick Ping | Watch-hand jab |
| Heavy: Scope Creep Punch | Not built yet: each use in the same combo adds one more hit and longer recovery |
| L: Deadline Notice | Flying sticky note that attaches a countdown |
| Forward + L: Deadline Barrage | Five-hit rush. If a deadline is active, each hit takes time off it |
| Down + L: Meeting Overload | Three floating invites block space. Touching one stuns you for a moment (a tiny chair needs a drawing) |
| Ultimate: **Quarterly Review Apocalypse** | The arena becomes a colossal boardroom. A bar chart bursts through the floor and the final red arrow points down, through the opponent. Active deadlines all detonate |

- Intro: checks watch. "You're already late."
- Victory: opens a new sprint. The loser is assigned every ticket.
- Expressions: polite smile, tighter smile, eye twitch, full volcanic rage.

### 5.2 Software Developer, Devin Null: The Production Wizard
*Traps, technical, high combo ceiling. Hoodie, headphones, 147 notifications.*

**Signature: Technical Debt.** Any special can be cancelled into another special, which no one else can do. Each such shortcut adds Debt. At maximum, the Developer crashes: a blue-screen stun. Neutral play pays it down slowly; parries pay it down quickly.

| Move | Effect |
|---|---|
| Light: Keyboard Smash | Keycaps fly on hit |
| Heavy: Laptop Slam | Overhead |
| L: Known Issue | Places a visible bug on the floor that launches an opponent who steps on it |
| Forward + L: Infinite Loop | On hit, the opponent repeats their own last move twice, harmlessly and wide open |
| Down + L: Production Hotfix | Counter stance. Absorbs a strike and reverses it through a screen glitch |
| Ultimate: **Production Deployment** | Furious typing, a progress bar sticks at 99%, then an energy wave throws the opponent through a corrupted, untextured world. High Debt means more damage, but the Developer then crashes too |

- Intro: opens laptop, sees 147 notifications, closes laptop.
- Victory: "All tests passed." Pushes directly to main. Something explodes off-screen.
- Expressions: dead-eyed, caffeinated, panicked, smug.

### 5.3 HR Manager, Polly Cee: The Policy Enforcer
*Defensive, debuffs. Immaculate suit and a smile that never reaches the eyes.*

**Signature: Policy Violations.** Using the same move twice within a few seconds earns a Violation. Three Violations let HR's next special land as a formal case with a much stronger effect. Opponents must vary their play.

| Move | Effect |
|---|---|
| Light: Friendly Reminder | Pen jab |
| Heavy: Policy Folder Slam | Knocks down |
| L: **POSH Notice** | A sealed, glowing official email homes slowly on the opponent. It is weak normally. With three Violations it becomes a summons that locks their special moves |
| Forward + L: Calendar Invitation Trap | Marks a floor zone; standing in it when it "starts" roots you |
| Down + L: Mandatory Training | A command throw. The opponent is strapped in front of an unskippable video |
| Ultimate: **Compliance Audit** | Lights go out. A tribunal of identical HR managers reads out the opponent's most-used move this match, then stamps them flat |

- Intro: a stack of documents, one of which is already about you.
- Victory: sends a follow-up email. "Hope you're well!"
- **Tone rule for POSH:** the joke is misconduct finally meeting consequences and paperwork with supernatural authority. Never complainants, victims or harassment itself.

### 5.4 QA Tester, Regina Ression: The Bug Hunter
*Counters and precision. Magnifying glass, clipboard, total distrust.*

**Signature: Repro Steps.** Blocking or parrying a move files a bug against it (up to three, shown on the HUD). QA has a longer parry window against filed moves.

| Move | Effect |
|---|---|
| Light: Edge Case | Tiny, very fast poke |
| Heavy: Critical Bug Strike | Extra damage against a move with a bug filed |
| L: **Bug Swarm** | A slow swarm that harasses from a new angle while QA moves in |
| Forward + L: Regression Loop | Rewinds the opponent to where they stood one second ago |
| Down + L: Cannot Reproduce | Counter stance that makes one projectile vanish |
| Ultimate: **Production Blocker** | Sirens. A giant "P0" stamps the sky and the fight freezes. Every filed bug crawls out, then one precise tap shatters the screen |

- Intro: "Works on your machine? Let's see."
- Victory: files the opponent's defeat as a P0. Status: "Won't Fix".

### 5.5 CEO, Rex Structure: The Corporate Titan
*Slow heavyweight. Huge, expensive, has never opened a door personally.*

**Signature: Executive Privilege.** Heavy attacks absorb one hit. Taking damage while attacking builds "Shareholder Confidence", which powers the next special.

| Move | Effect |
|---|---|
| Light: Dismissive Wave | Short, strong pushback |
| Heavy: Executive Punch | Armoured, massive |
| L: Budget Cut | Giant scissors remove meter |
| Forward + L: Restructuring Wave | Moves the floor, swapping both fighters' sides |
| Down + L: Golden Parachute | Escape jump that crashes down |
| Ultimate: **Company-Wide Announcement** | "We're a family." The floor beneath the opponent is made redundant |

- Intro: bodyguards, then a brief look for whoever is holding the coffee.
- Victory: changes everyone's designation, including the announcer's.
- The brief's bonus for consecutive opponents applies in arcade mode only, where it makes the CEO a natural boss.

### 5.6 Intern, Toby Hired: The Chaos Prodigy
*Fast, evasive, unpredictable. Lanyard, oversized backpack, boundless optimism.*

**Signature: Assigned Task.** Neutral special draws from a shuffled list, and **the next task is visible to both players**. It surprises without robbing anyone: skill is in using, or respecting, what is coming.

| Move | Effect |
|---|---|
| Light: Free Coffee Kick | Quick, splashes |
| Heavy: Backpack Swing | Spins the Intern too |
| L: Assigned Task | Coffee run (speed up), printer jam (paper burst), reply-all (screen-wide weak hit), wrong Slack channel (both take damage) |
| Forward + L: Stack Overflow | Climbs a growing tower of answers, then topples it |
| Down + L: Unpaid Overtime | Faster attacks while Stress climbs |
| Ultimate: **Accidental Production Access** | "What does this button do?" Every light in the city goes out |

- Intro: "I thought this was a training session."
- Victory: converted to full-time. The smile slowly fades.

## 6. Matchup interactions

Rules:
1. Each ordered pair gets **at most one gameplay change**, plus as many banter and visual differences as we like.
2. Damage modifiers stay within 0.9 to 1.1. The brief's 1.25 would make character select decide fights.
3. Both players see it: a short "RIVALRY" tag on the versus screen explains the rule.

| Attacker | Defender | Interaction |
|---|---|---|
| PM | Developer | An expired deadline stuns longer: "Is it done yet?" |
| Developer | PM | A bug detonating under the PM removes active Meeting invites |
| PM | QA | Meeting Overload resists one hit |
| HR | Developer | Cancelling special into special counts as a Violation |
| QA | Developer | Bug Swarm grows for each Known Issue on the floor |
| Developer | QA | Known Issue can be disguised as "Fixed" |
| CEO | PM | Budget Cut also delays the PM's meter gain briefly |
| Intern | CEO | The task list gains "Admin Access", a visible one-use counter |

Remaining pairs are written when their characters are built.

**Bug Swarm belongs to QA.** The brief lists it for both. Your latest message gives it to testers, and it is funnier this way: Developers leave bugs, and QA finds and weaponises them.

## 7. Presentation

**Style:** stylised and exaggerated, with big hands, strong silhouettes and expressive faces. This reads better at fighting distance, suits comedy, and costs much less to render in a browser than realism.

**Impact recipe:** freeze both fighters, white flash, directional spark, camera kick, layered sound. Light hits use a little of it; ultimates use everything.

| System | Approach |
|---|---|
| Emotion | Each fighter has a mood (calm, confident, angry, shocked, exhausted, smug) driven by match events. It selects the face, idle and voice lines |
| Camera | Tracks both fighters. Kicks on heavies, pushes in on upgraded specials, cuts to authored shots for ultimates |
| Supernatural | One visual language per character: PM red clocks and paper, Developer cyan glitch, HR gold seals, QA green scan lines, CEO black marble, Intern coffee and static |
| Arena | Reacts to the fight: lights flicker, monitors show health as KPIs, coworkers peek over partitions |

Ultimates last at most about five seconds, or two seconds after the first viewing in a match. Screen flashes and shake have a reduce setting, because full-screen flashing can trigger seizures.

**Arenas:** Open Plan at Dusk, The Boardroom, Server Room, Pantry, Rooftop Offsite. Only the first is needed until Stage 5.

**Audio**

| Layer | Content |
|---|---|
| Voice | About 25 short lines per character: intro, matchup banter, attack calls, pain, taunt, victory. PM clipped and calm; Developer flat and tired; HR warm and menacing; QA suspicious; CEO booming; Intern breathless |
| Combat | Impacts built from office sounds: staplers, keyboards, slammed laptops, phone buzzes |
| Music | Corporate hold music that becomes metal as health drops |

Voices must be original, licensed or generated with commercial rights, never imitations of real people.

## 8. Out of scope until the core is proven

Two-player and online play, mobile touch controls, story mode, unlockables and character customisation.
