# Character pack

Everything needed to generate each fighter: nature, attributes, moves, expressions, and ready-to-paste prompts for images, 3D models and voices.

| Fighter | Role | Plays as | Height | Main colours |
|---|---|---|---|---|
| [Morgan Gantt](morgan.md) | Project Manager | Pressure with countdowns | 1.80 m | cream #F1EDE4, burgundy #A3202E |
| [Devin Null](devin.md) | Software Developer | Traps and risky combos | 1.72 m | navy-violet #3D336B, teal #26D9C7 |
| [Polly Cee](polly.md) | HR Manager | Defence and punishment | 1.78 m | royal blue #24408E, ivory #F4EFE6 |
| [Regina Ression](regina.md) | QA Tester | Counters and precision | 1.68 m | forest green #2F6B4F, mustard #D8A62B |
| [Rex Structure](rex.md) | CEO | Slow, armoured, huge damage | 2.05 m | charcoal #24242B, gold #E8B23A |
| [Toby Hired](toby.md) | Intern | Fast, visible randomness | 1.70 m | orange #FF7A2F, sky blue #8CC8F0 |

## Order of work

Devin's drawings are in the game. **Morgan is next:** steps 1 to 3.

1. **Master figure (4.1).** Regenerate until the face, outfit and hands are right.
2. **Pose sheets (4.4).** Put them in `art_source/<name>/`.
3. **Expression sheet (4.3).** These become the live portraits next to the health bar.
4. **Props and voice.** Any time after step 1.
5. **3D model (section 5).** Not needed: the game uses the drawings.

## Check every picture before using it

- Five fingers per hand, separated, and nothing held.
- Arms clear of the body. Touching parts fuse together in 3D.
- Both feet fully visible.
- Master: exact front view, not three-quarter.
- Pose sheets: everyone faces right, with clear space between poses.
- Laptops and other props are plain. AI tools like to add real brand logos, which can't be published.
- Eye colour, earrings and other small details match the master.
- Same outfit details as the master.
- No writing anywhere. The game adds text itself.

## Tips

- Always attach the master image. Text alone gives a different person each time.
- If one expression is wrong, attach the sheet and ask to change that face only.
- If a tool ignores "no text", crop or repaint the writing. It ends up in the texture otherwise.
- Don't add "Street Fighter" or an artist's name to a prompt. It pulls the design towards someone else's characters.
- Use a plan that allows commercial use, and keep a note of the tool, plan and date for each file.

## Where files go

`art_source/<name>/`, for example `art_source/morgan/morgan_master.png`. Godot ignores that folder; I move finished assets into the game.

## How expressions reach the game

The portraits beside the health bars change with the fight: neutral, smug when well ahead, angry on heavy attacks or low health, hurt when hit, shocked when launched, and triumphant after a win. The two personal expressions are kept for taunts, banter and close-ups.
