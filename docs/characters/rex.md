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

### How this body moves

**Rex is a building that walks. Slow to start, impossible to stop, and pleased with himself.**

| Moment | In the game |
|---|---|
| Walk | Heavy sway, the floor shakes with each step |
| Dash / back-dash | Shoulder charge / smug lean back |
| Getting hit | Light hits don't move him at all |
| Fall | Topples like a tree, the whole screen shakes |
| Getting up | Slow, but can't be stopped |
| After-image | Black glow that breaks into marble shards |
| Impact | Shower of gold coins |
| Power | Spends and steals power bars like money |
| Attitude | Laughs at damage until he is losing |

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
| Height | 2.05 m |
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
Match only the art style of the attached image, not its people. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Gigantic barrel-chested man in his early 60s, broad shoulders, thick neck, ruddy light skin, swept-back silver mane of hair, bushy silver moustache, black three-piece pinstripe suit straining at the seams, gold waistcoat, crimson silk pocket square, gold cufflinks, heavy gold watch, huge fists with a large gold signet ring, polished black shoes. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Even soft studio lighting, no cast shadow, one plain flat pale sky blue background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Pose sheets

These drawings **are** the fighter in the game. Attach `rex_master.png` to each prompt. **One size, always:** Rex Structure is 2.05 m tall and is drawn exactly 1120 pixels tall in every file; the game then scales that to 533 pixels beside the others.

