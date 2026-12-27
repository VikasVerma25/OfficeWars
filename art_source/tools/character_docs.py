# Writes docs/characters/*.md. Edit the data here, then run from the project folder: python art_source/tools/character_docs.py
import os
OUT='docs/characters/'
STYLE="Stylized 3D video game character, modern arcade fighting game quality, painterly semi-cartoon rendering, bold readable silhouette, slightly oversized hands, expressive face, crisp dark outlines, hand-painted fabric detail, original character design"
NO="No text, no letters, no logos, no watermark, no extra limbs, no extra fingers, no cropped body parts, not photorealistic"
REF="Use the attached image as the exact character reference: same face, hair, body shape, outfit and colors"
# Exact pixels worked for Morgan's ultimate pack, where "identical scale" had failed on every sheet before it.
SIZE=("STRICT SIZE RULE: the character is exactly the same size in every file. Standing upright is exactly 1120 pixels from the soles to the top of the hair, with the soles on y=1500 and the hips centred on x=800. "
"The head is the ruler: draw the first pose, measure its head, and give every other pose a head of exactly that size. Bent, kneeling and crouching poses are lower because the body bends, never because it is drawn smaller. "
"Lying flat, the body is 1120 pixels long from hair to soles. Airborne poses keep the same head and body size and leave empty space below the feet. Raised hands and props may reach above the hair and do not count. "
"Never enlarge a small pose to fill the canvas and never shrink a wide one to fit. No zoom, no foreshortening")
C=[]
def ch(**k): C.append(k)

ch(id='morgan',data='project_manager',name='Morgan Gantt',role='Project Manager',title='The Deadline Overlord',ref=True,
 nature="Terrifyingly pleasant. Morgan never raises their voice, because the calendar does it for them. Believes every problem, including a punch in the face, is a scheduling problem.",
 traits=[("Wants","Everything delivered yesterday"),("Fears","An empty calendar and the words \"it depends\""),("Under pressure","The smile gets wider and one eye starts to twitch"),("Fighting style","Boxing mixed with presenting: straight jabs, pointing, slamming things on tables"),("Habit","Checks the watch in idle, even mid-fight")],
 rate=dict(Power=6,Speed=5,Range=8,Defence=6,Technique=5,Chaos=2),stats=(1000,55,44,'1.80 m'),
 color="warm gold energy, flying paper sheets, glowing clock hands",hexes="cream #F1EDE4, burgundy #A3202E, brown #3A2C27, gold #FFD23F",
 look="athletic man in his late 30s, swept-back wavy brown hair, short full beard, black rectangular glasses, cream dress shirt with sleeves rolled to the elbows and top button open, loose burgundy necktie, brown leather belt with silver buckle, dark brown pinstripe trousers, dark leather shoes, black smartwatch on the left wrist",
 short="athletic man, late 30s, wavy brown hair, short beard, black rectangular glasses, cream rolled-sleeve dress shirt, loose burgundy tie, brown pinstripe trousers, leather shoes, black smartwatch",
 moves=[("Light","Quick Ping","Jab with the watch hand; a tiny notification pops on contact"),("Heavy","Scope Creep Punch","Overextended straight punch that ends further than anyone agreed"),("Low","Trim the Backlog","Low sweeping kick at the ankles"),("Rising heavy","Escalation","Rising uppercut with the tie whipping upward"),("Air","Drop-in Meeting","Diving knee, clipboard first"),("Throw","Quick Sync","Arm round the shoulder, a friendly walk, then a hip toss"),
  ("Special","Deadline Notice","Throws a glowing sticky note that starts a countdown"),("Forward special","Deadline Barrage","Five rapid stamps with a clipboard; each takes time off the countdown"),("Down special","Meeting Overload","Summons three floating calendar invites that block space"),("Ultimate","Quarterly Review Apocalypse","The office becomes a giant boardroom and a red chart arrow plunges through the opponent"),("Taunt","\"Any Blockers?\"","Holds out an imaginary microphone")],
 faces=[("neutral","calm, polite, professional half-smile"),("smug","one raised eyebrow, satisfied closed-mouth grin"),("angry","bared clenched teeth, furrowed brows, one twitching eye"),("hurt","eyes squeezed shut, grimacing, glasses knocked crooked"),("shocked","wide eyes, raised brows, dropped jaw"),("triumphant","huge open-mouth laugh, eyes blazing"),("fake smile","wide forced customer-service smile with dead, unblinking eyes"),("exhausted","half-closed eyes, bags under the eyes, slack mouth")],
 poses=[("intro","standing side-on, checking the smartwatch with a disappointed look, other hand holding a takeaway coffee"),("heavy","lunging forward in a massive overextended straight right punch, tie flying behind, fierce grin"),("special_note","throwing arm fully extended, having just hurled a glowing yellow sticky note, papers swirling around the body"),("special_barrage","rushing forward hammering downward with a clipboard, several motion-blurred afterimages of the arm"),("special_meeting","both arms spread wide like a conductor, three blank glowing calendar cards floating in an arc in front"),("ultimate","towering low-angle pose, arms raised, glowing gold bar chart columns bursting from the floor behind, one huge red arrow curving downward"),("victory","leaning back in a triumphant laugh, one fist raised, sheets of paper raining down"),("defeat","lying on the back, tie over the face, one hand still holding up the smartwatch")],
 props=[("clipboard","office clipboard with a brown wooden board, metal clip and a stack of blank cream paper"),("sticky_note","single square yellow sticky note with a slightly curled corner, thick and chunky, blank")],
 voice="Male, late 30s, warm mid-range baritone with crisp corporate diction. Sounds friendly and reasonable, with a cold threat just underneath. Controlled pace, precise consonants, a smile you can hear. Neutral international English accent. Clean studio recording.",
 lines=dict(intro=["You're already late.","Let's circle back... to your face."],attack=["Ping!","Per the timeline!","Overdue!","Deadline!"],ultimate=["Let's review... your quarter.","Next slide."],hurt=["That was not in scope!","Ngh! Noted."],taunt=["Any blockers? Besides me?"],victory=["Per my last email: you lose.","I've assigned you every ticket."],defeat=["We'll... take this... offline."]),
 vs=dict(devin="Is it done yet? How about now?",polly="I scheduled over your lunch. On purpose.",regina="Can we ship it anyway?",rex="I managed your expectations. Downward.",toby="Great energy. Work the weekend."))

