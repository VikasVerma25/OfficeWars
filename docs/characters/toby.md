# Toby Hired: The Chaos Prodigy

Intern. Game id `intern`. Read [the guide](README.md) first for the order of work.

## 1. Nature

Boundlessly eager, catastrophically helpful. Toby says yes to everything, understands about half of it, and somehow lands on his feet. Every disaster is a learning opportunity.

| | |
|---|---|
| **Wants** | A full-time contract and a chair of his own |
| **Fears** | Reply-all |
| **Under pressure** | Panics forward |
| **Fighting style** | Accidental acrobatics: trips, slides and swings that all somehow connect |
| **Habit** | Juggles too many coffees and almost drops one |

## 2. Attributes

| Rating | | |
|---|---|---|
| Power | `████░░░░░░` | 4 |
| Speed | `██████████` | 10 |
| Range | `████░░░░░░` | 4 |
| Defence | `███░░░░░░░` | 3 |
| Technique | `████░░░░░░` | 4 |
| Chaos | `██████████` | 10 |

| Game value | Starting proposal |
|---|---|
| Health | 880 |
| Walk forward / back | 72 / 62 mm per frame |
| Model height | 1.70 m |
| Outfit colours | orange #FF7A2F, sky blue #8CC8F0, denim #3C5A86, white #FAFAFA |
| Effects | Splashing coffee, orange sparks, television static, flying printer paper |

## 3. Moves

| Slot | Name | What it looks like |
|---|---|---|
| Light | **Free Coffee Kick** | Quick kick that splashes coffee |
| Heavy | **Backpack Swing** | Spins with the backpack, and spins himself too |
| Low | **Loose Cable** | Trips and slides feet first |
| Rising heavy | **Steep Learning Curve** | Accidental backflip kick |
| Air | **Deep End** | Cannonball, backpack first |
| Throw | **Onboarding Buddy** | Jumps on the opponent's back until both fall over |
| Special | **Assigned Task** | Performs the next task on a list both players can see: coffee run, printer jam, reply-all or wrong channel |
| Forward special | **Stack Overflow** | Climbs a tower of paper, which topples forward |
| Down special | **Unpaid Overtime** | Faster attacks while Stress climbs |
| Ultimate | **Accidental Production Access** | "What does this button do?" Every light in the city goes out |
| Taunt | **"Am I Helping?"** | Double thumbs up, backpack spills |

### Personal lines per opponent

| Against | Says |
|---|---|
| Morgan Gantt | "I finished the tasks! I think. Which tasks?" |
| Devin Null | "I fixed your code! It's all green now. The text." |
| Polly Cee | "I signed everything! Was I meant to?" |
| Regina Ression | "I found a bug! Oh, it's me." |
| Rex Structure | "Hi Dad! I mean sir!" |

## 4. Image prompts

### 4.1 Master figure → `toby_master.png`

Attach `assets/art/title.jpg` as a **style** reference only. Portrait format. Everything else depends on this image, so regenerate until it is right. The backpack is left out on purpose: it is a separate model, so it can swing and spill.

```text
Match only the art style of the attached image, not its people. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Skinny energetic adult man aged 23, light brown skin, big messy curly dark brown hair, bright wide eyes, slightly oversized sky blue button-up shirt half untucked, crooked orange clip-on tie, rolled-up denim jeans, bright orange high-top sneakers, blank visitor badge on an orange lanyard. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Clothing and hair hang close to the body. Even soft studio lighting, no cast shadow, plain light grey background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Turnaround → `toby_turnaround.png`

Attach `toby_master.png`. Landscape format.

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Character turnaround sheet with exactly three full-body views side by side: front, left side, back. Same A-pose, same height and same scale in every view, feet on one shared ground line, clear space between views. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even soft studio lighting, no cast shadows, plain light grey background, no perspective distortion. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels.
```

### 4.3 Expression sheet → `toby_faces.png`

