"""Turns Morgan's ultimate pack into the game's files. Run from the project folder, then `godot_console --headless --import`.

Reads the ZIP directly. Prints the lines of the ultimate for the FEET table in scripts/view/morgan_figure.gd.
"""
import io
import zipfile
from pathlib import Path
import numpy as np
from PIL import Image

PACK = zipfile.ZipFile("art_source/morgan/OfficeWars_Morgan_Ultimate_Pack.zip")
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
# 1.5 times the 900x640 canvas of the other drawings, for the close-ups. Morgan is 1120 px tall in the pack and 468 in the game.
CANVAS, FEET, SCALE, PX_PER_METRE = (1350, 960), (675, 885), 468 / 1120 * 1.02 * 1.5, 215 * 1.5
ANCHOR = (800, 1500)
FIT = {"point": 1.15}  # drawn too small in the pack: measured on the shoes and the head


def art(name):
    return Image.open(io.BytesIO(PACK.read(name + ".png")))


def save(image, path):
    path.parent.mkdir(exist_ok=True)
    image.save(path, optimize=True)
    settings = path.with_name(path.name + ".import")
    if not settings.exists():
        settings.write_text(IMPORT, newline="\n")


def shrink(image, share):
    return image.resize([round(n * share) for n in image.size], Image.LANCZOS)


names = sorted(n[:-4] for n in PACK.namelist() if n.endswith(".png"))
for source in names:
    folder, name = source.split("/")
    if folder == "poses":
        name = name.split("_")[-1]
        scale = SCALE * FIT.get(name, 1.0)
        pose = shrink(art(source), scale)
        canvas = Image.new("RGBA", CANVAS)
        canvas.paste(pose, (round(FEET[0] - ANCHOR[0] * scale), round(FEET[1] - ANCHOR[1] * scale)))
        save(canvas, OUT / f"ult_{name}.png")
        solid = np.asarray(canvas)[FEET[1] - 60:FEET[1], :, 3] > 90
        across = np.where(solid.any(axis=0))[0]
        left, right = ((n - FEET[0]) / PX_PER_METRE for n in (across.min(), across.max()))
        print(f'\t&"ult_{name}": Vector2({(left + right) / 2:.2f}, {(right - left) / 2:.2f}),')
    elif folder in ("energy", "screen"):
        save(shrink(art(source), 0.5 if folder == "energy" else 0.6), OUT / "review" / f"{name}.png")
    elif name.startswith("column_") and name != "column_break":
        column = art(source)
        save(shrink(column.crop(column.getbbox()), 0.5), OUT / "review" / f"{name}.png")
    elif not name.startswith("world_"):
        save(shrink(art(source), 0.5), OUT / "review" / f"{name}.png")

# One picture for the room: the floor goes under everything that stands on it, up to the front edges of the two tables.
room, floor = (np.asarray(art(f"world/world_{n}").convert("RGB")).astype(float) for n in ("back", "floor"))
high, wide = room.shape[:2]
horizon = 682
floor = np.asarray(Image.fromarray(floor.astype("uint8")).resize((wide, high - horizon), Image.LANCZOS)).astype(float)
y, x = np.mgrid[horizon:high, 0:wide]
side = np.minimum(x, wide - x)
table = 860 - (860 - 684) * side / 675  # the lower edge of the tables, going away from us
open_floor = np.clip((y - table) / 6, 0, 1) * np.clip((y - horizon) / 14, 0, 1)
room[horizon:] = np.maximum(room[horizon:], floor * open_floor[..., None])
room = 255 * (room / 255) ** 0.85  # a little lighter, or phones show a black room
save(shrink(Image.fromarray(np.clip(room, 0, 255).astype("uint8")), 0.78), OUT / "review" / "world.png")

eyes = art("cutin/cutin_eyes").convert("RGB").crop((0, 136, 2048, 664))
save(eyes.resize((1400, 361), Image.LANCZOS), OUT / "cutin.png")