ch(id='devin',data='developer',name='Devin Null',role='Software Developer',title='The Production Wizard',ref=True,
 nature="Brilliant, sleep-deprived and allergic to meetings. Devin fights the way they code: elegant shortcuts now, consequences later. Only truly awake after midnight or during an outage.",
 traits=[("Wants","Four uninterrupted hours"),("Fears","\"Quick question\" and Friday deployments, which they do anyway"),("Under pressure","Goes silent, types faster, grins at things nobody else can see"),("Fighting style","Loose and slippery, capoeira meets keyboard: sudden kicks, traps, bait"),("Habit","Opens the laptop in idle, winces, closes it")],
 rate=dict(Power=5,Speed=7,Range=6,Defence=4,Technique=9,Chaos=6),stats=(1000,62,50,'1.72 m'),
 color="cyan and teal digital glitch energy, glowing code-like particles, pixel fragments",hexes="navy-violet #3D336B, teal #26D9C7, charcoal #2B2B33, black #17121A",
 look="lean athletic woman in her late 20s, messy black hair tied in a high bun with one bright teal streak falling over the forehead, light freckles, small ear piercings, dark navy-violet zip hoodie worn open with teal trim and teal drawstrings, black t-shirt, black headphones with teal glow around the neck, loose charcoal cargo trousers, chunky black sneakers, black wristband",
 short="lean woman, late 20s, messy black high bun with teal streak, freckles, open navy-violet hoodie with teal trim, black t-shirt, black and teal headphones around neck, charcoal cargo trousers, chunky black sneakers",
 moves=[("Light","Keyboard Smash","Flat-palm strike; keycaps fly on hit"),("Heavy","Laptop Slam","Two-handed swing with the closed laptop"),("Low","Null Pointer","Low spinning kick that points at nothing, then connects"),("Rising heavy","Hotfix Uppercut","Rising elbow trailing green code"),("Air","Force Push","Diving double-foot stomp"),("Throw","Rebase","Grabs, spins and drops the opponent where they weren't before"),
  ("Special","Known Issue","Leaves a glowing bug on the floor that launches whoever steps on it"),("Forward special","Infinite Loop","The opponent repeats their last move twice, wide open"),("Down special","Production Hotfix","Counter stance that reverses a strike through a screen glitch"),("Ultimate","Production Deployment","A progress bar sticks at 99%, then an energy wave throws the opponent through a corrupted world"),("Taunt","\"Works on My Machine\"","Shrugs and spins the laptop on one finger")],
 faces=[("neutral","flat, tired, unimpressed stare"),("smug","sly crooked half-smile, one narrowed eye"),("angry","gritted teeth, intense glare, flared nostrils"),("hurt","one eye shut, wincing, teeth showing"),("shocked","huge eyes, tiny pupils, mouth slightly open, as if production just went down"),("triumphant","wild wide grin, eyes lit up in teal"),("caffeinated","manic wide eyes, twitchy grin, dark circles under the eyes"),("dead-eyed","completely blank half-lidded stare, mouth a straight line")],
 poses=[("intro","hunched over an open glowing laptop held in one hand, wincing at the screen, other hand rubbing the temple"),("heavy","swinging a closed laptop two-handed like a baseball bat at full extension, body twisted, hair flying"),("special_bug","crouching low, one hand flat on the floor, a chunky glowing green cartoon beetle forming under the palm, mischievous look"),("special_loop","pointing two fingers forward, a glowing teal circular arrow ring spinning around the hand"),("special_hotfix","defensive stance with forearm raised behind a cracked translucent teal digital shield, glitch fragments flying"),("ultimate","floating slightly above the ground, typing furiously on a glowing holographic keyboard, an enormous teal energy wave building behind, hoodie billowing"),("victory","sitting on the floor against nothing, feet up, headphones on, laptop on the lap, thumbs up without looking"),("defeat","collapsed face down over an open laptop with a plain solid blue screen")],
 props=[("laptop","chunky silver laptop, slightly open, glowing teal screen, a few blank round stickers on the lid"),("bug","cute but menacing cartoon beetle, chunky body, glowing green shell split down the middle, six short legs, small angry eyes")],
 voice="Female, late 20s, low and slightly raspy alto. Dry, deadpan and tired, as if awake for thirty hours, with sudden bursts of manic excitement. Relaxed pace, mumbled endings, heavy sarcasm. Neutral North American accent. Clean studio recording.",
 lines=dict(intro=["One hundred and forty-seven notifications. Nope.","I was in the zone."],attack=["Smash!","Merge this!","Known issue!","Ship it!"],ultimate=["Deploying... on a Friday.","Ninety-nine percent..."],hurt=["Ow! Undocumented!","Segfault!"],taunt=["Works on my machine."],victory=["All tests passed. I deleted the tests.","Pushed straight to main."],defeat=["Have you tried... turning me off..."]),
 vs=dict(morgan="This meeting could have been a commit.",polly="I clicked accept without reading it.",regina="It's not a bug. It's you.",rex="You approved this budget. Regret it.",toby="Who gave you admin access?"))

ch(id='polly',data='hr_manager',name='Polly Cee',role='HR Manager',title='The Policy Enforcer',ref=False,
 nature="Gracious, immaculate and always watching. Polly remembers every birthday and every infraction. Has never lost a fight, only \"concluded a process\".",
 traits=[("Wants","Everyone to feel safe, heard and fully documented"),("Fears","Verbal agreements"),("Under pressure","Becomes even more polite; the temperature drops"),("Fighting style","Aikido with paperwork: redirects, binds, stamps"),("Habit","Straightens her jacket and makes a small tick in a folder")],
 rate=dict(Power=5,Speed=4,Range=6,Defence=9,Technique=7,Chaos=1),stats=(1050,48,44,'1.78 m'),
 color="royal blue and gold energy, glowing wax seals, ribbons of official paper",hexes="royal blue #24408E, ivory #F4EFE6, gold #D9A93A, burgundy #7A1F3D",
 look="tall elegant woman in her early 50s, deep brown skin, sleek silver-white chin-length bob, sharp cheekbones, tailored royal blue double-breasted blazer with gold buttons and strong shoulders, ivory high-neck blouse, matching royal blue wide-leg trousers, burgundy block-heel shoes, plain gold brooch shaped like a wax seal, blank ID card on a gold lanyard",
 short="tall elegant woman, early 50s, deep brown skin, silver-white chin-length bob, royal blue double-breasted blazer with gold buttons, ivory high-neck blouse, wide-leg blue trousers, burgundy block heels, gold seal brooch, gold lanyard",
 moves=[("Light","Friendly Reminder","Precise pen jab to a pressure point"),("Heavy","Policy Folder Slam","Overhead slam with an enormous ring binder"),("Low","Fine Print","Low ankle hook you should have read about"),("Rising heavy","Raise a Concern","Rising palm strike, blazer flaring"),("Air","Open Door Policy","Descending heel; a ghostly door swings open"),("Throw","Exit Interview","Calm handshake that becomes a wrist throw"),
  ("Special","POSH Notice","A sealed glowing letter homes in; with three Violations it locks the opponent's specials"),("Forward special","Calendar Invitation Trap","Marks a floor zone that roots anyone standing there when it starts"),("Down special","Mandatory Training","Seats the opponent in front of an unskippable video"),("Ultimate","Compliance Audit","Lights out; a tribunal of identical Pollys reads the opponent's most-used move, then stamps them flat"),("Taunt","\"My Door Is Always Open\"","Smiles and closes a door")],
 faces=[("neutral","serene composed smile, lips closed, attentive eyes"),("smug","slight knowing smile, chin raised, looking down"),("angry","ice-cold stare, smile completely gone, one eyebrow raised"),("hurt","offended gasp, eyes narrowed, one lock of hair out of place"),("shocked","eyes wide, lips parted, scandalised"),("triumphant","radiant gracious smile with glowing gold eyes"),("fake concern","head tilted, brows drawn up in exaggerated sympathy, cold eyes"),("wrath","terrifying calm smile, face lit from below in gold")],
 poses=[("intro","walking forward carrying a tall neat stack of blank folders, gracious smile"),("heavy","bringing an enormous blue ring binder down overhead with both hands, blazer flaring"),("special_notice","one arm elegantly extended, releasing a glowing sealed envelope with a gold wax seal, ribbons of light trailing"),("special_trap","pointing calmly at the floor where a glowing gold square zone lights up"),("special_training","gesturing like a game show host at a plain office chair with glowing gold straps"),("ultimate","seated on a high judge-like bench made of filing cabinets, raising a giant gold rubber stamp, two identical shadowy copies on either side"),("victory","writing in a folder with a fountain pen, serene smile, not looking up"),("defeat","sitting on the floor amid scattered blank papers, still straightening the blazer")],
 props=[("binder","oversized royal blue ring binder, very thick, gold metal corners, blank cover"),("sealed_letter","ivory envelope with a large gold wax seal and a short burgundy ribbon, blank"),("stamp","giant rubber stamp with a polished gold handle and blank base")],
 voice="Female, early 50s, rich velvety contralto. Impeccably polite and soothing, like a luxury airline announcement, with absolute authority. Slow, measured pace and perfect articulation. Never shouts; gets quieter when dangerous. Refined neutral British accent. Clean studio recording.",
 lines=dict(intro=["This won't go on your record. Yet.","Do take a seat."],attack=["A reminder.","Clause four!","You've been served.","Noted!"],ultimate=["Let's discuss... your conduct.","The panel has decided."],hurt=["That is a violation!","I am writing this down."],taunt=["My door is always open."],victory=["You'll receive a follow-up email. Hope you're well!","The process has concluded."],defeat=["I'll need... a witness..."]),
 vs=dict(morgan="Your team filed nine complaints. Each.",devin="Hoodies are not business casual.",regina="We admire your honesty. Stop it.",rex="Even you have a file.",toby="You're owed a contract. And an apology."))

