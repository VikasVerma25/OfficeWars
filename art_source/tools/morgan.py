"""Turns Morgan's sheets into the game's files. Run from the project folder, then `godot_console --headless --import`.

The blue background is subtracted, so no cut-out model is needed. Every drawing is scaled to Morgan's own height: no RESIZE in the game.
The ultimate has a pack and a tool of its own: morgan_ultimate.py.
Prints the FEET table for scripts/view/morgan_figure.gd. An argument names a folder for a check picture.
"""
import sys
import zipfile
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

SHEETS = Path("art_source/morgan")
OUT = Path("assets/characters/project_manager")
IMPORT = """[remap]

importer="texture"
type="CompressedTexture2D"

[params]

compress/mode=1
compress/lossy_quality=0.85
mipmaps/generate=true
process/fix_alpha_border=true
detect_3d/compress_to=0
"""
CANVAS, FEET, PX_PER_METRE = (900, 640), (450, 590), 215
SIZE = 1.2  # Morgan stands slightly taller than Devin does upright
# sheet: (scale before SIZE, {name: (x of the hips on the sheet, pixels above the floor)}), in reading order; None is not used
POSES = {
    "move": (0.933, [("idle", 205, 0), (None, 652, 0), (None, 1092, 0), (None, 1540, 0),
                     ("crouch", 205, 0), ("jump", 652, 0), ("dash", 1080, 0), ("back_dash", 1540, 0)]),
    "react": (0.933, [("block", 247, 0), ("block_low", 672, 0), ("hurt", 1112, 0), ("hurt_body", 1505, 0),
                      ("fall", 220, 70), ("down", 670, 0), ("get_up", 1110, 0), ("tired", 1545, 0)]),
    "strikes_1": (1.2, [("light_wind", 258, 0), ("light_hit", 742, 0), ("light_end", 1262, 0),
                        ("heavy_wind", 240, 0), ("heavy_hit", 745, 0), ("heavy_end", 1250, 0),
                        ("low_wind", 235, 0), ("low_hit", 722, 0), ("low_end", 1270, 0)]),
    "strikes_2": (1.2, [("rising_wind", 285, 0), ("rising_hit", 750, 0), ("rising_end", 1238, 0),
                        ("air_wind", 262, 0), ("air_hit", 700, 60), ("air_end", 1240, 60),
                        ("throw_wind", 264, 0), ("throw_hit", 730, 0), ("throw_end", 1235, 0)]),
    "specials": (1.2, [("special_wind", 380, 0), ("special_hit", 1085, 0),
                       ("special_forward_wind", 385, 0), ("special_forward_hit", 1085, 0),
                       ("special_down_wind", 390, 0), ("special_down_hit", 1102, 0)]),
    "story": (0.795, [("intro", 363, 0), ("taunt", 1110, 0), ("win", 402, 0), ("lose", 1130, 0)]),
}
# The drawings on a sheet are not equally big. This corrects each one, from its head and its body measured against the guard.
# A new or redrawn pose must be measured again: see "One size" in docs/characters/README.md.
FIT = {
    "tired": 1.034,
    "jump": 1.06, "crouch": 0.97, "block_low": 0.95, "hurt": 0.977, "hurt_body": 0.915, "fall": 0.96, "down": 0.98, "get_up": 0.89,
    "light_wind": 1.006, "light_hit": 1.008, "light_end": 1.015, "heavy_wind": 0.95, "heavy_hit": 0.915, "heavy_end": 0.885,
    "low_wind": 0.98, "low_hit": 0.977, "low_end": 0.98, "rising_wind": 0.985, "rising_hit": 1.145, "rising_end": 1.066,
    "air_wind": 0.95, "air_hit": 0.915, "air_end": 0.965, "throw_wind": 0.94, "throw_hit": 0.915, "throw_end": 0.93,
    "special_wind": 1.002, "special_hit": 0.93, "special_forward_wind": 0.93, "special_forward_hit": 0.87,
    "special_down_wind": 0.93, "special_down_hit": 0.935,
    "intro": 1.003, "taunt": 0.945, "win": 1.0, "lose": 0.73,
}
# morgan_walk.zip follows WALK_PROMPT.md: 1120 pixels tall, soles on y=1500, hips on x=800. Nothing to correct.
WALK = ["walk_a", "walk_pass", "walk_b", "walk_pass_b", "glance"]
WALK_SCALE = 1.80 * 260 / 1120
EFFECTS = ["sticky_note", None, "clock", None, None, "papers", "invite", "clock_hands"]
FACES = ["neutral", "smug", "angry", "hurt", "shocked", "triumphant", "fake_smile"]


