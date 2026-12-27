"""Cuts the PAUSED title and the icons out of the pause picture. Run from the project folder, then
`godot_console --headless --import`. Icons come out white, so the game can give them any colour.
"""
import numpy as np
from PIL import Image
from fighter_select import save

SOURCE = Image.open("art_source/menu/pause.png").convert("RGB")
ICONS = {"keyboard": (330, 200, 408, 244), "gamepad": (712, 200, 778, 244), "moves": (1052, 203, 1108, 241),
         "move": (280, 276, 338, 334), "attack": (884, 274, 942, 334), "bolt": (618, 684, 648, 722)}


def ramp(values, low, high):
    return (np.clip((values - low) / (high - low), 0, 1) * 255).astype("uint8")


title = SOURCE.crop((410, 84, 1285, 176))
alpha = ramp(np.asarray(title).max(axis=2).astype(float), 85, 150)
alpha[:36, 800:] = 0  # the top of a fighter's name
title.putalpha(Image.fromarray(alpha))
save(title, "paused")
for name, box in ICONS.items():
    c = np.asarray(SOURCE.crop(box)).astype(float)
    # White on a teal tab, or a colour on navy: whichever channel tells the icon from its background.
    alpha = ramp(c.min(axis=2), 130, 220) if name == "keyboard" else ramp(c.max(axis=2), 95, 190)
    icon = Image.new("RGBA", (c.shape[1], c.shape[0]), "white")
    icon.putalpha(Image.fromarray(alpha))
    save(icon, "icon_" + name)