ch(id='regina',data='qa_tester',name='Regina Ression',role='QA Tester',title='The Bug Hunter',ref=False,
 nature="Suspicious, patient and always right, which nobody enjoys. Regina assumes everything is broken and is quietly delighted when it is. Collects failures the way others collect stamps.",
 traits=[("Wants","Clear steps to reproduce"),("Fears","\"It's a small change, no need to test\""),("Under pressure","Gets calmer and starts taking notes"),("Fighting style","Fencing and pressure points: wait, observe, strike one exact spot"),("Habit","Examines the opponent through a magnifying glass")],
 rate=dict(Power=5,Speed=6,Range=5,Defence=7,Technique=9,Chaos=3),stats=(950,58,52,'1.68 m'),
 color="bright green scanner light, glowing swarm of small beetles, targeting rings",hexes="forest green #2F6B4F, mustard #D8A62B, lime glow #7CFF6B, dark plum #3A2436",
 look="wiry sharp-eyed woman in her mid 30s, warm brown skin, long black braid over one shoulder with a pencil pushed through it, round thin gold glasses, forest green utility vest with many pockets over a mustard yellow long-sleeve shirt, dark plum slim trousers, brown lace-up boots, fingerless gloves, small blank clipboard hanging from the belt",
 short="wiry woman, mid 30s, warm brown skin, long black braid with pencil, round gold glasses, forest green utility vest with pockets, mustard long-sleeve shirt, dark plum slim trousers, brown lace-up boots, fingerless gloves",
 moves=[("Light","Edge Case","Tiny, very fast fingertip poke"),("Heavy","Critical Bug Strike","One perfectly aimed lunge punch; stronger against a move she has filed"),("Low","Boundary Test","Toe tap that finds exactly where you end"),("Rising heavy","Raise Severity","Rising kick with a green arrow trail"),("Air","Smoke Test","Diving strike out of a puff of green smoke"),("Throw","Return to Sender","Spins the opponent round and pushes them back where they came from"),
  ("Special","Bug Swarm","Releases a slow glowing swarm that harasses from a new angle"),("Forward special","Regression Loop","Rewinds the opponent to where they stood a second ago"),("Down special","Cannot Reproduce","Counter stance that makes a projectile vanish"),("Ultimate","Production Blocker","Sirens, a red sky, every filed bug crawls out, then one precise tap shatters the screen"),("Taunt","\"Define Done\"","Peers through the magnifying glass, one huge eye")],
 faces=[("neutral","skeptical, one eyebrow raised, lips pressed together"),("smug","tiny satisfied smirk, eyes half closed"),("angry","sharp glare over the top of the glasses, jaw set"),("hurt","wince with one eye shut, glasses askew"),("shocked","both eyebrows up, mouth a small round shape"),("triumphant","delighted fierce grin, glasses glowing green"),("suspicious","extreme narrow-eyed squint, head pushed forward"),("fascinated","wide sparkling eyes, small excited smile, as if finding a rare insect")],
 poses=[("intro","leaning forward peering through a large magnifying glass, one eye hugely enlarged by the lens"),("heavy","perfect fencing lunge with one fist extended to a single glowing green point of impact, braid flying"),("special_swarm","arm swept outward from an open vest pocket releasing a stream of glowing green beetles"),("special_rewind","twisting one hand in the air as if turning a dial, green circular afterimages around it"),("special_vanish","calm stance, palm raised flat, a dissolving cloud of green particles in front of the hand"),("ultimate","standing still with eyes glowing green under a red sky, one finger extended about to tap, an enormous wall of beetles rising behind"),("victory","ticking a box on a blank clipboard with a pencil, small satisfied smirk"),("defeat","on hands and knees, still examining a crack in the floor through a magnifying glass")],
 props=[("magnifier","large magnifying glass with a brass rim, dark wooden handle and faint green glowing lens"),("clipboard","small dark green clipboard with a pencil on a string and blank paper")],
 voice="Female, mid 30s, clear, precise mezzo voice. Skeptical, dry and unhurried, with a slight pause before every verdict, as if checking it twice. Quietly thrilled when something breaks. Light Indian English accent. Clean studio recording.",
 lines=dict(intro=["Works on your machine? Let's see.","I have some findings."],attack=["Found one!","Edge case!","Reproduced!","Severity: high!"],ultimate=["This is a blocker.","Release... denied."],hurt=["Unexpected behaviour!","Logging that!"],taunt=["Define 'done'."],victory=["Filed as a P-zero. Status: won't fix.","As expected."],defeat=["Cannot... reproduce..."]),
 vs=dict(morgan="No, we cannot test it in production.",devin="I found forty bugs. In your stance.",polly="Your policy contradicts itself. Page nine.",rex="Your strategy fails on empty input.",toby="You broke it. I'm impressed."))