def key(sheet):
    """Nothing Morgan wears is blue, so blueness is exactly how much background shows through."""
    c = np.asarray(Image.open(SHEETS / f"morgan_{sheet}.png").convert("RGB")).astype(float)
    local = np.median(c[:8].reshape(-1, 3), axis=0)
    solid = 1 - np.clip((c[..., 2] - c[..., 0] - 22) / (local[2] - local[0] - 34), 0, 1)
    a = solid[..., None]
    out = np.where(a > 0.02, (c - (1 - a) * local) / np.maximum(a, 0.02), 0)
    solid = np.clip((solid - 0.2) / 0.8, 0, 1)  # the sheets have a faint light rim around the outlines
    return np.dstack([np.clip(out, 0, 255), solid * 255]).astype("uint8")


def pieces(art, count):
    """The `count` largest islands in reading order, each with the loose papers nearest to it."""
    label, n = ndimage.label(art[..., 3] > 90, np.ones((3, 3)))
    size = np.bincount(label.ravel())
    size[0] = 0
    main = sorted(np.argsort(size)[-count:])
    boxes = ndimage.find_objects(label)
    middle = lambda i: ((boxes[i - 1][0].start + boxes[i - 1][0].stop) / 2, (boxes[i - 1][1].start + boxes[i - 1][1].stop) / 2)
    gap = lambda i, j: sum(max(boxes[i - 1][k].start - boxes[j - 1][k].stop, boxes[j - 1][k].start - boxes[i - 1][k].stop, 0) ** 2 for k in (0, 1))
    rows = {}
    for i in main:
        rows.setdefault(round(boxes[i - 1][0].stop / art.shape[0] * ROWS), []).append(i)
    main = [i for r in sorted(rows) for i in sorted(rows[r], key=lambda i: middle(i)[1])]
    owner = np.zeros(n + 1, int)
    for i in range(1, n + 1):
        if size[i] > 60:
            owner[i] = i if i in main else min(main, key=lambda m: gap(i, m))
    near = ndimage.distance_transform_edt(label == 0, return_distances=False, return_indices=True)
    grown = owner[label[tuple(near)]]  # soft edges belong to the island beside them
    for i in main:
        mine = art.copy()
        mine[..., 3] = np.where(grown == i, mine[..., 3], 0)
        yield mine


def save(image, name):
    OUT.mkdir(parents=True, exist_ok=True)
    image.save(OUT / f"{name}.png", optimize=True)
    settings = OUT / f"{name}.png.import"
    if not settings.exists():
        settings.write_text(IMPORT, newline="\n")


def crop(piece):
    return Image.fromarray(piece).crop(Image.fromarray(np.where(piece[..., 3] > 20, 255, 0).astype("uint8")).getbbox())


