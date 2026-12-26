# Morgan Gantt: The Deadline Overlord

Project Manager. Game id `project_manager`. Read [the guide](README.md) first for the order of work.

## 1. Nature

Terrifyingly pleasant. Morgan never raises their voice, because the calendar does it for them. Believes every problem, including a punch in the face, is a scheduling problem.

| | |
|---|---|
| **Wants** | Everything delivered yesterday |
| **Fears** | An empty calendar and the words "it depends" |
| **Under pressure** | The smile gets wider and one eye starts to twitch |
| **Fighting style** | Boxing mixed with presenting: straight jabs, pointing, slamming things on tables |
| **Habit** | Checks the watch in idle, even mid-fight |

## 2. Attributes

| Rating | | |
|---|---|---|
| Power | `██████░░░░` | 6 |
| Speed | `█████░░░░░` | 5 |
| Range | `████████░░` | 8 |
| Defence | `██████░░░░` | 6 |
| Technique | `█████░░░░░` | 5 |
| Chaos | `██░░░░░░░░` | 2 |

| Game value | In the game now |
|---|---|
| Health | 1000 |
| Walk forward / back | 55 / 44 mm per frame |
| Model height | 1.80 m |
| Outfit colours | cream #F1EDE4, burgundy #A3202E, brown #3A2C27, gold #FFD23F |
| Effects | Warm gold energy, flying paper sheets, glowing clock hands |

## 3. Moves

| Slot | Name | What it looks like |
|---|---|---|
| Light | **Quick Ping** | Jab with the watch hand; a tiny notification pops on contact |
| Heavy | **Scope Creep Punch** | Overextended straight punch that ends further than anyone agreed |
| Low | **Trim the Backlog** | Low sweeping kick at the ankles |
| Rising heavy | **Escalation** | Rising uppercut with the tie whipping upward |
| Air | **Drop-in Meeting** | Diving knee, clipboard first |
| Throw | **Quick Sync** | Arm round the shoulder, a friendly walk, then a hip toss |
| Special | **Deadline Notice** | Throws a glowing sticky note that starts a countdown |
| Forward special | **Deadline Barrage** | Five rapid stamps with a clipboard; each takes time off the countdown |
| Down special | **Meeting Overload** | Summons three floating calendar invites that block space |
| Ultimate | **Quarterly Review Apocalypse** | The office becomes a giant boardroom and a red chart arrow plunges through the opponent |
| Taunt | **"Any Blockers?"** | Holds out an imaginary microphone |

### Personal lines per opponent

| Against | Says |
|---|---|
| Devin Null | "Is it done yet? How about now?" |
| Polly Cee | "I scheduled over your lunch. On purpose." |
| Regina Ression | "Can we ship it anyway?" |
| Rex Structure | "I managed your expectations. Downward." |
| Toby Hired | "Great energy. Work the weekend." |

## 4. Image prompts

### 4.1 Master figure → `morgan_master.png`

Attach `assets/art/title.jpg` (this character is on the left). Portrait format. Everything else depends on this image, so regenerate until it is right.

```text
Match the left character in the attached image exactly. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Athletic man in his late 30s, swept-back wavy brown hair, short full beard, black rectangular glasses, cream dress shirt with sleeves rolled to the elbows and top button open, loose burgundy necktie, brown leather belt with silver buckle, dark brown pinstripe trousers, dark leather shoes, black smartwatch on the left wrist. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Clothing and hair hang close to the body. Even soft studio lighting, no cast shadow, plain light grey background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Turnaround → `morgan_turnaround.png`

Attach `morgan_master.png`. Landscape format.

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Character turnaround sheet with exactly three full-body views side by side: front, left side, back. Same A-pose, same height and same scale in every view, feet on one shared ground line, clear space between views. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even soft studio lighting, no cast shadows, plain light grey background, no perspective distortion. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels.
```

### 4.3 Expression sheet → `morgan_faces.png`

