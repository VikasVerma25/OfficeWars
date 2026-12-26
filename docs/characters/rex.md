# Rex Structure: The Corporate Titan

CEO. Game id `ceo`. Read [the guide](README.md) first for the order of work.

## 1. Nature

Enormous, charming and completely disconnected. Rex speaks only in vision statements, has never opened a door personally, and genuinely believes everyone here is family.

| | |
|---|---|
| **Wants** | Growth. Of what is unclear |
| **Fears** | Being asked what the company does |
| **Under pressure** | Laughs louder and blames the market |
| **Fighting style** | Heavyweight wrestling and golf swings, barely noticing the hits he takes |
| **Habit** | Adjusts his cufflinks and looks for whoever holds his coffee |

## 2. Attributes

| Rating | | |
|---|---|---|
| Power | `██████████` | 10 |
| Speed | `██░░░░░░░░` | 2 |
| Range | `██████░░░░` | 6 |
| Defence | `████████░░` | 8 |
| Technique | `███░░░░░░░` | 3 |
| Chaos | `████░░░░░░` | 4 |

| Game value | Starting proposal |
|---|---|
| Health | 1200 |
| Walk forward / back | 40 / 34 mm per frame |
| Model height | 2.05 m |
| Outfit colours | charcoal #24242B, gold #E8B23A, crimson #8E1B2A, silver #D9DCE3 |
| Effects | Black marble shards, molten gold energy, falling coins |

## 3. Moves

| Slot | Name | What it looks like |
|---|---|---|
| Light | **Dismissive Wave** | Back of the hand, strong pushback |
| Heavy | **Executive Punch** | Massive slow punch that absorbs a hit |
| Low | **Cut the Bottom Line** | Stomp that shakes the floor |
| Rising heavy | **Upward Trend** | Golf-swing uppercut |
| Air | **Top-Down Decision** | Falls on the opponent, belly first |
| Throw | **Golden Handshake** | Crushing handshake, then a one-armed toss |
| Special | **Budget Cut** | Giant golden scissors snip away the opponent's meter |
| Forward special | **Restructuring Wave** | Punches the floor and swaps both fighters' sides |
| Down special | **Golden Parachute** | Leaps away, then crashes down |
| Ultimate | **Company-Wide Announcement** | "We're a family." The floor beneath the opponent is made redundant |
| Taunt | **"Think Bigger"** | Spreads his arms at nothing |

### Personal lines per opponent

| Against | Says |
|---|---|
| Morgan Gantt | "Love the plan. Cancel it." |
| Devin Null | "Can we add AI to you?" |
| Polly Cee | "Surely the rules mean other people." |
| Regina Ression | "Quality? That's what the logo is for." |
| Toby Hired | "Fresh talent! Unpaid, I hope." |

## 4. Image prompts

### 4.1 Master figure → `rex_master.png`

Attach `assets/art/title.jpg` as a **style** reference only. Portrait format. Everything else depends on this image, so regenerate until it is right.

```text
Match only the art style of the attached image, not its people. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Gigantic barrel-chested man in his early 60s, broad shoulders, thick neck, ruddy light skin, swept-back silver mane of hair, bushy silver moustache, black three-piece pinstripe suit straining at the seams, gold waistcoat, crimson silk pocket square, gold cufflinks, heavy gold watch, huge fists with a large gold signet ring, polished black shoes. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Clothing and hair hang close to the body. Even soft studio lighting, no cast shadow, plain light grey background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Turnaround → `rex_turnaround.png`

Attach `rex_master.png`. Landscape format.

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Character turnaround sheet with exactly three full-body views side by side: front, left side, back. Same A-pose, same height and same scale in every view, feet on one shared ground line, clear space between views. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even soft studio lighting, no cast shadows, plain light grey background, no perspective distortion. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels.
```

### 4.3 Expression sheet → `rex_faces.png`

