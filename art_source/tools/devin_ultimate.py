"""Turns Devin's ultimate pack into the game's files. Run from the project folder, then `godot_console --headless --import`.

The pack is drawn large; this scales it to what the screen can show, and lines the poses up with the other drawings.
"""
from pathlib import Path
import numpy as np
from PIL import Image, ImageEnhance
from scipy import ndimage

PACK = Path("art_source/devin/ultimate_pack")
OUT = Path("assets/characters/developer")
SCENE = OUT / "deployment"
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
# 1.5 times the 900x640 canvas of the other drawings, for the close-ups. 0.4 makes the head match the guard.
CANVAS, FEET, SCALE = (1350, 960), (675, 885), 0.4 * 1.5
ANCHOR, LOWEST_FLOATING_SHOE = (600, 1154), 954


def save(image, path):
    path.parent.mkdir(exist_ok=True)
    image.save(path, optimize=True)
    settings = path.with_name(path.name + ".import")
    if not settings.exists():
        settings.write_text(IMPORT, newline="\n")


def plain_stone(image):
    """Paints the black and magenta checker surfaces as dark stone. The owner didn't like the checkers."""
    c = np.asarray(image.convert("RGB")).astype(float)
    magenta = np.minimum(c[..., 0], c[..., 2]) - c[..., 1]
    found = magenta > 28
    grown = ndimage.binary_closing(np.pad(found, 40, mode="edge"), ndimage.generate_binary_structure(2, 1), iterations=16)[40:-40, 40:-40]
    grown = ndimage.binary_dilation(grown, iterations=2)
    # Grey ledges and teal lines caught between the squares stay.
    grown &= found | (c.max(axis=2) < 75) | ndimage.binary_dilation(found, iterations=3)
    weight = found.astype(float)
    light = ndimage.gaussian_filter(c.max(axis=2) * weight, 14) / np.maximum(ndimage.gaussian_filter(weight, 14), 1e-3)
    grain = ndimage.gaussian_filter(np.random.default_rng(1).normal(size=light.shape), (2, 7)) * 40
    stone = (light + grain)[..., None] / 215 * np.array([62, 78, 112])
    soft = ndimage.gaussian_filter(grown.astype(float), 1.0)[..., None]
    out = c * (1 - soft) + np.clip(stone, 0, 255) * soft
    # The smallest, furthest checkers: take out the purple and keep the shading.
    purple = np.clip(np.minimum(out[..., 0], out[..., 2]) - out[..., 1], 0, None)
    purple = np.where(purple > 6, purple, 0)
    out[..., 0] -= purple
    out[..., 2] -= purple * 0.6
    return Image.fromarray(np.clip(out, 0, 255).astype("uint8"))


for source in sorted((PACK / "poses").glob("*.png")):
    name = source.stem.split("_")[-1]
    art = Image.open(source)
    alpha = art.getchannel("A")
    art = ImageEnhance.Contrast(ImageEnhance.Color(art.convert("RGB")).enhance(1.15)).enhance(1.08)
    art.putalpha(alpha)
    art = art.resize([round(n * SCALE) for n in art.size], Image.LANCZOS)
    # Floating drawings also stand on the feet line; the game lifts them, so their shadow knows the height.
    ground = ANCHOR[1] if name in ("open", "done") else LOWEST_FLOATING_SHOE
    canvas = Image.new("RGBA", CANVAS)
    canvas.paste(art, (round(FEET[0] - ANCHOR[0] * SCALE), round(FEET[1] - ground * SCALE)))
    save(canvas, OUT / f"ult_{name}.png")

for folder, share in {"energy": 0.5, "world": 0.5, "screen": 0.6}.items():
    for source in sorted((PACK / folder).glob("*.png")):
        size = 0.78 if source.stem in ("world_back", "world_floor") else share
        if source.stem == "world_debris_08":
            continue
        art = Image.open({"world_debris_06": source.with_stem("world_debris_08")}.get(source.stem, source))  # 06 is a checker cube
        if source.stem in ("world_back", "world_floor"):
            art = plain_stone(art)
        save(art.resize([round(n * size) for n in art.size], Image.LANCZOS), SCENE / source.name)

eyes = Image.open(PACK / "cutin/cutin_eyes.png").convert("RGB").crop((0, 136, 2048, 664))
save(eyes.resize((1400, 361), Image.LANCZOS), OUT / "cutin.png")
