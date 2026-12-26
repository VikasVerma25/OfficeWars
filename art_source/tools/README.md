Turns pose sheets into game pictures (currently set up for Devin).

Needs Python with `rembg[cpu]`, `pillow` and `numpy`. Run in a scratch folder containing an empty `cells/` folder:
1. `cells.py` crops each pose and `faces.py` each expression.
2. `matte.py isnet-general-use <names>` makes the masks.
3. `build.py` aligns the poses and writes them to `assets/characters/`.
