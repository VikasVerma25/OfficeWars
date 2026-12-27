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

### How this body moves

**Regina is still, then instant. She circles, studies, and hits one exact point.**

| Moment | In the game |
|---|---|
| Walk | Uneven: creeps, stops, creeps |
| Dash / back-dash | Instant lunge / hop while taking notes |
| Getting hit | Small sharp recoil, eyes never leave the opponent |
| Fall | Spins sideways |
| Getting up | Puts her glasses on, then stands |
| After-image | Green glow with a scan line |
| Impact | Small precise target ring |
| Power | Files moves she has seen; filed moves are weaker against her |
| Attitude | More delighted the more goes wrong |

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
| Height | 1.68 m |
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
Match only the art style of the attached image, not its people. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Wiry sharp-eyed woman in her mid 30s, warm brown skin, long black braid over one shoulder with a pencil pushed through it, round thin gold glasses, forest green utility vest with many pockets over a mustard yellow long-sleeve shirt, dark plum slim trousers, brown lace-up boots, fingerless gloves, small blank clipboard hanging from the belt. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Even soft studio lighting, no cast shadow, one plain flat pale pink background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Pose sheets

These drawings **are** the fighter in the game. Attach `regina_master.png` to each prompt. **One size, always:** Regina Ression is 1.68 m tall and is drawn exactly 1120 pixels tall in every file; the game then scales that to 437 pixels beside the others.

