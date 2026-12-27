"""Cuts the plants and the sky out of arena.jpg, so plants sway without bending the room and birds pass behind the roofs.

python art_source/tools/arena_masks.py   (from the project folder; needs numpy, pillow, scipy)

Writes to assets/art/corner_office:
  masks.png          red: sky down to the traced roofs, green: glass, up to the frames, blue: leaves, cut exactly
  behind_plants.jpg  the painting at half size with the leaves painted out, seen only where a leaf has moved away
"""
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
from scipy import ndimage as nd

OUT = 'assets/art/corner_office/'
# Left, top, right, bottom (where the pot starts), and the brightest leaf: plants against the sky need a lower limit.
PLANTS = [(88, 340, 268, 497, 300), (390, 484, 522, 574, 430), (1148, 474, 1262, 573, 430), (1580, 274, 1672, 320, 300)]

# Roofs from left to right, traced from the painting. Thin aerials are left out. Nothing flies lower than 430.
ROOFS = [(0, 327), (44, 333), (48, 395), (170, 395), (171, 430), (342, 430), (343, 336), (379, 336), (389, 336), (390, 329), (433, 329), (446, 340),
         (447, 430), (480, 430), (480, 398), (487, 398), (488, 384), (518, 384), (519, 398), (529, 403), (530, 430), (740, 430), (741, 409),
         (747, 403), (763, 403), (764, 430), (776, 430), (776, 368), (781, 366), (781, 334), (785, 333), (785, 314), (792, 314), (792, 300),
         (805, 300), (806, 313), (816, 314), (817, 333), (822, 334), (822, 366), (827, 370), (827, 430), (876, 430), (882, 406), (888, 405),
         (889, 390), (949, 355), (950, 405), (951, 424), (960, 430), (1004, 430), (1008, 419), (1036, 419), (1037, 430), (1044, 430),
         (1044, 327), (1056, 326), (1056, 314), (1063, 308), (1079, 308), (1079, 245), (1089, 236), (1089, 229), (1095, 233), (1135, 204),
         (1137, 206), (1139, 326), (1147, 326), (1147, 320), (1159, 320), (1159, 326), (1169, 327), (1169, 430), (1181, 430), (1182, 398),
         (1192, 394), (1204, 394), (1205, 336), (1221, 326), (1221, 313), (1231, 307), (1271, 307), (1271, 326), (1282, 326), (1284, 364),
         (1285, 430), (1313, 430), (1314, 412), (1330, 405), (1368, 405), (1369, 430), (1672, 430)]
# The middle windows, up to the painted frames: left and right of each pane, top and bottom of each row.
PANES = [(343, 467), (480, 694), (706, 969), (980, 1193), (1205, 1375)]
ROWS = [(171, 259), (271, 430)]

art = Image.open('assets/art/arena.jpg').convert('RGB')
a = np.asarray(art).astype(float)
r, g, b = a[..., 0], a[..., 1], a[..., 2]
# Leaves are green to yellow: blue is lowest and green keeps up with red. Sky, wood and lit windows are redder.
def leaves(bright):
    return (g > r * np.where(r + g > 180, 0.62, 0.72)) & (b < g * np.where(r + g > 180, 0.55, 0.85)) & (r + g < bright)
dark = (r + g + b) < 190  # the outlines between and around leaves
mask = np.zeros(r.shape, bool)
for x0, y0, x1, y1, bright in PLANTS:
    box = np.zeros_like(mask)
    box[y0:y1, x0:x1] = True
    part = nd.binary_opening(leaves(bright), np.ones((2, 2))) & box
    part |= nd.binary_dilation(part, iterations=2) & dark & box
    label, n = nd.label(part, np.ones((3, 3)))
    size = nd.sum(part, label, range(1, n + 1))
    part = np.isin(label, 1 + np.flatnonzero(size > 60))
    holes = nd.binary_fill_holes(part) & ~part
    label, n = nd.label(holes)
    if n:
        size = nd.sum(holes, label, range(1, n + 1))
        part |= np.isin(label, 1 + np.flatnonzero(size < 40))
    mask |= nd.binary_closing(part) & box

blue = Image.fromarray((mask * 255).astype('uint8')).filter(ImageFilter.GaussianBlur(0.6))
_, green, _ = Image.open(OUT + 'masks.png').convert('RGB').resize(art.size, Image.NEAREST).split()
for left, right in PANES:
    for top, bottom in ROWS:
        ImageDraw.Draw(green).rectangle((left, top, right, bottom), fill=255)
ImageDraw.Draw(green).rectangle((343, 336, 379, 430), fill=0)  # the whiteboard
roofs = Image.new('L', art.size, 255)
ImageDraw.Draw(roofs).polygon(ROOFS + [(1672, 941), (0, 941)], fill=0)
red = Image.composite(green, Image.new('L', art.size, 0), roofs.filter(ImageFilter.GaussianBlur(0.6)))
Image.merge('RGB', (red, green, blue)).save(OUT + 'masks.png', optimize=True)

# Paint out the leaves: spread the surroundings inwards, then smooth.
gone = nd.binary_dilation(mask, iterations=4)
near = nd.distance_transform_edt(gone, return_distances=False, return_indices=True)
fill = a[tuple(near)]
soft = np.stack([nd.gaussian_filter(fill[..., c], 3) for c in range(3)], -1)
fill[gone] = soft[gone]
# Deep inside a plant there are more leaves behind the leaves, not sky.
inside = nd.distance_transform_edt(nd.binary_closing(mask, iterations=5))
shade = np.clip((inside - 4) / 4, 0, 1)[..., None]
fill = fill * (1 - shade) + np.array([34, 40, 18]) * shade
Image.fromarray(fill.astype('uint8')).resize((836, 471), Image.LANCZOS).save(OUT + 'behind_plants.jpg', quality=88)