check = []
for sheet, (sheet_scale, poses) in POSES.items():
    ROWS = 3 if sheet in ("strikes_1", "strikes_2", "specials") else 2
    for (name, hips, up), piece in zip(poses, pieces(key(sheet), len(poses))):
        if name is None:  # drawn again since
            continue
        scale = sheet_scale * SIZE * FIT.get(name, 1.0)
        biggest, _ = ndimage.label(piece[..., 3] > 90, np.ones((3, 3)))
        body = biggest == np.argmax(np.bincount(biggest.ravel())[1:]) + 1
        floor = np.where(body.any(axis=1))[0].max() + 1
        art = Image.fromarray(piece)
        art = art.resize([round(n * scale) for n in art.size], Image.LANCZOS)
        canvas = Image.new("RGBA", CANVAS)
        canvas.paste(art, (round(FEET[0] - hips * scale), round(FEET[1] - up - floor * scale)))
        save(canvas, name)
        # A band above the floor holds the feet; airborne drawings have none, so all of the body counts.
        airborne = name in ("jump", "fall") or name.startswith("air_")
        across = np.where((body if airborne else body[floor - 40:floor]).any(axis=0))[0]
        left, right = (across.min() - hips) * scale / PX_PER_METRE, (across.max() - hips) * scale / PX_PER_METRE
        print(f'\t&"{name}": Vector2({(left + right) / 2:.2f}, {(right - left) / 2:.2f}),')
        check.append((name, canvas))

with zipfile.ZipFile(SHEETS / "morgan_walk.zip") as pack:
    for i, name in enumerate(WALK):
        art = Image.open(pack.open(f"morgan_walk_{i + 1}.png")).convert("RGBA")
        across = np.where((np.asarray(art)[1405:1501, :, 3] > 90).any(axis=0))[0]
        left, right = ((n - 800) * WALK_SCALE / PX_PER_METRE for n in (across.min(), across.max()))
        art = art.resize([round(1600 * WALK_SCALE)] * 2, Image.LANCZOS)
        canvas = Image.new("RGBA", CANVAS)
        canvas.paste(art, (round(FEET[0] - 800 * WALK_SCALE), round(FEET[1] - 1501 * WALK_SCALE)))
        save(canvas, name)
        print(f'\t&"{name}": Vector2({(left + right) / 2:.2f}, {(right - left) / 2:.2f}),')
        check.append((name, canvas))

ROWS = 2
effects = key("effects")
for name, piece in zip(EFFECTS, [np.where(np.indices(effects.shape[:2])[0][..., None] // 444 * 4 + np.indices(effects.shape[:2])[1][..., None] // 444 == i, effects, 0).astype("uint8") for i in range(8)]):
    if name == "papers":  # the sheet at the top is the best single one
        label, _ = ndimage.label(piece[..., 3] > 90)
        one = piece.copy()
        one[..., 3] = np.where(ndimage.binary_dilation(label == np.argmax(np.bincount(label.ravel())[1:]) + 1, iterations=2), one[..., 3], 0)
        art = crop(one)
        art.thumbnail((128, 128), Image.LANCZOS)
        save(art, "paper")
    elif name:
        art = crop(piece)
        art.thumbnail((256, 256), Image.LANCZOS)
        save(art, name)

faces = Image.fromarray(key("faces"))
for i, name in enumerate(FACES):
    x, y = i % 4 * 443.5, i // 4 * 443.5
    head = faces.crop((round(x + 57), round(y + 8), round(x + 407), round(y + 358))).resize((160, 160), Image.LANCZOS)
    card = Image.new("RGBA", (160, 160), (104, 34, 46, 255))
    card.alpha_composite(head)
    card = card.convert("RGB")
    card.save(OUT / f"face_{name}.png")

if len(sys.argv) > 1:
    sheet = Image.new("RGB", (6 * 330, 8 * 235), (120, 90, 130))
    draw = ImageDraw.Draw(sheet)
    for i, (name, canvas) in enumerate(check):
        small = canvas.crop((75, 60, 825, 600)).resize((330, 238))
        at = (i % 6 * 330, i // 6 * 235)
        sheet.paste(small, at, small)
        draw.text((at[0] + 5, at[1] + 4), name, fill="white")
        draw.line((at[0], at[1] + 233, at[0] + 329, at[1] + 233), fill=(200, 200, 90))
        draw.line((at[0] + 165, at[1] + 60, at[0] + 165, at[1] + 233), fill=(80, 160, 255))
    sheet.save(Path(sys.argv[1]) / "poses.png")