ch(id='rex',data='ceo',name='Rex Structure',role='CEO',title='The Corporate Titan',ref=False,
 nature="Enormous, charming and completely disconnected. Rex speaks only in vision statements, has never opened a door personally, and genuinely believes everyone here is family.",
 traits=[("Wants","Growth. Of what is unclear"),("Fears","Being asked what the company does"),("Under pressure","Laughs louder and blames the market"),("Fighting style","Heavyweight wrestling and golf swings, barely noticing the hits he takes"),("Habit","Adjusts his cufflinks and looks for whoever holds his coffee")],
 rate=dict(Power=10,Speed=2,Range=6,Defence=8,Technique=3,Chaos=4),stats=(1200,40,34,'2.05 m'),
 color="black marble shards, molten gold energy, falling coins",hexes="charcoal #24242B, gold #E8B23A, crimson #8E1B2A, silver #D9DCE3",
 look="gigantic barrel-chested man in his early 60s, broad shoulders, thick neck, ruddy light skin, swept-back silver mane of hair, bushy silver moustache, black three-piece pinstripe suit straining at the seams, gold waistcoat, crimson silk pocket square, gold cufflinks, heavy gold watch, huge fists with a large gold signet ring, polished black shoes",
 short="gigantic barrel-chested man, early 60s, swept-back silver hair, bushy silver moustache, black pinstripe three-piece suit, gold waistcoat, crimson pocket square, gold cufflinks and watch, huge fists, signet ring, polished black shoes",
 moves=[("Light","Dismissive Wave","Back of the hand, strong pushback"),("Heavy","Executive Punch","Massive slow punch that absorbs a hit"),("Low","Cut the Bottom Line","Stomp that shakes the floor"),("Rising heavy","Upward Trend","Golf-swing uppercut"),("Air","Top-Down Decision","Falls on the opponent, belly first"),("Throw","Golden Handshake","Crushing handshake, then a one-armed toss"),
  ("Special","Budget Cut","Giant golden scissors snip away the opponent's meter"),("Forward special","Restructuring Wave","Punches the floor and swaps both fighters' sides"),("Down special","Golden Parachute","Leaps away, then crashes down"),("Ultimate","Company-Wide Announcement","\"We're a family.\" The floor beneath the opponent is made redundant"),("Taunt","\"Think Bigger\"","Spreads his arms at nothing")],
 faces=[("neutral","confident broad smile, relaxed eyes"),("smug","chin up, eyes half closed, one side of the moustache raised"),("angry","red face, bulging eyes, bared teeth under the moustache"),("hurt","insulted disbelief, one cheek puffed"),("shocked","monocle-dropping astonishment, eyes round, mouth open under the moustache"),("triumphant","booming laugh, head thrown back, gold reflected in the eyes"),("fake sincerity","hand-on-heart look, sad brows, insincere smile"),("confused","blank smile, eyes pointing in slightly different directions, no idea what is happening")],
 poses=[("intro","arms spread wide in a grand welcome, chest out, enormous grin"),("heavy","colossal straight punch toward the viewer, giant fist in extreme foreshortening, jacket seams tearing"),("special_scissors","holding a pair of giant golden ceremonial scissors open above the head"),("special_wave","one knee down, fist driven into cracked black marble floor, gold light bursting through the cracks"),("special_parachute","high in the air beneath a small shining gold parachute, knees tucked, delighted"),("ultimate","godlike low-angle pose at a blank golden podium, arms raised, floor tiles collapsing into darkness ahead"),("victory","laughing with hands on hips while coins rain down"),("defeat","sitting stunned on the floor, hair messy, one shoe missing, still smiling")],
 props=[("scissors","giant ceremonial scissors, polished gold, chunky handles, rounded cartoon blades"),("podium","small golden speech podium with a blank front and one microphone")],
 voice="Male, early 60s, huge booming bass-baritone. Theatrical, jolly and grandiose, like a ringmaster at a shareholder meeting. Generous laughter, long dramatic pauses, zero self-awareness. Transatlantic American accent. Clean studio recording.",
 lines=dict(intro=["Welcome to the family!","Remind me, which one are you?"],attack=["Synergy!","Cut it!","Growth!","Pivot!"],ultimate=["I have an exciting announcement!","These changes are effective immediately."],hurt=["Do you know who I am?","The market did that!"],taunt=["Think bigger! No, bigger!"],victory=["I'm promoting everyone. Down.","A record quarter!"],defeat=["I'll be... spending time... with family..."]),
 vs=dict(morgan="Love the plan. Cancel it.",devin="Can we add AI to you?",polly="Surely the rules mean other people.",regina="Quality? That's what the logo is for.",toby="Fresh talent! Unpaid, I hope."))

ch(id='toby',data='intern',name='Toby Hired',role='Intern',title='The Chaos Prodigy',ref=False,
 nature="Boundlessly eager, catastrophically helpful. Toby says yes to everything, understands about half of it, and somehow lands on his feet. Every disaster is a learning opportunity.",
 traits=[("Wants","A full-time contract and a chair of his own"),("Fears","Reply-all"),("Under pressure","Panics forward"),("Fighting style","Accidental acrobatics: trips, slides and swings that all somehow connect"),("Habit","Juggles too many coffees and almost drops one")],
 rate=dict(Power=4,Speed=10,Range=4,Defence=3,Technique=4,Chaos=10),stats=(880,72,62,'1.70 m'),
 color="splashing coffee, orange sparks, television static, flying printer paper",hexes="orange #FF7A2F, sky blue #8CC8F0, denim #3C5A86, white #FAFAFA",
 look="skinny energetic adult man aged 23, light brown skin, big messy curly dark brown hair, bright wide eyes, slightly oversized sky blue button-up shirt half untucked, crooked orange clip-on tie, rolled-up denim jeans, bright orange high-top sneakers, blank visitor badge on an orange lanyard",
 short="skinny energetic adult man, age 23, light brown skin, big messy curly dark hair, oversized sky blue shirt half untucked, crooked orange tie, rolled denim jeans, orange high-top sneakers, orange lanyard",
 moves=[("Light","Free Coffee Kick","Quick kick that splashes coffee"),("Heavy","Backpack Swing","Spins with the backpack, and spins himself too"),("Low","Loose Cable","Trips and slides feet first"),("Rising heavy","Steep Learning Curve","Accidental backflip kick"),("Air","Deep End","Cannonball, backpack first"),("Throw","Onboarding Buddy","Jumps on the opponent's back until both fall over"),
  ("Special","Assigned Task","Performs the next task on a list both players can see: coffee run, printer jam, reply-all or wrong channel"),("Forward special","Stack Overflow","Climbs a tower of paper, which topples forward"),("Down special","Unpaid Overtime","Faster attacks while Stress climbs"),("Ultimate","Accidental Production Access","\"What does this button do?\" Every light in the city goes out"),("Taunt","\"Am I Helping?\"","Double thumbs up, backpack spills")],
 faces=[("neutral","bright, eager, attentive smile"),("smug","proud closed-eye grin, chin up"),("angry","puffed cheeks, scrunched brows, trying to look tough"),("hurt","watering eyes, wobbling mouth"),("shocked","enormous eyes, hair standing up, mouth wide open"),("triumphant","ecstatic open-mouth cheer, sparkling eyes"),("panic","sweating, gritted teeth, eyes darting sideways"),("oops","guilty sheepish grin, shoulders up, eyes looking away")],
 poses=[("intro","stumbling forward balancing a wobbling tray of four takeaway coffees, cheerful panic"),("heavy","spinning wildly with the giant orange backpack swung at full reach, papers flying out"),("special_task","reading a long blank paper list that unrolls to the floor, confused, printer paper bursting behind"),("special_stack","standing on top of a leaning tower of paper as it topples, arms windmilling"),("special_overtime","sprinting on the spot surrounded by orange speed lines, coffee cup in each hand, eyes wide"),("ultimate","finger pressing a giant glowing red button on a plain pedestal, innocent curious face, darkness spreading behind"),("victory","jumping high with joy, both arms up, holding a blank certificate"),("defeat","lying buried under a pile of paper and coffee cups, one thumb up sticking out")],
 props=[("backpack","enormous overstuffed bright orange backpack, bulging pockets, rolled paper sticking out"),("coffee_tray","cardboard tray holding four white takeaway coffee cups with brown sleeves, one tilting"),("red_button","large glossy red dome button on a chunky grey pedestal, blank")],
 voice="Male, 23 years old, bright, breathless tenor. Fast, eager and over-enthusiastic, voice cracking when excited, sentences tumbling into each other. Always sincere, never sarcastic. Light American accent. Clean studio recording.",
 lines=dict(intro=["I thought this was a training session!","Hi! Which one's my desk?"],attack=["Coffee!","Sorry!","On it!","Was that right?"],ultimate=["What does this button do?","Uh oh."],hurt=["Ow! Good feedback!","I'm learning!"],taunt=["Am I helping?"],victory=["I got the job! ...Oh no. I got the job.","Can I put this on my CV?"],defeat=["Is this... still paid?"]),
 vs=dict(morgan="I finished the tasks! I think. Which tasks?",devin="I fixed your code! It's all green now. The text.",polly="I signed everything! Was I meant to?",regina="I found a bug! Oh, it's me.",rex="Hi Dad! I mean sir!"))

