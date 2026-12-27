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

### How this body moves

**Morgan never hurries, never bounces and never bends their back. Everything is upright, straight-lined and on schedule. The calm only breaks at the very end of a move.**

| Moment | In the game |
|---|---|
| Walk | Even heel-to-toe strides, no bob |
| Dash / back-dash | Glides without moving the legs / one polite step with a raised finger |
| Getting hit | Leans only 3 to 6 degrees and snaps back upright, where Devin whips back |
| Fall | Stiff as a plank, one heavy thud, no bounce, papers settle afterwards |
| Getting up | Straightens the tie first |
| After-image | Gold glow one step behind, with torn-off calendar pages |
| Impact | Gold clock-face burst |
| Power | The deadline countdown: every move should threaten or shorten it |
| Attitude | Smiles wider as health drops |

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
| Height | 1.80 m |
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
Match the left character in the attached image exactly. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Athletic man in his late 30s, swept-back wavy brown hair, short full beard, black rectangular glasses, cream dress shirt with sleeves rolled to the elbows and top button open, loose burgundy necktie, brown leather belt with silver buckle, dark brown pinstripe trousers, dark leather shoes, black smartwatch on the left wrist. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Even soft studio lighting, no cast shadow, one plain flat medium sky blue background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Pose sheets

These drawings **are** the fighter in the game. Attach `morgan_master.png` to each prompt. **One size, always:** Morgan Gantt is 1.80 m tall and is drawn exactly 1120 pixels tall in every file; the game then scales that to 468 pixels beside the others.