Attach `rex_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Idle, menus |
| 2 | smug | Ahead on health, taunt |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, parried, ultimate incoming |
| 6 | triumphant | Ultimate, victory |
| 7 | fake sincerity | Taunts, banter and cut-ins |
| 8 | confused | Taunts, banter and cut-ins |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) confident broad smile, relaxed eyes; (2) chin up, eyes half closed, one side of the moustache raised; (3) red face, bulging eyes, bared teeth under the moustache; (4) insulted disbelief, one cheek puffed; (5) monocle-dropping astonishment, eyes round, mouth open under the moustache; (6) booming laugh, head thrown back, gold reflected in the eyes; (7) hand-on-heart look, sad brows, insincere smile; (8) blank smile, eyes pointing in slightly different directions, no idea what is happening. Even flat lighting, plain light grey background, neck visible, thin gaps between cells. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

### 4.4 Pose sheets

These are what the game shows. Attach `rex_master.png` to each. Landscape format, highest resolution available. Everyone must face **right**.

**`rex_states.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) fighting stance, fists up, knees bent; (2) stepping forward, legs wide apart; (3) mid-step, legs passing each other; (4) low crouch, still guarding; (5) jumping straight up, knees tucked; (6) fast forward dash, body leaning far forward; (7) standing guard, both forearms raised in front of the face; (8) recoiling from a punch to the head, leaning back, eyes shut. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`rex_basics.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 3 columns and 2 rows, 6 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) back of the hand, strong pushback, at the exact moment of contact; (2) massive slow punch that absorbs a hit, at the exact moment of contact; (3) stomp that shakes the floor, at the exact moment of contact; (4) golf-swing uppercut, at the exact moment of contact; (5) falls on the opponent, belly first, at the exact moment of contact; (6) crushing handshake, then a one-armed toss, at the exact moment of contact. Fully extended, extreme poses that read instantly. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`rex_specials.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) holding a pair of giant golden ceremonial scissors open above the head; (2) one knee down, fist driven into cracked black marble floor, gold light bursting through the cracks; (3) high in the air beneath a small shining gold parachute, knees tucked, delighted; (4) godlike low-angle pose at a blank golden podium, arms raised, floor tiles collapsing into darkness ahead. Effects: black marble shards, molten gold energy, falling coins. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`rex_story.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) arms spread wide in a grand welcome, chest out, enormous grin; (2) taunt: spreads his arms at nothing; (3) laughing with hands on hips while coins rain down; (4) sitting stunned on the floor, hair messy, one shoe missing, still smiling. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`rex_extra.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) winding up for the heaviest attack, body twisted back, about to strike; (2) pulling one arm back for a quick punch; (3) crouching guard, forearms raised in front of the face; (4) knocked backwards through the air, body almost horizontal, face up; (5) lying flat on the back, dazed; (6) getting up from the floor on one knee; (7) being grabbed by the collar, off balance, startled; (8) exhausted fighting stance, shoulders dropped, breathing hard. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. 3D model prompts

### 5.1 Character → `rex.glb`

Use **image to 3D** with `rex_master.png`, or multi-view with the turnaround. Choose A-pose, quad topology, about 15,000 polygons, 1024 px textures. Use this text only if the tool asks for a prompt or you try text to 3D:

```text
Stylized game character, full body A-pose, gigantic barrel-chested man, early 60s, swept-back silver hair, bushy silver moustache, black pinstripe three-piece suit, gold waistcoat, crimson pocket square, gold cufflinks and watch, huge fists, signet ring, polished black shoes. Slightly oversized hands with separate fingers, empty hands, mouth closed, hand-painted textures, clean simple shapes, no base, single character.
```

### 5.2 Props

Separate models, so they can be thrown, dropped and swapped.

**`rex_scissors.glb`**

```text
Stylized game prop, giant ceremonial scissors, polished gold, chunky handles, rounded cartoon blades. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

**`rex_podium.glb`**

```text
Stylized game prop, small golden speech podium with a blank front and one microphone. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

## 6. Voice

### 6.1 Voice design prompt

```text
Male, early 60s, huge booming bass-baritone. Theatrical, jolly and grandiose, like a ringmaster at a shareholder meeting. Generous laughter, long dramatic pauses, zero self-awareness. Transatlantic American accent. Clean studio recording.
```

Test it with:

```text
Welcome to the family! Remind me, which one are you? Think bigger! No, bigger! I'm promoting everyone. Down. A record quarter! I have an exciting announcement! These changes are effective immediately.
```

### 6.2 Lines to record

One file per line, named `rex_<type>_<number>.wav`, with no music or echo.

| Type | Lines |
|---|---|
| intro | Welcome to the family! / Remind me, which one are you? |
| attack | Synergy! / Cut it! / Growth! / Pivot! |
| ultimate | I have an exciting announcement! / These changes are effective immediately. |
| hurt | Do you know who I am? / The market did that! |
| taunt | Think bigger! No, bigger! |
| victory | I'm promoting everyone. Down. / A record quarter! |
| defeat | I'll be... spending time... with family... |
| versus | The five lines in section 3, named `rex_vs_<opponent>.wav` |
| effort | 3 light grunts, 3 heavy grunts, 3 pain sounds, 1 long K.O. cry, 1 laugh |