# How each body moves. No two characters may share a line here: this is what makes them different people.
# stance, walk (3 drawings), crouch, jump, dash, back-dash, guard, crouching guard, hit high, hit low, flying, lying, getting up, tired
BODY=dict(
morgan=dict(rule="Morgan never hurries, never bounces and never bends their back. Everything is upright, straight-lined and on schedule. The calm only breaks at the very end of a move.",
 poses=["perfectly upright presenter's boxing stance, chin high, back straight, left fist forward with the smartwatch turned toward the viewer, right hand holding a clipboard against the chest",
  "brisk power walk, long straight front leg landing on the heel, chest out, left arm swinging forward",
  "power walk mid-step, legs passing, glancing down at the smartwatch",
  "power walk with the other leg landing on the heel, clipboard arm swinging forward",
  "one-knee crouch like a proposal, back still perfectly straight, clipboard raised as a shield",
  "small stiff formal hop, legs together and straight, tie and papers floating upward",
  "gliding forward on one flat foot as if on an airport walkway, body upright, one finger pointing ahead, tie streaming behind",
  "calm step backward, one index finger raised as if to say one moment please, polite smile",
  "standing guard behind a clipboard held up flat in both hands, eyes peeking over the top edge",
  "one-knee guard behind the clipboard, head tucked, tie touching the floor",
  "head snapped sideways, glasses knocked crooked, body still stubbornly upright, polite smile gone",
  "folded slightly at the waist, one hand on the stomach, other hand raising a finger in objection",
  "knocked backward through the air stiff as a plank, body straight and almost horizontal, face up, head on the LEFT and feet on the RIGHT, papers scattering",
  "lying flat on the back, arms neatly at the sides, tie over the face, head on the LEFT and feet on the RIGHT",
  "rising on one knee while straightening the necktie with both hands, furious polite smile",
  "exhausted, hair messy, tie loosened, still upright, one eye twitching, checking the watch"],
 game=[("Walk","Even heel-to-toe strides, no bob"),("Dash / back-dash","Glides without moving the legs / one polite step with a raised finger"),("Getting hit","Leans only 3 to 6 degrees and snaps back upright, where Devin whips back"),("Fall","Stiff as a plank, one heavy thud, no bounce, papers settle afterwards"),("Getting up","Straightens the tie first"),("After-image","Gold glow one step behind, with torn-off calendar pages"),("Impact","Gold clock-face burst"),("Power","The deadline countdown: every move should threaten or shorten it"),("Attitude","Smiles wider as health drops")]),
devin=dict(rule="Devin is loose, low and slippery. Weight always shifting, shortcuts everywhere, nothing by the book.",poses=[],
 game=[("Walk","Low prowl, stepping through the guard"),("Dash / back-dash","Diving lunge / tucked hop"),("Getting hit","Whips far backwards"),("Fall","Tumbles, bounces, lands face down on the laptop"),("Getting up","One hand on the floor, springs up"),("After-image","Teal glow, or red for Night-Shift Devin"),("Impact","White and gold star, flying keycaps"),("Power","Bugs on the floor and a deployment that stalls at 99%"),("Attitude","Tired until it gets dangerous, then delighted")]),
polly=dict(rule="Polly barely moves. Feet stay close together, hands do everything, and she never looks surprised for long.",
 poses=["standing tall with feet together, hands folded over a blue ring binder, serene, no fists at all","slow elegant step, toe first, blazer hem swaying","mid-step, feet crossing on one line like a catwalk","other foot placed toe first, one hand turning a page","graceful curtsey-like crouch, one knee behind the other, binder on the knee","rising straight up with ankles crossed, trousers billowing, hands still folded","sliding forward with one open palm extended as if ushering someone to a chair","turning side-on to let an attack pass, one hand behind the back","one flat palm raised in a calm stop gesture, binder held behind","low curtsey guard, palm raised to the side","cheek turned, one lock of silver hair out of place, deeply offended","hand pressed to the brooch, mouth a small shocked circle","carried backward through the air as if fainting onto a sofa, back of the hand on the forehead, head on the LEFT and feet on the RIGHT","lying on her back with ankles neatly crossed, head on the LEFT and feet on the RIGHT, binder on the chest","rising smoothly to one knee, smoothing the blazer","one hand on a hip, hair undone, terrifyingly calm smile"],
 game=[("Walk","Glides at one speed"),("Dash / back-dash","Ushering slide / side-step that lets the attack pass"),("Getting hit","Turns the cheek, barely moves"),("Fall","Slow graceful faint"),("Getting up","Rises like a lift, already composed"),("After-image","Royal blue glow, drawn out like a ribbon"),("Impact","Gold wax seal stamp"),("Power","Punishes repetition: the more a move is used, the more she has on file"),("Attitude","Politer the angrier she gets")]),
regina=dict(rule="Regina is still, then instant. She circles, studies, and hits one exact point.",
 poses=["side-on fencing stance, weight on the back foot, two fingers extended forward, other hand holding a magnifying glass near the eye","careful sideways creep, front foot testing the floor","creeping mid-step, head lowered, eyes fixed forward","back foot sliding in, braid swinging","deep squat with one hand touching the floor as if examining a footprint","light spring upward with one knee raised, braid flying straight up","explosive fencing lunge, front leg long, back arm straight behind","quick hop backward while writing on a small clipboard","forearms crossed with two fingers of each hand extended, eyes sharp over the glasses","low squat guard behind crossed forearms","glasses askew, head tipped back, still staring at the opponent","doubled over, one hand on the ribs, other hand already reaching for the pencil","spinning sideways through the air, braid wrapped around the body, head on the LEFT and feet on the RIGHT","lying on her side examining the floor, head on the LEFT and feet on the RIGHT","kneeling up while putting her glasses back on","breathing hard, braid loose, fascinated grin"],
 game=[("Walk","Uneven: creeps, stops, creeps"),("Dash / back-dash","Instant lunge / hop while taking notes"),("Getting hit","Small sharp recoil, eyes never leave the opponent"),("Fall","Spins sideways"),("Getting up","Puts her glasses on, then stands"),("After-image","Green glow with a scan line"),("Impact","Small precise target ring"),("Power","Files moves she has seen; filed moves are weaker against her"),("Attitude","More delighted the more goes wrong")]),
rex=dict(rule="Rex is a building that walks. Slow to start, impossible to stop, and pleased with himself.",
 poses=["wide heavyweight stance, chest out, thumbs in the waistcoat pockets, no guard at all","heavy step, whole body tilting to one side, foot landing flat","mid-step, huge shoulders rolling, belly leading","heavy step onto the other foot, cufflinks flashing","half squat with hands on the knees like a wrestler","enormous body barely off the ground, arms out, surprised it worked","shoulder charge, head down, tie over the shoulder","leaning back on his heels, hands raised in mock surrender, laughing","arms folded across the chest, simply taking it","squatting behind two huge forearms","jowls shaking, moustache bent, more insulted than hurt","looking down at his stomach in disbelief","toppling backward like a felled tree, arms spread, head on the LEFT and feet on the RIGHT","lying on his back like a beached whale, belly up, head on the LEFT and feet on the RIGHT, coins around","pushing himself up with both fists, face red","jacket torn, hair wild, still grinning"],
 game=[("Walk","Heavy sway, the floor shakes with each step"),("Dash / back-dash","Shoulder charge / smug lean back"),("Getting hit","Light hits don't move him at all"),("Fall","Topples like a tree, the whole screen shakes"),("Getting up","Slow, but can't be stopped"),("After-image","Black glow that breaks into marble shards"),("Impact","Shower of gold coins"),("Power","Spends and steals power bars like money"),("Attitude","Laughs at damage until he is losing")]),
toby=dict(rule="Toby is always about to fall over. Every move starts as an accident and ends as an attack.",
 poses=["wobbly stance on tiptoe, arms out for balance, fists held wrongly with thumbs inside","skipping step, one knee too high","mid-step tripping over his own shoelace, arms windmilling","catching himself on the other foot, delighted","hiding in a ball with both hands on his head, peeking out","flailing jump, limbs in every direction","stumbling sprint, body far ahead of the feet","backpedalling in panic, arms waving","hiding behind his own backpack held up in front","curled up behind the backpack on the floor","spinning on one foot, eyes swirling, tongue out","bent double, cheeks puffed, holding a coffee cup safely upright","cartwheeling backward out of control through the air, head on the LEFT and feet on the RIGHT","lying star-shaped on his back, thumb up, head on the LEFT and feet on the RIGHT","rolling onto his knees, already smiling","panting with hands on knees, still smiling"],
 game=[("Walk","Trips every few steps and recovers"),("Dash / back-dash","Stumbling sprint / panicked backpedal"),("Getting hit","Spins right round"),("Fall","Cartwheels and bounces twice"),("Getting up","Kips up by accident"),("After-image","Orange glow with coffee drops"),("Impact","Coffee splash"),("Power","A visible list of random tasks"),("Attitude","Happier the worse it goes")]))