**`morgan_move.zip`**: 8 pictures, `morgan_move_1.png` to `morgan_move_8.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 8 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named morgan_move.zip with 8 PNG files, morgan_move_1.png to morgan_move_8.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) perfectly upright presenter's boxing stance, chin high, back straight, left fist forward with the smartwatch turned toward the viewer, right hand holding a clipboard against the chest; (2) brisk power walk, long straight front leg landing on the heel, chest out, left arm swinging forward; (3) power walk mid-step, legs passing, glancing down at the smartwatch; (4) power walk with the other leg landing on the heel, clipboard arm swinging forward; (5) one-knee crouch like a proposal, back still perfectly straight, clipboard raised as a shield; (6) small stiff formal hop, legs together and straight, tie and papers floating upward; (7) gliding forward on one flat foot as if on an airport walkway, body upright, one finger pointing ahead, tie streaming behind; (8) calm step backward, one index finger raised as if to say one moment please, polite smile.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`morgan_react.zip`**: 8 pictures, `morgan_react_1.png` to `morgan_react_8.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 8 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named morgan_react.zip with 8 PNG files, morgan_react_1.png to morgan_react_8.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) standing guard behind a clipboard held up flat in both hands, eyes peeking over the top edge; (2) one-knee guard behind the clipboard, head tucked, tie touching the floor; (3) head snapped sideways, glasses knocked crooked, body still stubbornly upright, polite smile gone; (4) folded slightly at the waist, one hand on the stomach, other hand raising a finger in objection; (5) knocked backward through the air stiff as a plank, body straight and almost horizontal, face up, head on the LEFT and feet on the RIGHT, papers scattering; (6) lying flat on the back, arms neatly at the sides, tie over the face, head on the LEFT and feet on the RIGHT; (7) rising on one knee while straightening the necktie with both hands, furious polite smile; (8) exhausted, hair messy, tie loosened, still upright, one eye twitching, checking the watch.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`morgan_strikes_1.zip`**: 9 pictures, `morgan_strikes_1_1.png` to `morgan_strikes_1_9.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 9 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named morgan_strikes_1.zip with 9 PNG files, morgan_strikes_1_1.png to morgan_strikes_1_9.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) left fist drawn back beside the chin, watch glowing; (2) straight snapping jab with the watch hand, arm fully extended to the right, body upright; (3) jab arm halfway back, already looking at the watch; (4) whole body coiled back, right fist far behind, clipboard dropped in mid-air, polite smile; (5) huge overextended straight right punch, body stretched almost flat toward the right, one foot off the ground, tie flying backward; (6) off balance on one leg after overreaching, arm still out, startled; (7) one leg lifted behind, looking down with distaste; (8) stiff straight-legged low sweep at ankle height toward the right, upper body upright, hands behind the back; (9) leg returning, brushing dust off the trousers. The poses belong together in rows of 3. Each row is one attack: wind-up, contact, follow-through. In every contact drawing the striking hand or foot is the part furthest to the RIGHT and the eyes look at it.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`morgan_strikes_2.zip`**: 9 pictures, `morgan_strikes_2_1.png` to `morgan_strikes_2_9.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 9 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named morgan_strikes_2.zip with 9 PNG files, morgan_strikes_2_1.png to morgan_strikes_2_9.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) dipping low with the right fist at the hip, tie hanging straight down; (2) vertical uppercut, right arm straight up, on tiptoe, tie whipping up past the face; (3) coming down with the arm still raised like a finished presentation; (4) in mid-air, one knee rising, clipboard lifted overhead; (5) in mid-air, diving down to the right knee first, clipboard slamming downward; (6) in mid-air, legs folding in, papers trailing; (7) reaching out to the right with one open friendly arm, warm smile, as if to put it round a shoulder; (8) hip toss, bent deep to the right, both arms sweeping an invisible person over the hip; (9) dusting off both hands, satisfied nod. The poses belong together in rows of 3. Each row is one attack: wind-up, contact, follow-through. In every contact drawing the striking hand or foot is the part furthest to the RIGHT and the eyes look at it. The opponent is not drawn.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`morgan_specials.zip`**: 6 pictures, `morgan_specials_1.png` to `morgan_specials_6.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 6 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named morgan_specials.zip with 6 PNG files, morgan_specials_1.png to morgan_specials_6.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) writing on a glowing yellow sticky note held in the palm, sinister smile; (2) throwing arm fully extended to the right, having just thrown the sticky note, hand empty and open; (3) clipboard raised in both hands above one shoulder; (4) charging to the right, clipboard stamping downward, body leaning forward for the first time; (5) both arms crossed over the chest, eyes closed, like a conductor before the music; (6) both arms flung wide like a conductor, chin up, tie floating. The poses belong together in rows of 2. Each row is one special move: preparation, then release.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`morgan_ultimate.zip`**: 4 pictures, `morgan_ultimate_1.png` to `morgan_ultimate_4.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 4 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named morgan_ultimate.zip with 4 PNG files, morgan_ultimate_1.png to morgan_ultimate_4.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) standing side-on facing right, adjusting the glasses with one finger, lenses flashing solid gold, shadowed smile; (2) both arms rising from the hips to shoulder height, palms up, as if lifting the floor, hair and tie blowing upward; (3) both arms thrust straight up to the sky in triumph, head back, eyes blazing gold behind the glasses, tie vertical; (4) one arm slammed straight down pointing at the floor to the right, body bent forward, mouth open in a roar. Four moments of one enormous final attack, in order.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`morgan_story.zip`**: 4 pictures, `morgan_story_1.png` to `morgan_story_4.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 4 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named morgan_story.zip with 4 PNG files, morgan_story_1.png to morgan_story_4.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) standing side-on, checking the smartwatch with a disappointed look, other hand holding a takeaway coffee; (2) taunting: holds out an imaginary microphone; (3) leaning back in a triumphant laugh, one fist raised, sheets of paper raining down; (4) lying on the back, tie over the face, one hand still holding up the smartwatch.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`morgan_effects.png`**

Objects and energy are drawn separately, so they can fly, spin and grow without changing the fighter's size.

```text
Match the art style of the attached image, but draw no people. Game effect sheet: 8 separate objects in one row or a neat grid, large, same visual weight, wide empty space between them. Objects in reading order: (1) one glowing yellow sticky note, blank; (2) brown clipboard with blank paper; (3) round gold clock face without numbers, two hands; (4) thick red arrow curving downward; (5) five gold chart columns of rising height, side by side; (6) burst of flying cream paper sheets; (7) blank floating calendar card with a gold rim; (8) gold star-shaped impact flash made of clock hands. Colors: warm gold energy, flying paper sheets, glowing clock hands. Crisp dark outlines, chunky exaggerated shapes, hand-painted, side view. The whole sheet has one plain flat medium sky blue background, no gradient, no glow haze spreading into the background, no shadows. No text, no letters, no numbers, no logos, no watermark, no labels.
```

### 4.3 Expression sheet → `morgan_faces.png`

Attach `morgan_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Calm |
| 2 | smug | Well ahead on health |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, or facing an ultimate |
| 6 | triumphant | Own ultimate, victory |
| 7 | fake smile | Taunts and close-ups |
| 8 | exhausted | Taunts and close-ups |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Same eye color and same accessories every time. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) calm, polite, professional half-smile; (2) one raised eyebrow, satisfied closed-mouth grin; (3) bared clenched teeth, furrowed brows, one twitching eye; (4) eyes squeezed shut, grimacing, glasses knocked crooked; (5) wide eyes, raised brows, dropped jaw; (6) huge open-mouth laugh, eyes blazing; (7) wide forced customer-service smile with dead, unblinking eyes; (8) half-closed eyes, bags under the eyes, slack mouth. Even flat lighting, one plain flat medium sky blue background, neck visible, clear gaps between heads. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. Voice

### 5.1 Voice design prompt

```text
Male, late 30s, warm mid-range baritone with crisp corporate diction. Sounds friendly and reasonable, with a cold threat just underneath. Controlled pace, precise consonants, a smile you can hear. Neutral international English accent. Clean studio recording.
```

Test it with:

```text
You're already late. Let's circle back... to your face. Any blockers? Besides me? Per my last email: you lose. I've assigned you every ticket. Let's review... your quarter. Next slide.
```

### 5.2 Lines to record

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
