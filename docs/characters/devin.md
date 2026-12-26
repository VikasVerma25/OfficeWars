# Devin Null: The Production Wizard

Software Developer. Game id `developer`. Read [the guide](README.md) first for the order of work.

## 1. Nature

Brilliant, sleep-deprived and allergic to meetings. Devin fights the way they code: elegant shortcuts now, consequences later. Only truly awake after midnight or during an outage.

| | |
|---|---|
| **Wants** | Four uninterrupted hours |
| **Fears** | "Quick question" and Friday deployments, which they do anyway |
| **Under pressure** | Goes silent, types faster, grins at things nobody else can see |
| **Fighting style** | Loose and slippery, capoeira meets keyboard: sudden kicks, traps, bait |
| **Habit** | Opens the laptop in idle, winces, closes it |

## 2. Attributes

| Rating | | |
|---|---|---|
| Power | `█████░░░░░` | 5 |
| Speed | `███████░░░` | 7 |
| Range | `██████░░░░` | 6 |
| Defence | `████░░░░░░` | 4 |
| Technique | `█████████░` | 9 |
| Chaos | `██████░░░░` | 6 |

| Game value | In the game now |
|---|---|
| Health | 1000 |
| Walk forward / back | 62 / 50 mm per frame |
| Model height | 1.72 m |
| Outfit colours | navy-violet #3D336B, teal #26D9C7, charcoal #2B2B33, black #17121A |
| Effects | Cyan and teal digital glitch energy, glowing code-like particles, pixel fragments |

## 3. Moves

| Slot | Name | What it looks like |
|---|---|---|
| Light | **Keyboard Smash** | Flat-palm strike; keycaps fly on hit |
| Heavy | **Laptop Slam** | Two-handed swing with the closed laptop |
| Low | **Null Pointer** | Low spinning kick that points at nothing, then connects |
| Rising heavy | **Hotfix Uppercut** | Rising elbow trailing green code |
| Air | **Force Push** | Diving double-foot stomp |
| Throw | **Rebase** | Grabs, spins and drops the opponent where they weren't before |
| Special | **Known Issue** | Leaves a glowing bug on the floor that launches whoever steps on it |
| Forward special | **Infinite Loop** | The opponent repeats their last move twice, wide open |
| Down special | **Production Hotfix** | Counter stance that reverses a strike through a screen glitch |
| Ultimate | **Production Deployment** | A progress bar sticks at 99%, then an energy wave throws the opponent through a corrupted world |
| Taunt | **"Works on My Machine"** | Shrugs and spins the laptop on one finger |

### Personal lines per opponent

| Against | Says |
|---|---|
| Morgan Gantt | "This meeting could have been a commit." |
| Polly Cee | "I clicked accept without reading it." |
| Regina Ression | "It's not a bug. It's you." |
| Rex Structure | "You approved this budget. Regret it." |
| Toby Hired | "Who gave you admin access?" |

## 4. Image prompts

### 4.1 Master figure → `devin_master.png`

Attach `assets/art/title.jpg` (this character is on the right). Portrait format. Everything else depends on this image, so regenerate until it is right.

```text
Match the right character in the attached image exactly. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Lean athletic woman in her late 20s, messy black hair tied in a high bun with one bright teal streak falling over the forehead, light freckles, small ear piercings, dark navy-violet zip hoodie worn open with teal trim and teal drawstrings, black t-shirt, black headphones with teal glow around the neck, loose charcoal cargo trousers, chunky black sneakers, black wristband. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Clothing and hair hang close to the body. Even soft studio lighting, no cast shadow, plain light grey background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Turnaround → `devin_turnaround.png`

Attach `devin_master.png`. Landscape format.

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Character turnaround sheet with exactly three full-body views side by side: front, left side, back. Same A-pose, same height and same scale in every view, feet on one shared ground line, clear space between views. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even soft studio lighting, no cast shadows, plain light grey background, no perspective distortion. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels.
```

### 4.3 Expression sheet → `devin_faces.png`