Attach `toby_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Idle, menus |
| 2 | smug | Ahead on health, taunt |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, parried, ultimate incoming |
| 6 | triumphant | Ultimate, victory |
| 7 | panic | Taunts, banter and cut-ins |
| 8 | oops | Taunts, banter and cut-ins |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) bright, eager, attentive smile; (2) proud closed-eye grin, chin up; (3) puffed cheeks, scrunched brows, trying to look tough; (4) watering eyes, wobbling mouth; (5) enormous eyes, hair standing up, mouth wide open; (6) ecstatic open-mouth cheer, sparkling eyes; (7) sweating, gritted teeth, eyes darting sideways; (8) guilty sheepish grin, shoulders up, eyes looking away. Even flat lighting, plain light grey background, neck visible, thin gaps between cells. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

### 4.4 Pose sheets

These are what the game shows. Attach `toby_master.png` to each. Landscape format, highest resolution available. Everyone must face **right**.

**`toby_states.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) fighting stance, fists up, knees bent; (2) stepping forward, legs wide apart; (3) mid-step, legs passing each other; (4) low crouch, still guarding; (5) jumping straight up, knees tucked; (6) fast forward dash, body leaning far forward; (7) standing guard, both forearms raised in front of the face; (8) recoiling from a punch to the head, leaning back, eyes shut. The character wears an enormous overstuffed orange backpack in every pose. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`toby_basics.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 3 columns and 2 rows, 6 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) quick kick that splashes coffee, at the exact moment of contact; (2) spins with the backpack, and spins himself too, at the exact moment of contact; (3) trips and slides feet first, at the exact moment of contact; (4) accidental backflip kick, at the exact moment of contact; (5) cannonball, backpack first, at the exact moment of contact; (6) jumps on the opponent's back until both fall over, at the exact moment of contact. The character wears an enormous overstuffed orange backpack in every pose. Fully extended, extreme poses that read instantly. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`toby_specials.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) reading a long blank paper list that unrolls to the floor, confused, printer paper bursting behind; (2) standing on top of a leaning tower of paper as it topples, arms windmilling; (3) sprinting on the spot surrounded by orange speed lines, coffee cup in each hand, eyes wide; (4) finger pressing a giant glowing red button on a plain pedestal, innocent curious face, darkness spreading behind. The character wears an enormous overstuffed orange backpack in every pose. Effects: splashing coffee, orange sparks, television static, flying printer paper. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`toby_story.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) stumbling forward balancing a wobbling tray of four takeaway coffees, cheerful panic; (2) taunt: double thumbs up, backpack spills; (3) jumping high with joy, both arms up, holding a blank certificate; (4) lying buried under a pile of paper and coffee cups, one thumb up sticking out. The character wears an enormous overstuffed orange backpack in every pose. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`toby_extra.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) winding up for the heaviest attack, body twisted back, about to strike; (2) pulling one arm back for a quick punch; (3) crouching guard, forearms raised in front of the face; (4) knocked backwards through the air, body almost horizontal, face up; (5) lying flat on the back, dazed; (6) getting up from the floor on one knee; (7) being grabbed by the collar, off balance, startled; (8) exhausted fighting stance, shoulders dropped, breathing hard. The character wears an enormous overstuffed orange backpack in every pose. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. 3D model prompts

### 5.1 Character → `toby.glb`

Use **image to 3D** with `toby_master.png`, or multi-view with the turnaround. Choose A-pose, quad topology, about 15,000 polygons, 1024 px textures. Use this text only if the tool asks for a prompt or you try text to 3D:

```text
Stylized game character, full body A-pose, skinny energetic adult man, age 23, light brown skin, big messy curly dark hair, oversized sky blue shirt half untucked, crooked orange tie, rolled denim jeans, orange high-top sneakers, orange lanyard. Slightly oversized hands with separate fingers, empty hands, mouth closed, hand-painted textures, clean simple shapes, no base, single character.
```

### 5.2 Props

Separate models, so they can be thrown, dropped and swapped.

**`toby_backpack.glb`**

```text
Stylized game prop, enormous overstuffed bright orange backpack, bulging pockets, rolled paper sticking out. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

**`toby_coffee_tray.glb`**

```text
Stylized game prop, cardboard tray holding four white takeaway coffee cups with brown sleeves, one tilting. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

**`toby_red_button.glb`**

```text
Stylized game prop, large glossy red dome button on a chunky grey pedestal, blank. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

## 6. Voice

### 6.1 Voice design prompt

```text
Male, 23 years old, bright, breathless tenor. Fast, eager and over-enthusiastic, voice cracking when excited, sentences tumbling into each other. Always sincere, never sarcastic. Light American accent. Clean studio recording.
```

Test it with:

```text
I thought this was a training session! Hi! Which one's my desk? Am I helping? I got the job! ...Oh no. I got the job. Can I put this on my CV? What does this button do? Uh oh.
```

### 6.2 Lines to record

One file per line, named `toby_<type>_<number>.wav`, with no music or echo.

| Type | Lines |
|---|---|
| intro | I thought this was a training session! / Hi! Which one's my desk? |
| attack | Coffee! / Sorry! / On it! / Was that right? |
| ultimate | What does this button do? / Uh oh. |
| hurt | Ow! Good feedback! / I'm learning! |
| taunt | Am I helping? |
| victory | I got the job! ...Oh no. I got the job. / Can I put this on my CV? |
| defeat | Is this... still paid? |
| versus | The five lines in section 3, named `toby_vs_<opponent>.wav` |
| effort | 3 light grunts, 3 heavy grunts, 3 pain sounds, 1 long K.O. cry, 1 laugh |