# Wind-up, contact and follow-through for each strike. Only written out for the next fighter; the rest use their move text.
STRIKES=dict(morgan={
"Light":("left fist drawn back beside the chin, watch glowing","straight snapping jab with the watch hand, arm fully extended to the right, body upright","jab arm halfway back, already looking at the watch"),
"Heavy":("whole body coiled back, right fist far behind, clipboard dropped in mid-air, polite smile","huge overextended straight right punch, body stretched almost flat toward the right, one foot off the ground, tie flying backward","off balance on one leg after overreaching, arm still out, startled"),
"Low":("one leg lifted behind, looking down with distaste","stiff straight-legged low sweep at ankle height toward the right, upper body upright, hands behind the back","leg returning, brushing dust off the trousers"),
"Rising heavy":("dipping low with the right fist at the hip, tie hanging straight down","vertical uppercut, right arm straight up, on tiptoe, tie whipping up past the face","coming down with the arm still raised like a finished presentation"),
"Air":("in mid-air, one knee rising, clipboard lifted overhead","in mid-air, diving down to the right knee first, clipboard slamming downward","in mid-air, legs folding in, papers trailing"),
"Throw":("reaching out to the right with one open friendly arm, warm smile, as if to put it round a shoulder","hip toss, bent deep to the right, both arms sweeping an invisible person over the hip","dusting off both hands, satisfied nod")})
SPECIALS=dict(morgan=[
"writing on a glowing yellow sticky note held in the palm, sinister smile","throwing arm fully extended to the right, having just thrown the sticky note, hand empty and open",
"clipboard raised in both hands above one shoulder","charging to the right, clipboard stamping downward, body leaning forward for the first time",
"both arms crossed over the chest, eyes closed, like a conductor before the music","both arms flung wide like a conductor, chin up, tie floating"])
ULTIMATE=dict(morgan=[
"standing side-on facing right, adjusting the glasses with one finger, lenses flashing solid gold, shadowed smile",
"both arms rising from the hips to shoulder height, palms up, as if lifting the floor, hair and tie blowing upward",
"both arms thrust straight up to the sky in triumph, head back, eyes blazing gold behind the glasses, tie vertical",
"one arm slammed straight down pointing at the floor to the right, body bent forward, mouth open in a roar"])
EFFECTS=dict(morgan=["one glowing yellow sticky note, blank","brown clipboard with blank paper","round gold clock face without numbers, two hands","thick red arrow curving downward","five gold chart columns of rising height, side by side","burst of flying cream paper sheets","blank floating calendar card with a gold rim","gold star-shaped impact flash made of clock hands"])
# The background must not share a colour with the clothes. Devin's black T-shirt vanished on a dark one.
BACK=dict(morgan="medium sky blue",devin="light grey",polly="soft mint green",regina="pale pink",rex="pale sky blue",toby="soft mint green")
SPECIAL_KEYS=("Special","Forward special","Down special")

