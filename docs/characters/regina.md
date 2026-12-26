# Regina Ression: The Bug Hunter

QA Tester. Game id `qa_tester`. Read [the guide](README.md) first for the order of work.

## 1. Nature

Suspicious, patient and always right, which nobody enjoys. Regina assumes everything is broken and is quietly delighted when it is. Collects failures the way others collect stamps.

| | |
|---|---|
| **Wants** | Clear steps to reproduce |
| **Fears** | "It's a small change, no need to test" |
| **Under pressure** | Gets calmer and starts taking notes |
| **Fighting style** | Fencing and pressure points: wait, observe, strike one exact spot |
| **Habit** | Examines the opponent through a magnifying glass |

## 2. Attributes

| Rating | | |
|---|---|---|
| Power | `█████░░░░░` | 5 |
| Speed | `██████░░░░` | 6 |
| Range | `█████░░░░░` | 5 |
| Defence | `███████░░░` | 7 |
| Technique | `█████████░` | 9 |
| Chaos | `███░░░░░░░` | 3 |

| Game value | Starting proposal |
|---|---|
| Health | 950 |
| Walk forward / back | 58 / 52 mm per frame |
| Model height | 1.68 m |
| Outfit colours | forest green #2F6B4F, mustard #D8A62B, lime glow #7CFF6B, dark plum #3A2436 |
| Effects | Bright green scanner light, glowing swarm of small beetles, targeting rings |

## 3. Moves

| Slot | Name | What it looks like |
|---|---|---|
| Light | **Edge Case** | Tiny, very fast fingertip poke |
| Heavy | **Critical Bug Strike** | One perfectly aimed lunge punch; stronger against a move she has filed |
| Low | **Boundary Test** | Toe tap that finds exactly where you end |
| Rising heavy | **Raise Severity** | Rising kick with a green arrow trail |
| Air | **Smoke Test** | Diving strike out of a puff of green smoke |
| Throw | **Return to Sender** | Spins the opponent round and pushes them back where they came from |
| Special | **Bug Swarm** | Releases a slow glowing swarm that harasses from a new angle |
| Forward special | **Regression Loop** | Rewinds the opponent to where they stood a second ago |
| Down special | **Cannot Reproduce** | Counter stance that makes a projectile vanish |
| Ultimate | **Production Blocker** | Sirens, a red sky, every filed bug crawls out, then one precise tap shatters the screen |
| Taunt | **"Define Done"** | Peers through the magnifying glass, one huge eye |

### Personal lines per opponent

| Against | Says |
|---|---|
| Morgan Gantt | "No, we cannot test it in production." |
| Devin Null | "I found forty bugs. In your stance." |
| Polly Cee | "Your policy contradicts itself. Page nine." |
| Rex Structure | "Your strategy fails on empty input." |
| Toby Hired | "You broke it. I'm impressed." |

## 4. Image prompts

### 4.1 Master figure → `regina_master.png`

Attach `assets/art/title.jpg` as a **style** reference only. Portrait format. Everything else depends on this image, so regenerate until it is right.

```text
Match only the art style of the attached image, not its people. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Wiry sharp-eyed woman in her mid 30s, warm brown skin, long black braid over one shoulder with a pencil pushed through it, round thin gold glasses, forest green utility vest with many pockets over a mustard yellow long-sleeve shirt, dark plum slim trousers, brown lace-up boots, fingerless gloves, small blank clipboard hanging from the belt. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Clothing and hair hang close to the body. Even soft studio lighting, no cast shadow, plain light grey background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Turnaround → `regina_turnaround.png`

Attach `regina_master.png`. Landscape format.

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Character turnaround sheet with exactly three full-body views side by side: front, left side, back. Same A-pose, same height and same scale in every view, feet on one shared ground line, clear space between views. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even soft studio lighting, no cast shadows, plain light grey background, no perspective distortion. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels.
```

### 4.3 Expression sheet → `regina_faces.png`