**`regina_move.zip`**: 8 pictures, `regina_move_1.png` to `regina_move_8.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 8 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named regina_move.zip with 8 PNG files, regina_move_1.png to regina_move_8.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) side-on fencing stance, weight on the back foot, two fingers extended forward, other hand holding a magnifying glass near the eye; (2) careful sideways creep, front foot testing the floor; (3) creeping mid-step, head lowered, eyes fixed forward; (4) back foot sliding in, braid swinging; (5) deep squat with one hand touching the floor as if examining a footprint; (6) light spring upward with one knee raised, braid flying straight up; (7) explosive fencing lunge, front leg long, back arm straight behind; (8) quick hop backward while writing on a small clipboard.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`regina_react.zip`**: 8 pictures, `regina_react_1.png` to `regina_react_8.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 8 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named regina_react.zip with 8 PNG files, regina_react_1.png to regina_react_8.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) forearms crossed with two fingers of each hand extended, eyes sharp over the glasses; (2) low squat guard behind crossed forearms; (3) glasses askew, head tipped back, still staring at the opponent; (4) doubled over, one hand on the ribs, other hand already reaching for the pencil; (5) spinning sideways through the air, braid wrapped around the body, head on the LEFT and feet on the RIGHT; (6) lying on her side examining the floor, head on the LEFT and feet on the RIGHT; (7) kneeling up while putting her glasses back on; (8) breathing hard, braid loose, fascinated grin.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`regina_strikes_1.zip`**: 9 pictures, `regina_strikes_1_1.png` to `regina_strikes_1_9.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 9 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named regina_strikes_1.zip with 9 PNG files, regina_strikes_1_1.png to regina_strikes_1_9.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) winding up, body coiled away from the target, about to do this: tiny, very fast fingertip poke; (2) the exact moment of contact, limb fully extended to the right: tiny, very fast fingertip poke; (3) follow-through just after: tiny, very fast fingertip poke; (4) winding up, body coiled away from the target, about to do this: one perfectly aimed lunge punch; stronger against a move she has filed; (5) the exact moment of contact, limb fully extended to the right: one perfectly aimed lunge punch; stronger against a move she has filed; (6) follow-through just after: one perfectly aimed lunge punch; stronger against a move she has filed; (7) winding up, body coiled away from the target, about to do this: toe tap that finds exactly where you end; (8) the exact moment of contact, limb fully extended to the right: toe tap that finds exactly where you end; (9) follow-through just after: toe tap that finds exactly where you end. The poses belong together in rows of 3. Each row is one attack: wind-up, contact, follow-through. In every contact drawing the striking hand or foot is the part furthest to the RIGHT and the eyes look at it.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`regina_strikes_2.zip`**: 9 pictures, `regina_strikes_2_1.png` to `regina_strikes_2_9.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 9 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named regina_strikes_2.zip with 9 PNG files, regina_strikes_2_1.png to regina_strikes_2_9.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) winding up, body coiled away from the target, about to do this: rising kick with a green arrow trail; (2) the exact moment of contact, limb fully extended to the right: rising kick with a green arrow trail; (3) follow-through just after: rising kick with a green arrow trail; (4) winding up, body coiled away from the target, about to do this: diving strike out of a puff of green smoke; (5) the exact moment of contact, limb fully extended to the right: diving strike out of a puff of green smoke; (6) follow-through just after: diving strike out of a puff of green smoke; (7) winding up, body coiled away from the target, about to do this: spins the opponent round and pushes them back where they came from; (8) the exact moment of contact, limb fully extended to the right: spins the opponent round and pushes them back where they came from; (9) follow-through just after: spins the opponent round and pushes them back where they came from. The poses belong together in rows of 3. Each row is one attack: wind-up, contact, follow-through. In every contact drawing the striking hand or foot is the part furthest to the RIGHT and the eyes look at it. The opponent is not drawn.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`regina_specials.zip`**: 6 pictures, `regina_specials_1.png` to `regina_specials_6.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 6 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named regina_specials.zip with 6 PNG files, regina_specials_1.png to regina_specials_6.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) gathering strength for this: arm swept outward from an open vest pocket releasing a stream of glowing green beetles; (2) arm swept outward from an open vest pocket releasing a stream of glowing green beetles; (3) gathering strength for this: twisting one hand in the air as if turning a dial, green circular afterimages around it; (4) twisting one hand in the air as if turning a dial, green circular afterimages around it; (5) gathering strength for this: calm stance, palm raised flat, a dissolving cloud of green particles in front of the hand; (6) calm stance, palm raised flat, a dissolving cloud of green particles in front of the hand. The poses belong together in rows of 2. Each row is one special move: preparation, then release.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`regina_ultimate.zip`**: 4 pictures, `regina_ultimate_1.png` to `regina_ultimate_4.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 4 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named regina_ultimate.zip with 4 PNG files, regina_ultimate_1.png to regina_ultimate_4.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) calm before this: standing still with eyes glowing green under a red sky, one finger extended about to tap, an enormous wall of beetles rising behind; (2) building up to this: standing still with eyes glowing green under a red sky, one finger extended about to tap, an enormous wall of beetles rising behind; (3) standing still with eyes glowing green under a red sky, one finger extended about to tap, an enormous wall of beetles rising behind; (4) final blow, one arm striking to the right, after this: standing still with eyes glowing green under a red sky, one finger extended about to tap, an enormous wall of beetles rising behind. Four moments of one enormous final attack, in order.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`regina_story.zip`**: 4 pictures, `regina_story_1.png` to `regina_story_4.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 4 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named regina_story.zip with 4 PNG files, regina_story_1.png to regina_story_4.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) leaning forward peering through a large magnifying glass, one eye hugely enlarged by the lens; (2) taunting: peers through the magnifying glass, one huge eye; (3) ticking a box on a blank clipboard with a pencil, small satisfied smirk; (4) on hands and knees, still examining a crack in the floor through a magnifying glass.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`regina_effects.png`**

Objects and energy are drawn separately, so they can fly, spin and grow without changing the fighter's size.

```text
Match the art style of the attached image, but draw no people. Game effect sheet: 2 separate objects in one row or a neat grid, large, same visual weight, wide empty space between them. Objects in reading order: (1) large magnifying glass with a brass rim, dark wooden handle and faint green glowing lens; (2) small dark green clipboard with a pencil on a string and blank paper. Colors: bright green scanner light, glowing swarm of small beetles, targeting rings. Crisp dark outlines, chunky exaggerated shapes, hand-painted, side view. The whole sheet has one plain flat pale pink background, no gradient, no glow haze spreading into the background, no shadows. No text, no letters, no numbers, no logos, no watermark, no labels.
```

### 4.3 Expression sheet → `regina_faces.png`

Attach `regina_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Calm |
| 2 | smug | Well ahead on health |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, or facing an ultimate |
| 6 | triumphant | Own ultimate, victory |
| 7 | suspicious | Taunts and close-ups |
| 8 | fascinated | Taunts and close-ups |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Same eye color and same accessories every time. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) skeptical, one eyebrow raised, lips pressed together; (2) tiny satisfied smirk, eyes half closed; (3) sharp glare over the top of the glasses, jaw set; (4) wince with one eye shut, glasses askew; (5) both eyebrows up, mouth a small round shape; (6) delighted fierce grin, glasses glowing green; (7) extreme narrow-eyed squint, head pushed forward; (8) wide sparkling eyes, small excited smile, as if finding a rare insect. Even flat lighting, one plain flat pale pink background, neck visible, clear gaps between heads. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. Voice

### 5.1 Voice design prompt

```text
Female, mid 30s, clear, precise mezzo voice. Skeptical, dry and unhurried, with a slight pause before every verdict, as if checking it twice. Quietly thrilled when something breaks. Light Indian English accent. Clean studio recording.
```

Test it with:

```text
Works on your machine? Let's see. I have some findings. Define 'done'. Filed as a P-zero. Status: won't fix. As expected. This is a blocker. Release... denied.
```

### 5.2 Lines to record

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
