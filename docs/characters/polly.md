# Polly Cee: The Policy Enforcer

HR Manager. Game id `hr_manager`. Read [the guide](README.md) first for the order of work.

## 1. Nature

Gracious, immaculate and always watching. Polly remembers every birthday and every infraction. Has never lost a fight, only "concluded a process".

| | |
|---|---|
| **Wants** | Everyone to feel safe, heard and fully documented |
| **Fears** | Verbal agreements |
| **Under pressure** | Becomes even more polite; the temperature drops |
| **Fighting style** | Aikido with paperwork: redirects, binds, stamps |
| **Habit** | Straightens her jacket and makes a small tick in a folder |

## 2. Attributes

| Rating | | |
|---|---|---|
| Power | `█████░░░░░` | 5 |
| Speed | `████░░░░░░` | 4 |
| Range | `██████░░░░` | 6 |
| Defence | `█████████░` | 9 |
| Technique | `███████░░░` | 7 |
| Chaos | `█░░░░░░░░░` | 1 |

| Game value | Starting proposal |
|---|---|
| Health | 1050 |
| Walk forward / back | 48 / 44 mm per frame |
| Model height | 1.78 m |
| Outfit colours | royal blue #24408E, ivory #F4EFE6, gold #D9A93A, burgundy #7A1F3D |
| Effects | Royal blue and gold energy, glowing wax seals, ribbons of official paper |

## 3. Moves

| Slot | Name | What it looks like |
|---|---|---|
| Light | **Friendly Reminder** | Precise pen jab to a pressure point |
| Heavy | **Policy Folder Slam** | Overhead slam with an enormous ring binder |
| Low | **Fine Print** | Low ankle hook you should have read about |
| Rising heavy | **Raise a Concern** | Rising palm strike, blazer flaring |
| Air | **Open Door Policy** | Descending heel; a ghostly door swings open |
| Throw | **Exit Interview** | Calm handshake that becomes a wrist throw |
| Special | **POSH Notice** | A sealed glowing letter homes in; with three Violations it locks the opponent's specials |
| Forward special | **Calendar Invitation Trap** | Marks a floor zone that roots anyone standing there when it starts |
| Down special | **Mandatory Training** | Seats the opponent in front of an unskippable video |
| Ultimate | **Compliance Audit** | Lights out; a tribunal of identical Pollys reads the opponent's most-used move, then stamps them flat |
| Taunt | **"My Door Is Always Open"** | Smiles and closes a door |

### Personal lines per opponent

| Against | Says |
|---|---|
| Morgan Gantt | "Your team filed nine complaints. Each." |
| Devin Null | "Hoodies are not business casual." |
| Regina Ression | "We admire your honesty. Stop it." |
| Rex Structure | "Even you have a file." |
| Toby Hired | "You're owed a contract. And an apology." |

## 4. Image prompts

### 4.1 Master figure → `polly_master.png`

Attach `assets/art/title.jpg` as a **style** reference only. Portrait format. Everything else depends on this image, so regenerate until it is right.

```text
Match only the art style of the attached image, not its people. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Tall elegant woman in her early 50s, deep brown skin, sleek silver-white chin-length bob, sharp cheekbones, tailored royal blue double-breasted blazer with gold buttons and strong shoulders, ivory high-neck blouse, matching royal blue wide-leg trousers, burgundy block-heel shoes, plain gold brooch shaped like a wax seal, blank ID card on a gold lanyard. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Clothing and hair hang close to the body. Even soft studio lighting, no cast shadow, plain light grey background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Turnaround → `polly_turnaround.png`

Attach `polly_master.png`. Landscape format.

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Character turnaround sheet with exactly three full-body views side by side: front, left side, back. Same A-pose, same height and same scale in every view, feet on one shared ground line, clear space between views. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even soft studio lighting, no cast shadows, plain light grey background, no perspective distortion. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels.
```

### 4.3 Expression sheet → `polly_faces.png`