Attach `morgan_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Idle, menus |
| 2 | smug | Ahead on health, taunt |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, parried, ultimate incoming |
| 6 | triumphant | Ultimate, victory |
| 7 | fake smile | Taunts, banter and cut-ins |
| 8 | exhausted | Taunts, banter and cut-ins |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) calm, polite, professional half-smile; (2) one raised eyebrow, satisfied closed-mouth grin; (3) bared clenched teeth, furrowed brows, one twitching eye; (4) eyes squeezed shut, grimacing, glasses knocked crooked; (5) wide eyes, raised brows, dropped jaw; (6) huge open-mouth laugh, eyes blazing; (7) wide forced customer-service smile with dead, unblinking eyes; (8) half-closed eyes, bags under the eyes, slack mouth. Even flat lighting, plain light grey background, neck visible, thin gaps between cells. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

### 4.4 Pose sheets

These are what the game shows. Attach `morgan_master.png` to each. Landscape format, highest resolution available. Everyone must face **right**.

**`morgan_states.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) fighting stance, fists up, knees bent; (2) stepping forward, legs wide apart; (3) mid-step, legs passing each other; (4) low crouch, still guarding; (5) jumping straight up, knees tucked; (6) fast forward dash, body leaning far forward; (7) standing guard, both forearms raised in front of the face; (8) recoiling from a punch to the head, leaning back, eyes shut. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`morgan_basics.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 3 columns and 2 rows, 6 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) jab with the watch hand; a tiny notification pops on contact, at the exact moment of contact; (2) overextended straight punch that ends further than anyone agreed, at the exact moment of contact; (3) low sweeping kick at the ankles, at the exact moment of contact; (4) rising uppercut with the tie whipping upward, at the exact moment of contact; (5) diving knee, clipboard first, at the exact moment of contact; (6) arm round the shoulder, a friendly walk, then a hip toss, at the exact moment of contact. Fully extended, extreme poses that read instantly. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`morgan_specials.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) throwing arm fully extended, having just hurled a glowing yellow sticky note, papers swirling around the body; (2) rushing forward hammering downward with a clipboard, several motion-blurred afterimages of the arm; (3) both arms spread wide like a conductor, three blank glowing calendar cards floating in an arc in front; (4) towering low-angle pose, arms raised, glowing gold bar chart columns bursting from the floor behind, one huge red arrow curving downward. Effects: warm gold energy, flying paper sheets, glowing clock hands. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`morgan_story.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 2 columns and 2 rows, 4 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) standing side-on, checking the smartwatch with a disappointed look, other hand holding a takeaway coffee; (2) taunt: holds out an imaginary microphone; (3) leaning back in a triumphant laugh, one fist raised, sheets of paper raining down; (4) lying on the back, tie over the face, one hand still holding up the smartwatch. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

**`morgan_extra.png`**

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Pose sheet: a grid of 4 columns and 2 rows, 8 full-body drawings of the same character at the same scale. The character faces the RIGHT side of the image in every pose, as in a side-view fighting game. Poses in reading order: (1) winding up for the heaviest attack, body twisted back, about to strike; (2) pulling one arm back for a quick punch; (3) crouching guard, forearms raised in front of the face; (4) knocked backwards through the air, body almost horizontal, face up; (5) lying flat on the back, dazed; (6) getting up from the floor on one knee; (7) being grabbed by the collar, off balance, startled; (8) exhausted fighting stance, shoulders dropped, breathing hard. Wide empty space between poses; nothing touches or crosses into a neighbouring pose. Feet on a level line within each row. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even lighting, one plain flat light grey background, no floor, no cast shadows. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. 3D model prompts

### 5.1 Character → `morgan.glb`

Use **image to 3D** with `morgan_master.png`, or multi-view with the turnaround. Choose A-pose, quad topology, about 15,000 polygons, 1024 px textures. Use this text only if the tool asks for a prompt or you try text to 3D:

```text
Stylized game character, full body A-pose, athletic man, late 30s, wavy brown hair, short beard, black rectangular glasses, cream rolled-sleeve dress shirt, loose burgundy tie, brown pinstripe trousers, leather shoes, black smartwatch. Slightly oversized hands with separate fingers, empty hands, mouth closed, hand-painted textures, clean simple shapes, no base, single character.
```

### 5.2 Props

Separate models, so they can be thrown, dropped and swapped.

**`morgan_clipboard.glb`**

```text
Stylized game prop, office clipboard with a brown wooden board, metal clip and a stack of blank cream paper. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

**`morgan_sticky_note.glb`**

```text
Stylized game prop, single square yellow sticky note with a slightly curled corner, thick and chunky, blank. Chunky exaggerated proportions, hand-painted textures, clean simple shapes, single object, no base, no text.
```

## 6. Voice

### 6.1 Voice design prompt

```text
Male, late 30s, warm mid-range baritone with crisp corporate diction. Sounds friendly and reasonable, with a cold threat just underneath. Controlled pace, precise consonants, a smile you can hear. Neutral international English accent. Clean studio recording.
```

Test it with:

```text
You're already late. Let's circle back... to your face. Any blockers? Besides me? Per my last email: you lose. I've assigned you every ticket. Let's review... your quarter. Next slide.
```

### 6.2 Lines to record

One file per line, named `morgan_<type>_<number>.wav`, with no music or echo.

| Type | Lines |
|---|---|
| intro | You're already late. / Let's circle back... to your face. |
| attack | Ping! / Per the timeline! / Overdue! / Deadline! |
| ultimate | Let's review... your quarter. / Next slide. |
| hurt | That was not in scope! / Ngh! Noted. |
| taunt | Any blockers? Besides me? |
| victory | Per my last email: you lose. / I've assigned you every ticket. |
| defeat | We'll... take this... offline. |
| versus | The five lines in section 3, named `morgan_vs_<opponent>.wav` |
| effort | 3 light grunts, 3 heavy grunts, 3 pain sounds, 1 long K.O. cry, 1 laugh |
