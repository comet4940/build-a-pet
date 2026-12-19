# Pet art (not published on the site)

Folders starting with `_` are skipped when GitHub Pages builds the site, so nothing here appears on the website. It's still visible to anyone browsing this repo on GitHub.

## Mootoo

Linkcat's orange tabby. His default face is unimpressed.

- `dark/` and `cream/`: five moods (`unimpressed`, `happy`, `hungry`, `sleepy`, `scared`) at 124 × 124 px, ready for the stick. Send them over USB into `res/img`.
- `moods-sheet.png`: all five side by side.
- `original-sketch.jpg`: the pencil drawing he started from.
- `source/`: the Python scripts that draw the pixel art (`pet.py` for the base cat, `moods.py` for the faces). Run `python3 moods.py` to regenerate.