Attach `polly_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Idle, menus |
| 2 | smug | Ahead on health, taunt |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, parried, ultimate incoming |
| 6 | triumphant | Ultimate, victory |
| 7 | fake concern | Taunts, banter and cut-ins |
| 8 | wrath | Taunts, banter and cut-ins |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) serene composed smile, lips closed, attentive eyes; (2) slight knowing smile, chin raised, looking down; (3) ice-cold stare, smile completely gone, one eyebrow raised; (4) offended gasp, eyes narrowed, one lock of hair out of place; (5) eyes wide, lips parted, scandalised; (6) radiant gracious smile with glowing gold eyes; (7) head tilted, brows drawn up in exaggerated sympathy, cold eyes; (8) terrifying calm smile, face lit from below in gold. Even flat lighting, plain light grey background, neck visible, thin gaps between cells. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

### 4.4 Pose sheets

These are what the game shows. Attach `polly_master.png` to each. Landscape format, highest resolution available. Everyone must face **right**.

**`polly_states.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) fighting stance, fists up, knees bent; (2) stepping forward, legs wide apart; (3) mid-step, legs passing each other; (4) low crouch, still guarding; (5) jumping straight up, knees tucked; (6) fast forward dash, body leaning far forward; (7) standing guard, both forearms raised in front of the face; (8) recoiling from a punch to the head, leaning back, eyes shut. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`polly_basics.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 3 columns and 2 rows, 6 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) precise pen jab to a pressure point, at the exact moment of contact; (2) overhead slam with an enormous ring binder, at the exact moment of contact; (3) low ankle hook you should have read about, at the exact moment of contact; (4) rising palm strike, blazer flaring, at the exact moment of contact; (5) descending heel; a ghostly door swings open, at the exact moment of contact; (6) calm handshake that becomes a wrist throw, at the exact moment of contact. Fully extended, extreme poses that read instantly. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`polly_specials.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) one arm elegantly extended, releasing a glowing sealed envelope with a gold wax seal, ribbons of light trailing; (2) pointing calmly at the floor where a glowing gold square zone lights up; (3) gesturing like a game show host at a plain office chair with glowing gold straps; (4) seated on a high judge-like bench made of filing cabinets, raising a giant gold rubber stamp, two identical shadowy copies on either side. Effects: royal blue and gold energy, glowing wax seals, ribbons of official paper. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`polly_story.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) walking forward carrying a tall neat stack of blank folders, gracious smile; (2) taunt: smiles and closes a door; (3) writing in a folder with a fountain pen, serene smile, not looking up; (4) sitting on the floor amid scattered blank papers, still straightening the blazer. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`polly_extra.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) winding up for the heaviest attack, body twisted back, about to strike; (2) pulling one arm back for a quick punch; (3) crouching guard, forearms raised in front of the face; (4) knocked backwards through the air, body almost horizontal, face up; (5) lying flat on the back, dazed; (6) getting up from the floor on one knee; (7) being grabbed by the collar, off balance, startled; (8) exhausted fighting stance, shoulders dropped, breathing hard. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. 3D model prompts

### 5.1 Character → `polly.glb`

Use **image to 3D** with `polly_master.png`, or multi-view with the turnaround. Choose A-pose, quad topology, about 15,000 polygons, 1024 px textures. Use this text only if the tool asks for a prompt or you try text to 3D:

```text
Stylized game character, full body A-pose, tall elegant woman, early 50s, deep brown skin, silver-white chin-length bob, royal blue double-breasted blazer with gold buttons, ivory high-neck blouse, wide-leg blue trousers, burgundy block heels, gold seal brooch, gold lanyard. Slightly oversized hands with separate fingers, empty hands, mouth closed, hand-painted textures, clean simple shapes, no base, single character.
```

### 5.2 Props

Separate models, so they can be thrown, dropped and swapped.

**`polly_binder.glb`**

```text
Stylized game prop, oversized royal blue ring binder, very thick, gold metal corners, blank cover. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

**`polly_sealed_letter.glb`**

```text
Stylized game prop, ivory envelope with a large gold wax seal and a short burgundy ribbon, blank. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

**`polly_stamp.glb`**

```text
Stylized game prop, giant rubber stamp with a polished gold handle and blank base. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

## 6. Voice

### 6.1 Voice design prompt

```text
Female, early 50s, rich velvety contralto. Impeccably polite and soothing, like a luxury airline announcement, with absolute authority. Slow, measured pace and perfect articulation. Never shouts; gets quieter when dangerous. Refined neutral British accent. Clean studio recording.
```

Test it with:

```text
This won't go on your record. Yet. Do take a seat. My door is always open. You'll receive a follow-up email. Hope you're well! The process has concluded. Let's discuss... your conduct. The panel has decided.
```

### 6.2 Lines to record

One file per line, named `polly_<type>_<number>.wav`, with no music or echo.

| Type | Lines |
|---|---|
| intro | This won't go on your record. Yet. / Do take a seat. |
| attack | A reminder. / Clause four! / You've been served. / Noted! |
| ultimate | Let's discuss... your conduct. / The panel has decided. |
| hurt | That is a violation! / I am writing this down. |
| taunt | My door is always open. |
| victory | You'll receive a follow-up email. Hope you're well! / The process has concluded. |
| defeat | I'll need... a witness... |
| versus | The five lines in section 3, named `polly_vs_<opponent>.wav` |
| effort | 3 light grunts, 3 heavy grunts, 3 pain sounds, 1 long K.O. cry, 1 laugh |