names={c['id']:c['name'] for c in C}
moods=dict(neutral="Calm",smug="Well ahead on health",angry="Heavy attacks, low health",hurt="Taking a hit",shocked="Launched, or facing an ultimate",triumphant="Own ultimate, victory")
def block(t): return "```text\n"+t+"\n```\n"
def bar(n): return "█"*n+"░"*(10-n)
low1=lambda t: t[0].lower()+t[1:]
for n,c in enumerate(C,1):
    he=c['stats']; p=c['id']; B=BODY[p]; bg=f"one plain flat {BACK[p]} background"
    s=f"# {c['name']}: {c['title']}\n\n{c['role']}. Game id `{c['data']}`. Read [the guide](README.md) first for the order of work.\n\n"
    s+=f"## 1. Nature\n\n{c['nature']}\n\n| | |\n|---|---|\n"+"".join(f"| **{a}** | {b} |\n" for a,b in c['traits'])
    s+=f"\n### How this body moves\n\n**{B['rule']}**\n\n| Moment | In the game |\n|---|---|\n"+"".join(f"| {a} | {b} |\n" for a,b in B['game'])
    s+="\n## 2. Attributes\n\n| Rating | | |\n|---|---|---|\n"+"".join(f"| {k} | `{bar(v)}` | {v} |\n" for k,v in c['rate'].items())
    s+=f"\n| Game value | {'In the game now' if n<=2 else 'Starting proposal'} |\n|---|---|\n| Health | {he[0]} |\n| Walk forward / back | {he[1]} / {he[2]} mm per frame |\n| Height | {he[3]} |\n| Outfit colours | {c['hexes']} |\n| Effects | {c['color'][0].upper()+c['color'][1:]} |\n"
    s+="\n## 3. Moves\n\n| Slot | Name | What it looks like |\n|---|---|---|\n"+"".join(f"| {a} | **{b}** | {d} |\n" for a,b,d in c['moves'])
    s+="\n### Personal lines per opponent\n\n| Against | Says |\n|---|---|\n"+"".join(f"| {names[k]} | \"{v}\" |\n" for k,v in c['vs'].items())
    att="Attach `assets/art/title.jpg`"+(" (this character is on the left)." if p=='morgan' else " (this character is on the right).") if c['ref'] else "Attach `assets/art/title.jpg` as a **style** reference only."
    lead=("Match the "+("left" if p=='morgan' else "right")+" character in the attached image exactly. ") if c['ref'] else "Match only the art style of the attached image, not its people. "
    s+=f"\n## 4. Image prompts\n\n### 4.1 Master figure → `{p}_master.png`\n\n{att} Portrait format. Everything else depends on this image, so regenerate until it is right.\n\n"
    s+=block(f"{lead}{STYLE}. {c['look'][0].upper()+c['look'][1:]}. Full body, exact front view, standing in a neutral A-pose: arms straight and 45 degrees away from the body, hands empty and open with fingers separated, feet shoulder width apart, mouth closed, neutral expression. Even soft studio lighting, no cast shadow, {bg}, no perspective distortion, whole figure visible with margin on all sides. One character only. {NO}.")
    s+=f"\n### 4.2 Pose sheets\n\nThese drawings **are** the fighter in the game. Attach `{p}_master.png` to each prompt. **One size, always:** {c['name']} is {he[3]} tall and is drawn exactly 1120 pixels tall in every file; the game then scales that to {round(float(he[3].split()[0])*260)} pixels beside the others.\n"
    bag=' The character wears an enormous overstuffed orange backpack in every pose.' if p=='toby' else ''
    def sheet(file,cols,rows,items,extra=''):
        body="; ".join(f"({i}) {t}" for i,t in enumerate(items,1))
        assert len(items)==cols*rows,(p,file,len(items))
        rows_note=f" The poses belong together in rows of {cols}." if rows>1 and extra.startswith(" Each row") else ""
        return f"\n**`{p}_{file}.zip`**: {len(items)} pictures, `{p}_{file}_1.png` to `{p}_{file}_{len(items)}.png`\n\n"+block(f"{REF}. Create {len(items)} separate full-body pose pictures of this one character for a 2D fighting game. Deliver one ZIP named {p}_{file}.zip with {len(items)} PNG files, {p}_{file}_1.png to {p}_{file}_{len(items)}.png, each 1600x1600 pixels with a real transparent background, one pose per file.\n\n{SIZE}.\n\nThe character is seen from the side and faces and looks toward the RIGHT side of the image in every pose. Poses in file order: {body}.{bag}{rows_note}{extra}\n\n{STYLE}. Even neutral lighting on the body, no coloured light, no glow and no energy effects. No floor, no shadows, no soft halo or leftover background around the figure, no checkerboard pattern. Clothes and body fully opaque. {NO}, no labels, no numbers, no brand marks.\n\nBefore delivering, measure every file against the size rule and redraw any pose that is off by more than 2%.")
    pose=dict(c['poses']); mv={a:(b,d) for a,b,d in c['moves']}
    if p=='devin':
        s+="\n**Already done:** the first set is in the game and approved. Only this sheet is still needed.\n"
        s+=sheet('extra',4,2,["swinging a plain unbranded closed silver laptop with both hands, laptop far out in front toward the right, eyes looking right at the target","pulling one arm back for a quick palm strike","crouching guard, forearms raised in front of the face","knocked backwards through the air, body almost horizontal, face up, head on the LEFT and feet on the RIGHT","tumbling upside down through the air, limbs loose","pushing up from the floor on one hand and one knee","being grabbed by the collar, off balance, startled","exhausted fighting stance, shoulders dropped, breathing hard, manic grin"])
    else:
        P=B['poses']; assert len(P)==16,p
        s+=sheet('move',4,2,P[:8])
        s+=sheet('react',4,2,P[8:])
        def three(k):
            if p in STRIKES: return list(STRIKES[p][k])
            d=low1(mv[k][1]).rstrip('.')
            return [f"winding up, body coiled away from the target, about to do this: {d}",f"the exact moment of contact, limb fully extended to the right: {d}",f"follow-through just after: {d}"]
        ext=" Each row is one attack: wind-up, contact, follow-through. In every contact drawing the striking hand or foot is the part furthest to the RIGHT and the eyes look at it."
        s+=sheet('strikes_1',3,3,three("Light")+three("Heavy")+three("Low"),ext)
        s+=sheet('strikes_2',3,3,three("Rising heavy")+three("Air")+three("Throw"),ext+" The opponent is not drawn.")
        sp=SPECIALS.get(p) or [x for k in range(3) for x in (f"gathering strength for this: {c['poses'][2+k][1]}",c['poses'][2+k][1])]
        s+=sheet('specials',2,3,sp," Each row is one special move: preparation, then release.")
        s+=sheet('ultimate',2,2,ULTIMATE.get(p) or [f"calm before this: {pose['ultimate']}",f"building up to this: {pose['ultimate']}",pose['ultimate'],f"final blow, one arm striking to the right, after this: {pose['ultimate']}"]," Four moments of one enormous final attack, in order.")
        s+=sheet('story',2,2,[pose['intro'],"taunting: "+low1(mv['Taunt'][1]),pose['victory'],pose['defeat']])
        fx=EFFECTS.get(p) or [b for a,b in c['props']]
        s+=f"\n**`{p}_effects.png`**\n\nObjects and energy are drawn separately, so they can fly, spin and grow without changing the fighter's size.\n\n"
        s+=block(f"Match the art style of the attached image, but draw no people. Game effect sheet: {len(fx)} separate objects in one row or a neat grid, large, same visual weight, wide empty space between them. Objects in reading order: "+"; ".join(f"({i}) {t}" for i,t in enumerate(fx,1))+f". Colors: {c['color']}. Crisp dark outlines, chunky exaggerated shapes, hand-painted, side view. The whole sheet has {bg}, no gradient, no glow haze spreading into the background, no shadows. No text, no letters, no numbers, no logos, no watermark, no labels.")
    s+=f"\n### 4.3 Expression sheet → `{p}_faces.png`\n\n"+("**Already done.**\n\n" if p=='devin' else f"Attach `{p}_master.png`. Landscape format, highest resolution available.\n\n")+"| # | Expression | Used for |\n|---|---|---|\n"
    s+="".join(f"| {i} | {a} | {moods.get(a,'Taunts and close-ups')} |\n" for i,(a,b) in enumerate(c['faces'],1))+"\n"
    s+=block(f"{REF}. Facial expression sheet: a grid of 4 columns and 2 rows showing the same head 8 times. Every head faces straight forward, at identical size, position and camera angle; only the eyebrows, eyes, cheeks and mouth change. Same eye color and same accessories every time. Exaggerated, instantly readable cartoon acting. Expressions in reading order: "+"; ".join(f"({i}) {b}" for i,(a,b) in enumerate(c['faces'],1))+f". Even flat lighting, {bg}, neck visible, clear gaps between heads. {STYLE}. {NO}, no labels, no numbers.")
    s+="\n## 5. Voice\n\n### 5.1 Voice design prompt\n\n"+block(c['voice'])
    L=c['lines']; prev=" ".join(L['intro']+L['taunt']+L['victory']+L['ultimate'])
    s+="\nTest it with:\n\n"+block(prev)
    s+=f"\n### 5.2 Lines to record\n\nOne file per line, named `{p}_<type>_<number>.wav`, with no music or echo.\n\n| Type | Lines |\n|---|---|\n"
    s+="".join(f"| {k} | {' / '.join(v)} |\n" for k,v in L.items())
    s+="| versus | The five lines in section 3, named `"+p+"_vs_<opponent>.wav` |\n| effort | 3 light grunts, 3 heavy grunts, 3 pain sounds, 1 long K.O. cry, 1 laugh |\n"
    open(OUT+p+'.md','w',encoding='utf-8',newline='\n').write(s)

