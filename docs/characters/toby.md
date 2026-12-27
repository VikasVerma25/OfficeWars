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

### How this body moves

**Toby is always about to fall over. Every move starts as an accident and ends as an attack.**

| Moment | In the game |
|---|---|
| Walk | Trips every few steps and recovers |
| Dash / back-dash | Stumbling sprint / panicked backpedal |
| Getting hit | Spins right round |
| Fall | Cartwheels and bounces twice |
| Getting up | Kips up by accident |
| After-image | Orange glow with coffee drops |
| Impact | Coffee splash |
| Power | A visible list of random tasks |
| Attitude | Happier the worse it goes |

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
| Height | 1.70 m |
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

Attach `assets/art/title.jpg` as a **style** reference only. Portrait format. Everything else depends on this image, so regenerate until it is right.

```text
Match only the art style of the attached image, not its people. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Skinny energetic adult man aged 23, light brown skin, big messy curly dark brown hair, bright wide eyes, slightly oversized sky blue button-up shirt half untucked, crooked orange clip-on tie, rolled-up denim jeans, bright orange high-top sneakers, blank visitor badge on an orange lanyard. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Even soft studio lighting, no cast shadow, one plain flat soft mint green background, no perspective distortion, whole figure visible with margin on all sides. One character only. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic.
```

### 4.2 Pose sheets

These drawings **are** the fighter in the game. Attach `toby_master.png` to each prompt. **One size, always:** Toby Hired is 1.70 m tall and is drawn exactly 1120 pixels tall in every file; the game then scales that to 442 pixels beside the others.

**`toby_move.zip`**: 8 pictures, `toby_move_1.png` to `toby_move_8.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 8 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named toby_move.zip with 8 PNG files, toby_move_1.png to toby_move_8.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) wobbly stance on tiptoe, arms out for balance, fists held wrongly with thumbs inside; (2) skipping step, one knee too high; (3) mid-step tripping over his own shoelace, arms windmilling; (4) catching himself on the other foot, delighted; (5) hiding in a ball with both hands on his head, peeking out; (6) flailing jump, limbs in every direction; (7) stumbling sprint, body far ahead of the feet; (8) backpedalling in panic, arms waving. The character wears an enormous overstuffed orange backpack in every pose.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`toby_react.zip`**: 8 pictures, `toby_react_1.png` to `toby_react_8.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 8 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named toby_react.zip with 8 PNG files, toby_react_1.png to toby_react_8.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) hiding behind his own backpack held up in front; (2) curled up behind the backpack on the floor; (3) spinning on one foot, eyes swirling, tongue out; (4) bent double, cheeks puffed, holding a coffee cup safely upright; (5) cartwheeling backward out of control through the air, head on the LEFT and feet on the RIGHT; (6) lying star-shaped on his back, thumb up, head on the LEFT and feet on the RIGHT; (7) rolling onto his knees, already smiling; (8) panting with hands on knees, still smiling. The character wears an enormous overstuffed orange backpack in every pose.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`toby_strikes_1.zip`**: 9 pictures, `toby_strikes_1_1.png` to `toby_strikes_1_9.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 9 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named toby_strikes_1.zip with 9 PNG files, toby_strikes_1_1.png to toby_strikes_1_9.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) winding up, body coiled away from the target, about to do this: quick kick that splashes coffee; (2) the exact moment of contact, limb fully extended to the right: quick kick that splashes coffee; (3) follow-through just after: quick kick that splashes coffee; (4) winding up, body coiled away from the target, about to do this: spins with the backpack, and spins himself too; (5) the exact moment of contact, limb fully extended to the right: spins with the backpack, and spins himself too; (6) follow-through just after: spins with the backpack, and spins himself too; (7) winding up, body coiled away from the target, about to do this: trips and slides feet first; (8) the exact moment of contact, limb fully extended to the right: trips and slides feet first; (9) follow-through just after: trips and slides feet first. The character wears an enormous overstuffed orange backpack in every pose. The poses belong together in rows of 3. Each row is one attack: wind-up, contact, follow-through. In every contact drawing the striking hand or foot is the part furthest to the RIGHT and the eyes look at it.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`toby_strikes_2.zip`**: 9 pictures, `toby_strikes_2_1.png` to `toby_strikes_2_9.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 9 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named toby_strikes_2.zip with 9 PNG files, toby_strikes_2_1.png to toby_strikes_2_9.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) winding up, body coiled away from the target, about to do this: accidental backflip kick; (2) the exact moment of contact, limb fully extended to the right: accidental backflip kick; (3) follow-through just after: accidental backflip kick; (4) winding up, body coiled away from the target, about to do this: cannonball, backpack first; (5) the exact moment of contact, limb fully extended to the right: cannonball, backpack first; (6) follow-through just after: cannonball, backpack first; (7) winding up, body coiled away from the target, about to do this: jumps on the opponent's back until both fall over; (8) the exact moment of contact, limb fully extended to the right: jumps on the opponent's back until both fall over; (9) follow-through just after: jumps on the opponent's back until both fall over. The character wears an enormous overstuffed orange backpack in every pose. The poses belong together in rows of 3. Each row is one attack: wind-up, contact, follow-through. In every contact drawing the striking hand or foot is the part furthest to the RIGHT and the eyes look at it. The opponent is not drawn.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`toby_specials.zip`**: 6 pictures, `toby_specials_1.png` to `toby_specials_6.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 6 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named toby_specials.zip with 6 PNG files, toby_specials_1.png to toby_specials_6.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) gathering strength for this: reading a long blank paper list that unrolls to the floor, confused, printer paper bursting behind; (2) reading a long blank paper list that unrolls to the floor, confused, printer paper bursting behind; (3) gathering strength for this: standing on top of a leaning tower of paper as it topples, arms windmilling; (4) standing on top of a leaning tower of paper as it topples, arms windmilling; (5) gathering strength for this: sprinting on the spot surrounded by orange speed lines, coffee cup in each hand, eyes wide; (6) sprinting on the spot surrounded by orange speed lines, coffee cup in each hand, eyes wide. The character wears an enormous overstuffed orange backpack in every pose. The poses belong together in rows of 2. Each row is one special move: preparation, then release.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`toby_ultimate.zip`**: 4 pictures, `toby_ultimate_1.png` to `toby_ultimate_4.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 4 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named toby_ultimate.zip with 4 PNG files, toby_ultimate_1.png to toby_ultimate_4.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) calm before this: finger pressing a giant glowing red button on a plain pedestal, innocent curious face, darkness spreading behind; (2) building up to this: finger pressing a giant glowing red button on a plain pedestal, innocent curious face, darkness spreading behind; (3) finger pressing a giant glowing red button on a plain pedestal, innocent curious face, darkness spreading behind; (4) final blow, one arm striking to the right, after this: finger pressing a giant glowing red button on a plain pedestal, innocent curious face, darkness spreading behind. The character wears an enormous overstuffed orange backpack in every pose. Four moments of one enormous final attack, in order.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`toby_story.zip`**: 4 pictures, `toby_story_1.png` to `toby_story_4.png`

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Create 4 separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named toby_story.zip with 4 PNG files, toby_story_1.png to toby_story_4.png, each 1600x1600 pixels with a real transparent background, one pose per file.

STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening.

The character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: (1) stumbling forward balancing a wobbling tray of four takeaway coffees, cheerful panic; (2) taunting: double thumbs up, backpack spills; (3) jumping high with joy, both arms up, holding a blank certificate; (4) lying buried under a pile of paper and coffee cups, one thumb up sticking out. The character wears an enormous overstuffed orange backpack in every pose.

Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers, no brand marks.

Before delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.
```

**`toby_effects.png`**

Objects and energy are drawn separately, so they can fly, spin and grow without changing the fighter's size.

```text
Match the art style of the attached image, but draw no people. Game effect sheet: 3 separate objects in one row or a neat grid, large, same visual weight, wide empty space between them. Objects in reading order: (1) enormous overstuffed bright orange backpack, bulging pockets, rolled paper sticking out; (2) cardboard tray holding four white takeaway coffee cups with brown sleeves, one tilting; (3) large glossy red dome button on a chunky grey pedestal, blank. Colors: splashing coffee, orange sparks, television static, flying printer paper. Crisp dark outlines, chunky exaggerated shapes, hand-painted, side view. The whole sheet has one plain flat soft mint green background, no gradient, no glow haze spreading into the background, no shadows. No text, no letters, no numbers, no logos, no watermark, no labels.
```

### 4.3 Expression sheet → `toby_faces.png`

Attach `toby_master.png`. Landscape format, highest resolution available.

| # | Expression | Used for |
|---|---|---|
| 1 | neutral | Calm |
| 2 | smug | Well ahead on health |
| 3 | angry | Heavy attacks, low health |
| 4 | hurt | Taking a hit |
| 5 | shocked | Launched, or facing an ultimate |
| 6 | triumphant | Own ultimate, victory |
| 7 | panic | Taunts and close-ups |
| 8 | oops | Taunts and close-ups |

```text
Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Same eye color and same accessories every time. Exaggerated, instantly readable cartoon acting. Expressions in reading order: (1) bright, eager, attentive smile; (2) proud closed-eye grin, chin up; (3) puffed cheeks, scrunched brows, trying to look tough; (4) watering eyes, wobbling mouth; (5) enormous eyes, hair standing up, mouth wide open; (6) ecstatic open-mouth cheer, sparkling eyes; (7) sweating, gritted teeth, eyes darting sideways; (8) guilty sheepish grin, shoulders up, eyes looking away. Even flat lighting, one plain flat soft mint green background, neck visible, clear gaps between heads. Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design. No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic, no labels, no numbers.
```

## 5. Voice

### 5.1 Voice design prompt

```text
Male, 23 years old, bright, breathless tenor. Fast, eager and over-enthusiastic, voice cracking when excited, sentences tumbling into each other. Always sincere, never sarcastic. Light American accent. Clean studio recording.
```

Test it with:

```text
I thought this was a training session! Hi! Which one's my desk? Am I helping? I got the job! ...Oh no. I got the job. Can I put this on my CV? What does this button do? Uh oh.
```

### 5.2 Lines to record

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