Attach `devin_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Idle, menus |
| 2 | smug | Ahead on health, taunt |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, parried, ultimate incoming |
| 6 | triumphant | Ultimate, victory |
| 7 | caffeinated | Taunts, banter and cut-ins |
| 8 | dead-eyed | Taunts, banter and cut-ins |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) flat, tired, unimpressed stare; (2) sly crooked half-smile, one narrowed eye; (3) gritted teeth, intense glare, flared nostrils; (4) one eye shut, wincing, teeth showing; (5) huge eyes, tiny pupils, mouth slightly open, as if production just went down; (6) wild wide grin, eyes lit up in teal; (7) manic wide eyes, twitchy grin, dark circles under the eyes; (8) completely blank half-lidded stare, mouth a straight line. Even flat lighting, plain light grey background, neck visible, thin gaps between cells. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

### 4.4 Pose sheets

These are what the game shows. Attach `devin_master.png` to each. Landscape format, highest resolution available. Everyone must face **right**.

**Already done:** the first set is in the game. Only the last sheet, `devin_extra.png`, is still needed.

**`devin_states.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) fighting stance, fists up, knees bent; (2) stepping forward, legs wide apart; (3) mid-step, legs passing each other; (4) low crouch, still guarding; (5) jumping straight up, knees tucked; (6) fast forward dash, body leaning far forward; (7) standing guard, both forearms raised in front of the face; (8) recoiling from a punch to the head, leaning back, eyes shut. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`devin_basics.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 3 columns and 2 rows, 6 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) flat-palm strike; keycaps fly on hit, at the exact moment of contact; (2) two-handed swing with the closed laptop, at the exact moment of contact; (3) low spinning kick that points at nothing, then connects, at the exact moment of contact; (4) rising elbow trailing green code, at the exact moment of contact; (5) diving double-foot stomp, at the exact moment of contact; (6) grabs, spins and drops the opponent where they weren't before, at the exact moment of contact. Fully extended, extreme poses that read instantly. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`devin_specials.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) crouching low, one hand flat on the floor, a chunky glowing green cartoon beetle forming under the palm, mischievous look; (2) pointing two fingers forward, a glowing teal circular arrow ring spinning around the hand; (3) defensive stance with forearm raised behind a cracked translucent teal digital shield, glitch fragments flying; (4) floating slightly above the ground, typing furiously on a glowing holographic keyboard, an enormous teal energy wave building behind, hoodie billowing. Effects: cyan and teal digital glitch energy, glowing code-like particles, pixel fragments. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`devin_story.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) hunched over an open glowing laptop held in one hand, wincing at the screen, other hand rubbing the temple; (2) taunt: shrugs and spins the laptop on one finger; (3) sitting on the floor against nothing, feet up, headphones on, laptop on the lap, thumbs up without looking; (4) collapsed face down over an open laptop with a plain solid blue screen. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`devin_extra.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) swinging a plain unbranded closed silver laptop with both hands, laptop far out in front toward the right, eyes looking right at the target; (2) pulling one arm back for a quick punch; (3) crouching guard, forearms raised in front of the face; (4) knocked backwards through the air, body almost horizontal, face up; (5) lying flat on the back, dazed; (6) getting up from the floor on one knee; (7) being grabbed by the collar, off balance, startled; (8) exhausted fighting stance, shoulders dropped, breathing hard. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. 3D model prompts

### 5.1 Character → `devin.glb`

Use **image to 3D** with `devin_master.png`, or multi-view with the turnaround. Choose A-pose, quad topology, about 15,000 polygons, 1024 px textures. Use this text only if the tool asks for a prompt or you try text to 3D:

```text
Stylized game character, full body A-pose, lean woman, late 20s, messy black high bun with teal streak, freckles, open navy-violet hoodie with teal trim, black t-shirt, black and teal headphones around neck, charcoal cargo trousers, chunky black sneakers. Slightly oversized hands with separate fingers, empty hands, mouth closed, hand-painted textures, clean simple shapes, no base, single character.
```

### 5.2 Props

Separate models, so they can be thrown, dropped and swapped.

**`devin_laptop.glb`**

```text
Stylized game prop, chunky silver laptop, slightly open, glowing teal screen, a few blank round stickers on the lid. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

**`devin_bug.glb`**

```text
Stylized game prop, cute but menacing cartoon beetle, chunky body, glowing green shell split down the middle, six short legs, small angry eyes. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

## 6. Voice

### 6.1 Voice design prompt

```text
Female, late 20s, low and slightly raspy alto. Dry, deadpan and tired, as if awake for thirty hours, with sudden bursts of manic excitement. Relaxed pace, mumbled endings, heavy sarcasm. Neutral North American accent. Clean studio recording.
```

Test it with:

```text
One hundred and forty-seven notifications. Nope. I was in the zone. Works on my machine. All tests passed. I deleted the tests. Pushed straight to main. Deploying... on a Friday. Ninety-nine percent...
```

### 6.2 Lines to record

One file per line, named `devin_<type>_<number>.wav`, with no music or echo.

| Type | Lines |
|---|---|
| intro | One hundred and forty-seven notifications. Nope. / I was in the zone. |
| attack | Smash! / Merge this! / Known issue! / Ship it! |
| ultimate | Deploying... on a Friday. / Ninety-nine percent... |
| hurt | Ow! Undocumented! / Segfault! |
| taunt | Works on my machine. |
| victory | All tests passed. I deleted the tests. / Pushed straight to main. |
| defeat | Have you tried... turning me off... |
| versus | The five lines in section 3, named `devin_vs_<opponent>.wav` |
| effort | 3 light grunts, 3 heavy grunts, 3 pain sounds, 1 long K.O. cry, 1 laugh |