**`rex_move.zip`**: 8 pictures, `rex_move_1.png` to `rex_move_8.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 8 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named rex_move.zip with 8 PNG files, rex_move_1.png to rex_move_8.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) wide heavyweight stance, chest out, thumbs in the waistcoat pockets, no guard at all; (2) heavy step, whole body tilting to one side, foot landing flat; (3) mid-step, huge shoulders rolling, belly leading; (4) heavy step onto the other foot, cufflinks flashing; (5) half squat with hands on the knees like a wrestler; (6) enormous body barely off the ground, arms out, surprised it worked; (7) shoulder charge, head down, tie over the shoulder; (8) leaning back on his heels, hands raised in mock surrender, laughing.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`rex_react.zip`**: 8 pictures, `rex_react_1.png` to `rex_react_8.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 8 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named rex_react.zip with 8 PNG files, rex_react_1.png to rex_react_8.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) arms folded across the chest, simply taking it; (2) squatting behind two huge forearms; (3) jowls shaking, moustache bent, more insulted than hurt; (4) looking down at his stomach in disbelief; (5) toppling backward like a felled tree, arms spread, head on the LEFT and feet on the RIGHT; (6) lying on his back like a beached whale, belly up, head on the LEFT and feet on the RIGHT, coins around; (7) pushing himself up with both fists, face red; (8) jacket torn, hair wild, still grinning.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`rex_strikes_1.zip`**: 9 pictures, `rex_strikes_1_1.png` to `rex_strikes_1_9.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 9 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named rex_strikes_1.zip with 9 PNG files, rex_strikes_1_1.png to rex_strikes_1_9.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) winding up, body coiled away from the target, about to do this: back of the hand, strong pushback; (2) the exact moment of contact, limb fully extended to the right: back of the hand, strong pushback; (3) follow-through just after: back of the hand, strong pushback; (4) winding up, body coiled away from the target, about to do this: massive slow punch that absorbs a hit; (5) the exact moment of contact, limb fully extended to the right: massive slow punch that absorbs a hit; (6) follow-through just after: massive slow punch that absorbs a hit; (7) winding up, body coiled away from the target, about to do this: stomp that shakes the floor; (8) the exact moment of contact, limb fully extended to the right: stomp that shakes the floor; (9) follow-through just after: stomp that shakes the floor. The poses belong together in rows of 3. Each row is one attack: wind-up, contact, follow-through. In every contact drawing the striking hand or foot is the part furthest to the RIGHT and the eyes look at it.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`rex_strikes_2.zip`**: 9 pictures, `rex_strikes_2_1.png` to `rex_strikes_2_9.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 9 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named rex_strikes_2.zip with 9 PNG files, rex_strikes_2_1.png to rex_strikes_2_9.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) winding up, body coiled away from the target, about to do this: golf-swing uppercut; (2) the exact moment of contact, limb fully extended to the right: golf-swing uppercut; (3) follow-through just after: golf-swing uppercut; (4) winding up, body coiled away from the target, about to do this: falls on the opponent, belly first; (5) the exact moment of contact, limb fully extended to the right: falls on the opponent, belly first; (6) follow-through just after: falls on the opponent, belly first; (7) winding up, body coiled away from the target, about to do this: crushing handshake, then a one-armed toss; (8) the exact moment of contact, limb fully extended to the right: crushing handshake, then a one-armed toss; (9) follow-through just after: crushing handshake, then a one-armed toss. The poses belong together in rows of 3. Each row is one attack: wind-up, contact, follow-through. In every contact drawing the striking hand or foot is the part furthest to the RIGHT and the eyes look at it. The opponent is not drawn.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`rex_specials.zip`**: 6 pictures, `rex_specials_1.png` to `rex_specials_6.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 6 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named rex_specials.zip with 6 PNG files, rex_specials_1.png to rex_specials_6.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) gathering strength for this: holding a pair of giant golden ceremonial scissors open above the head; (2) holding a pair of giant golden ceremonial scissors open above the head; (3) gathering strength for this: one knee down, fist driven into cracked black marble floor, gold light bursting through the cracks; (4) one knee down, fist driven into cracked black marble floor, gold light bursting through the cracks; (5) gathering strength for this: high in the air beneath a small shining gold parachute, knees tucked, delighted; (6) high in the air beneath a small shining gold parachute, knees tucked, delighted. The poses belong together in rows of 2. Each row is one special move: preparation, then release.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`rex_ultimate.zip`**: 4 pictures, `rex_ultimate_1.png` to `rex_ultimate_4.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 4 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named rex_ultimate.zip with 4 PNG files, rex_ultimate_1.png to rex_ultimate_4.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) calm before this: godlike low-angle pose at a blank golden podium, arms raised, floor tiles collapsing into darkness ahead; (2) building up to this: godlike low-angle pose at a blank golden podium, arms raised, floor tiles collapsing into darkness ahead; (3) godlike low-angle pose at a blank golden podium, arms raised, floor tiles collapsing into darkness ahead; (4) final blow, one arm striking to the right, after this: godlike low-angle pose at a blank golden podium, arms raised, floor tiles collapsing into darkness ahead. Four moments of one enormous final attack, in order.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`rex_story.zip`**: 4 pictures, `rex_story_1.png` to `rex_story_4.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 4 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named rex_story.zip with 4 PNG files, rex_story_1.png to rex_story_4.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) arms spread wide in a grand welcome, chest out, enormous grin; (2) taunting: spreads his arms at nothing; (3) laughing with hands on hips while coins rain down; (4) sitting stunned on the floor, hair messy, one shoe missing, still smiling.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`rex_effects.png`**

Objects and energy are drawn separately, so they can fly, spin and grow without changing the fighter's size.

```text
Match the art style of the attached image, but draw no people. Game effect sheet: 2 separate objects in one row or a neat grid, large, same visual weight, wide empty space between them. Objects in reading order: (1) giant ceremonial scissors, polished gold, chunky handles, rounded cartoon blades; (2) small golden speech podium with a blank front and one microphone. Colors: black marble shards, molten gold energy, falling coins. Crisp dark outlines, chunky exaggerated shapes, hand-painted, side view. The whole sheet has one plain flat pale sky blue background, no gradient, no glow haze spreading into the background, no shadows. No text, no letters, no numbers, no logos, no watermark, no labels.
```

### 4.3 Expression sheet → `rex_faces.png`

Attach `rex_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Calm |
| 2 | smug | Well ahead on health |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, or facing an ultimate |
| 6 | triumphant | Own ultimate, victory |
| 7 | fake sincerity | Taunts and close-ups |
| 8 | confused | Taunts and close-ups |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Same eye color and same accessories every time. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) confident broad smile, relaxed eyes; (2) chin up, eyes half closed, one side of the moustache raised; (3) red face, bulging eyes, bared teeth under the moustache; (4) insulted disbelief, one cheek puffed; (5) monocle-dropping astonishment, eyes round, mouth open under the moustache; (6) booming laugh, head thrown back, gold reflected in the eyes; (7) hand-on-heart look, sad brows, insincere smile; (8) blank smile, eyes pointing in slightly different directions, no idea what is happening. Even flat lighting, one plain flat pale sky blue background, neck visible, clear gaps between heads. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. Voice

### 5.1 Voice design prompt

```text
Male, early 60s, huge booming bass-baritone. Theatrical, jolly and grandiose, like a ringmaster at a shareholder meeting. Generous laughter, long dramatic pauses, zero self-awareness. Transatlantic American accent. Clean studio recording.
```

Test it with:

```text
Welcome to the family! Remind me, which one are you? Think bigger! No, bigger! I'm promoting everyone. Down. A record quarter! I have an exciting announcement! These changes are effective immediately.
```

### 5.2 Lines to record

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