sty=dict(morgan="Pressure with countdowns",devin="Traps and risky combos",polly="Defence and punishment",regina="Counters and precision",rex="Slow, armoured, huge damage",toby="Fast, visible randomness")
g="""# Character pack

Everything needed to generate each fighter: nature, body language, moves, expressions, and ready-to-paste prompts for images and voices.

| Fighter | Role | Plays as | Height | Main colours |
|---|---|---|---|---|
"""
g+="".join(f"| [{c['name']}]({c['id']}.md) | {c['role']} | {sty[c['id']]} | {c['stats'][3]} | {', '.join(c['hexes'].split(', ')[:2])} |\n" for c in C)
g+="""
## Every character is one of a kind

Nobody may be a repaint of somebody else. Each fighter needs their own stance, walk, dash, reaction, fall, way of getting up, power, ultimate and attitude. The test: **you should recognise them from a black silhouette, and from how they move with the sound off.** (Night-Shift Devin is the one deliberate exception: a second version of the same person.)

| | """+" | ".join(names[c['id']].split()[0] for c in C)+""" |
|---|"""+"---|"*len(C)+"\n"
for k in range(len(BODY['devin']['game'])):
    g+=f"| **{BODY['devin']['game'][k][0]}** | "+" | ".join(BODY[c['id']]['game'][k][1] for c in C)+" |\n"
g+="""
## One size

**A fighter is the same size in every drawing, whatever they are doing.** Each has a personal height, which also decides how tall they look beside the others: 260 canvas pixels for every metre.

| Fighter | Height | On the canvas, sole to hair, standing up |
|---|---|---|
"""
g+="".join(f"| {c['name']} | {c['stats'][3]} | {round(float(c['stats'][3].split()[0])*260)} px |\n" for c in C)
g+="""
Devin is approved as drawn: 458 px, because of the bun.

**In every image prompt**, for every fighter: one file per pose, 1600 x 1600, standing height exactly 1120 px from soles to hair, soles on y = 1500, hips on x = 800. The fighter's own height comes from the game, so a tall fighter is not drawn larger. The same rule goes into every ultimate pack: see `art_source/morgan/ULTIMATE_PACK_PROMPT.md`.

- Measure **every drawing on its own**, never one for the whole sheet: drawings on one sheet differed by up to 35%.
- Standing: from the soles to the top of the hair, ignoring raised hands. Lying down: along the floor. Both stay within 2.5% of the personal height, and within 1% when two drawings swap while standing still.
- Bent, kneeling or in the air: compare the head with the head in the guard.
- Corrections go in the fighter's tool (`FIT` in `art_source/tools/morgan.py`), and a test in `tests/test_look.gd` measures the finished pictures.

## Order of work

Devin and Morgan are in the game and approved. **Polly is next.**

1. **Master figure (4.1).** Regenerate until the face, outfit and hands are right.
2. **`move`, `react`, `strikes_1` and `strikes_2`** (4.2). With these four I can put the fighter in the game.
3. **`specials`, `ultimate`, `effects` and `story`** (4.2).
4. **Expression sheet (4.3).** These become the live portraits.
5. **Voice (section 5).** Any time.

Put everything in `art_source/<name>/`, for example `art_source/polly/polly_move.zip`.

## What we learned from Devin

Each of these went wrong once, and the prompts now ask for it. Check every sheet before you accept it.

| Check | Because |
|---|---|
| **The head and body are the same size in every drawing.** Lay the standing poses over each other: soles, hips and hair line up | Devin grew and shrank between moves, some of Morgan's drawings were 35% too big, and even 3.4% was visible in a pose Morgan holds while standing still |
| **Real transparency** for poses; for faces, effects and the master a flat background in a colour the clothes don't have, never dark, no gradient | Devin's black T-shirt vanished with the dark background |
| **No glow or energy on the body.** Effects go on their own sheet | Glow is cut out as half see-through and can't be moved separately |
| **At the moment of contact, the fist or foot is furthest right** and the eyes look at it | Devin's heavy attack faced away from the opponent |
| **Wind-up, contact and follow-through** for each attack | One drawing per move makes the motion snap |
| **Falling and lying: head left, feet right** | Fighters fall away from the opponent; the other way round flips mid-fall |
| **Same eye colour, earrings and wristbands** as the master | Devin's eyes were brown on one sheet and teal on another |
| **No brand marks.** Plain laptops, watches and cups | An Apple logo had to be painted out |
| Five fingers per hand, both feet visible, no writing | The game adds all text itself |

## Tips

- Always attach the master image. Text alone gives a different person each time.
- If one drawing is wrong, attach the sheet and ask to change that drawing only.
- If a tool can't manage 8 or 9 good drawings at once, ask for two or three files at a time, always with the master and the first finished pose attached. That pose is the ruler for size.
- If a tool can't make transparent files, ask for the plain background colour of the master instead. Keep one pose per file and the same measurements.
- Don't add "Street Fighter" or an artist's name to a prompt. It pulls the design towards someone else's characters.
- Use a plan that allows commercial use, and keep a note of the tool, plan and date for each file.
"""
open(OUT+'README.md','w',encoding='utf-8',newline='\n').write(g)
for c in C:
    assert len(c['moves'])==11 and len(c['faces'])==8 and len(c['poses'])==8 and len(c['vs'])==5 and c['id'] not in c['vs'],c['id']
    assert [f[0] for f in c['faces'][:6]]==list(moods),c['id']
for k in range(9): # one of a kind: no two characters may share an entry
    v=[BODY[c['id']]['game'][k][1] for c in C]; assert len(set(v))==len(v),v
allp=[x for c in C for x in BODY[c['id']]['poses']]; assert len(set(allp))==len(allp)
for c in C: # the size rule reaches every pose prompt of every fighter
    t=open(OUT+c['id']+'.md',encoding='utf-8').read(); n=1 if c['id']=='devin' else 7
    assert t.count(SIZE)==n and t.count('1600x1600')==n,(c['id'],t.count(SIZE))
