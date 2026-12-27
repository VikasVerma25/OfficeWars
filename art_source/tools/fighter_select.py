"""Cuts the fighter-select picture into the pieces the game puts together. Run from the project folder, then
`godot_console --headless --import`. Portraits are saved looking right; the game mirrors them for the other side.
"""
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

SOURCE = Image.open("art_source/menu/fighter_select.png").convert("RGB")
OUT = Path("assets/art/select")
HALF = 836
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


def save(image, name):
    OUT.mkdir(exist_ok=True)
    image.save(OUT / f"{name}.png", optimize=True)
    settings = OUT / f"{name}.png.import"
    if not settings.exists():
        settings.write_text(IMPORT, newline="\n")


def soft(outline, blur):
    mask = Image.new("L", SOURCE.size)
    ImageDraw.Draw(mask).polygon(outline, fill=255)
    # Blurred inwards only, so nothing beyond the outline comes along.
    blurred = np.asarray(mask.filter(ImageFilter.GaussianBlur(blur))).astype(float)
    return Image.fromarray(np.clip((blurred - 128) * 2, 0, 255).astype("uint8"))


if __name__ == "__main__":
    # Each outline keeps clear of the logo, its two lines, the VS, the arena frame and the name plate.
    morgan = SOURCE.copy()
    morgan.putalpha(soft([(-90, -90), (582, -90), (582, 112), (548, 124), (548, 152), (712, 172), (712, 430), (640, 446), (570, 500), (570, 514), (-90, 514)], 13))
    save(morgan.crop((0, 0, HALF, 520)), "project_manager")
    devin = SOURCE.copy()
    devin.putalpha(soft([(1762, -90), (1072, -90), (1072, 112), (1112, 124), (1112, 152), (968, 172), (968, 235), (946, 262), (946, 430), (1052, 446), (1104, 500), (1104, 514), (1762, 514)], 13))
    save(devin.crop((HALF, 0, HALF * 2, 520)).transpose(Image.FLIP_LEFT_RIGHT), "developer")

    versus = SOURCE.crop((714, 145, 968, 420))
    c = np.asarray(versus).astype(float)
    bright = np.clip((c.max(axis=2) - 62) / 60, 0, 1)
    yy, xx = np.mgrid[0:c.shape[0], 0:c.shape[1]]
    edge = np.minimum.reduce([xx, yy, c.shape[1] - 1 - xx, c.shape[0] - 1 - yy])
    versus.putalpha(Image.fromarray((bright * np.clip(edge / 10, 0, 1) * 255).astype("uint8")))
    save(versus, "versus")

    # Three silhouettes with their locks, and the question mark: 224 x 148 each, side by side.
    locked = Image.new("RGB", (224 * 4, 148))
    for i, x in enumerate((733, 932, 1131, 1330)):
        locked.paste(SOURCE.crop((x, 690, x + 224, 838)), (224 * i, 0))
    save(locked, "locked")