Attach `regina_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Idle, menus |
| 2 | smug | Ahead on health, taunt |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, parried, ultimate incoming |
| 6 | triumphant | Ultimate, victory |
| 7 | suspicious | Taunts, banter and cut-ins |
| 8 | fascinated | Taunts, banter and cut-ins |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) skeptical, one eyebrow raised, lips pressed together; (2) tiny satisfied smirk, eyes half closed; (3) sharp glare over the top of the glasses, jaw set; (4) wince with one eye shut, glasses askew; (5) both eyebrows up, mouth a small round shape; (6) delighted fierce grin, glasses glowing green; (7) extreme narrow-eyed squint, head pushed forward; (8) wide sparkling eyes, small excited smile, as if finding a rare insect. Even flat lighting, plain light grey background, neck visible, thin gaps between cells. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

### 4.4 Pose sheets

These are what the game shows. Attach `regina_master.png` to each. Landscape format, highest resolution available. Everyone must face **right**.

**`regina_states.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) fighting stance, fists up, knees bent; (2) stepping forward, legs wide apart; (3) mid-step, legs passing each other; (4) low crouch, still guarding; (5) jumping straight up, knees tucked; (6) fast forward dash, body leaning far forward; (7) standing guard, both forearms raised in front of the face; (8) recoiling from a punch to the head, leaning back, eyes shut. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`regina_basics.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 3 columns and 2 rows, 6 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) tiny, very fast fingertip poke, at the exact moment of contact; (2) one perfectly aimed lunge punch; stronger against a move she has filed, at the exact moment of contact; (3) toe tap that finds exactly where you end, at the exact moment of contact; (4) rising kick with a green arrow trail, at the exact moment of contact; (5) diving strike out of a puff of green smoke, at the exact moment of contact; (6) spins the opponent round and pushes them back where they came from, at the exact moment of contact. Fully extended, extreme poses that read instantly. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`regina_specials.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) arm swept outward from an open vest pocket releasing a stream of glowing green beetles; (2) twisting one hand in the air as if turning a dial, green circular afterimages around it; (3) calm stance, palm raised flat, a dissolving cloud of green particles in front of the hand; (4) standing still with eyes glowing green under a red sky, one finger extended about to tap, an enormous wall of beetles rising behind. Effects: bright green scanner light, glowing swarm of small beetles, targeting rings. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`regina_story.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) leaning forward peering through a large magnifying glass, one eye hugely enlarged by the lens; (2) taunt: peers through the magnifying glass, one huge eye; (3) ticking a box on a blank clipboard with a pencil, small satisfied smirk; (4) on hands and knees, still examining a crack in the floor through a magnifying glass. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`regina_extra.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) winding up for the heaviest attack, body twisted back, about to strike; (2) pulling one arm back for a quick punch; (3) crouching guard, forearms raised in front of the face; (4) knocked backwards through the air, body almost horizontal, face up; (5) lying flat on the back, dazed; (6) getting up from the floor on one knee; (7) being grabbed by the collar, off balance, startled; (8) exhausted fighting stance, shoulders dropped, breathing hard. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. 3D model prompts

### 5.1 Character → `regina.glb`

Use **image to 3D** with `regina_master.png`, or multi-view with the turnaround. Choose A-pose, quad topology, about 15,000 polygons, 1024 px textures. Use this text only if the tool asks for a prompt or you try text to 3D:

```text
Stylized game character, full body A-pose, wiry woman, mid 30s, warm brown skin, long black braid with pencil, round gold glasses, forest green utility vest with pockets, mustard long-sleeve shirt, dark plum slim trousers, brown lace-up boots, fingerless gloves. Slightly oversized hands with separate fingers, empty hands, mouth closed, hand-painted textures, clean simple shapes, no base, single character.
```

### 5.2 Props

Separate models, so they can be thrown, dropped and swapped.

**`regina_magnifier.glb`**

```text
Stylized game prop, large magnifying glass with a brass rim, dark wooden handle and faint green glowing lens. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

**`regina_clipboard.glb`**

```text
Stylized game prop, small dark green clipboard with a pencil on a string and blank paper. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

## 6. Voice

### 6.1 Voice design prompt

```text
Female, mid 30s, clear, precise mezzo voice. Skeptical, dry and unhurried, with a slight pause before every verdict, as if checking it twice. Quietly thrilled when something breaks. Light Indian English accent. Clean studio recording.
```

Test it with:

```text
Works on your machine? Let's see. I have some findings. Define 'done'. Filed as a P-zero. Status: won't fix. As expected. This is a blocker. Release... denied.
```

### 6.2 Lines to record

One file per line, named `regina_<type>_<number>.wav`, with no music or echo.

| Type | Lines |
|---|---|
| intro | Works on your machine? Let's see. / I have some findings. |
| attack | Found one! / Edge case! / Reproduced! / Severity: high! |
| ultimate | This is a blocker. / Release... denied. |
| hurt | Unexpected behaviour! / Logging that! |
| taunt | Define 'done'. |
| victory | Filed as a P-zero. Status: won't fix. / As expected. |
| defeat | Cannot... reproduce... |
| versus | The five lines in section 3, named `regina_vs_<opponent>.wav` |
| effort | 3 light grunts, 3 heavy grunts, 3 pain sounds, 1 long K.O. cry, 1 laugh |
