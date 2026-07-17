# OpenSCAD project instructions

- The primary model is `model.scad`.
- All dimensions are in inches.
- Keep user-adjustable dimensions as named variables near the top.
- Prefer reusable modules over repeated geometry.
- Use `$fn` deliberately; avoid unnecessarily expensive geometry.
- After every meaningful change, run:

      ./render.sh
- Ask for a working dir if I don't specify one. It will be relative to our current working dir
- Fix OpenSCAD syntax errors and geometry warnings before finishing.
- Do not manually edit files inside `build/`.
- Generated outputs:
  - `<working dir>/build/preview.png`
  - `<working dir>/build/model.stl`