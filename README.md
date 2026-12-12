# Crochet hook, 5.8 mm (v3)

A one-piece, 3D-printable crochet hook with an ergonomic grip, modelled in OpenSCAD. The size is one setting, so you can print other sizes too.

![Top view of the v3 hook model](images/top_v3.png)

## What it is

A one-piece crochet hook printed in PLA. The shaft and throat are 5.8 mm. That sits between US I-9 (5.5 mm) and US J-10 (6.0 mm), so no standard hook matched.

The handle copies a 5.0 mm reference hook with an ergonomic grip. It has a flared thumb pad, a slight pinch behind it, and a straight tail with a domed end. The size ("5.8mm") is debossed on the handle.

The model is fully parametric. v3 has been printed and used.

![Reference hook next to the v3 model](images/compare_photo2_v3.png)

No photo of the printed hook yet.

## How to print it

The STL is already in print orientation. Do not rotate it.

| Setting | Value |
|---|---|
| Material | PLA, 1.75 mm |
| Nozzle | 0.4 mm |
| Layer height | 0.2 mm (first layer 0.2 mm) |
| Walls | 3 |
| Top / bottom layers | 4 / 3 |
| Infill | 15 %, crosshatch |
| Temperatures | nozzle 210 C first layer, 205 C after; bed 60 C |
| Supports | ON: tree (auto), build plate only, threshold 30 degrees |
| Orientation | throat facing up, handle back flat on the bed |

- The handle has a 0.3 mm flat on its back that sits on the bed. The shaft and flare are 2.1 mm above the bed, so they need supports. The supports land on the back of the shaft and flare, away from the throat.
- The undercut under the lip is 45 degrees, so the throat prints without support.
- Print time on the reference printer: about 19 minutes (22 with heat-up). 2.12 m of filament, 6.2 g including 0.36 g of supports.
- After printing, snap the tree supports off the back of the shaft and head. Sand the throat and shaft lightly (400 to 600 grit) so the yarn slides.

**Which file to use.** The G-code in `frozen/` was sliced for a **Longer LK10 only** (OrcaSlicer 2.3.1, `profiles/process_supports.json`). Do not send it to any other printer. Everyone else: slice `frozen/crochet_hook_v3.f69aae23.stl` (5.8 mm) in your own slicer with the settings above, or export your own size (below).

`profiles/process_supports.json` is the OrcaSlicer LK10 "0.20mm Standard" process with supports turned on (`enable_support=1`, `support_type=tree(auto)`, `support_on_build_plate_only=1`). It is only useful with an LK10 printer profile, but it documents every setting used.

## How to make other sizes

Open `crochet_hook_v3.scad` in OpenSCAD (2021.01 or newer) and open the Customizer (Window > Customizer). Set **hook_size** (2.0 to 9.0 mm, in 0.25 mm steps). The shaft, head, throat and tip scale with it, and both debossed labels change to match (for example "4mm" and "4"). The handle stays the same size. Leave **part** on `hook_fast`, then render (F6) and export the STL.

From the command line:

```sh
openscad -o crochet_hook_6.0.stl -D hook_size=6.0 crochet_hook_v3.scad
```

A render takes about 4 to 5 minutes.

Other settings (the "Advanced" tab in the Customizer, or `-D`):

- `total_len`, `tail_w`, `tail_t`, `grip_w`, `grip_t`: the handle sizes.
- `stations`: the handle profile as `[x, width, height]` rows. Every width and height should stay at or above `hook_size`. Above about 9.4 mm the flare station (`[45.0, 10.6, 9.4]`) would need raising, which is why the Customizer stops at 9.0.
- `throat_depth`, `lip_t`, `tip_r` (in the file): the head shape, as ratios of the hook size.
- `label_size`, `label_x`, `flare_label_size`: the text.

`part="hook"` is a slower full-body rounding (over 45 minutes). The printed hook used `hook_fast`, which rounds only the head and throat; the rest of the body is already smooth.

`render_views.scad` makes review PNGs from an exported STL without re-running the full render. It uses `frozen/crochet_hook_v3.f69aae23.stl` by default; pass `-D 'stl="your.stl"'` for another. Its `view` option takes `all`, `head`, `label`, `flare` or `vertical`.

## Measurements

| Value | mm | Source |
|---|---|---|
| Shaft and throat diameter | 5.8 | Chosen size |
| Total length | 143.2 | Measured with calipers on the reference hook |
| Tail width (side to side) | 9.6 | Measured with calipers |
| Tail thickness (flat to flat) | 10.0 | Measured with calipers |
| Grip, widest (around the pad) | 13.6 | Measured with calipers |
| Grip thickness | 10.0 | Estimate. Not measured. Kept equal to the tail so the back is one straight line |
| Exposed shaft (tip to flare) | 34.4 | Photo ratio, about 24 % of the length |
| Thumb pad | 39 to 75.5 from the tip, 8.0 wide, 0.6 deep | Photo ratio, about 1/3 of the handle |
| Label position | centre 107.4 from the tip | Photo ratio, 1/4 of the length from the end |
| Head and throat proportions | throat 0.55 d deep, tip radius 0.25 d | Estimates. No published mm proportions were found |

Measured on the printed STL: shaft 5.800, length 143.2, grip 13.6, tail 9.6 x 9.7. The tail reads 9.7 instead of 10.0 because of the 0.3 mm flat on the handle back.

## Version history

**v1** (model only, not printed). Sized from typical 150 mm aluminium inline hooks. Throat 0.45 d deep, tip radius 0.21 d. Laid on its side to print. Problem: the thumb rest was 4.4 mm thick, thinner than the 5.8 mm shaft. That makes a weak neck in PLA.

**v2** (model only, not printed). Every section is at least the shaft diameter. Throat 0.55 d deep, tip radius 0.25 d. Same generic 150 mm body. Source for v1 and v2: `crochet_hook.scad`.

**v3** (printed). Source: `crochet_hook_v3.scad`. The handle was redrawn from photos of the reference hook and the caliper numbers above.

- Length 143.2 mm. Handle centred on the shaft.
- Ergonomic grip: a sunken oval thumb pad with a soft raised rim, a bulge to 13.6 mm around it, a slight pinch behind it, then a straight tail to a domed end.
- Smooth flare from the shaft into the grip. No step.
- "5.8mm" debossed on the pad face, 4 mm high and 0.6 mm deep. A small "5.8" (3 mm) on one side of the flare.
- An off-centre handle (flat on the bed) was tried and rejected in favour of the centred handle with tree supports under the shaft.

## Known limits

- The throat is a simple 2D cut with small rounds. It is not sculpted like a factory hook. Sand it if yarn drags.
- The edges of the thumb pad rim are not rounded in `hook_fast`.
- The small "5.8" on the flare is 3 mm high and may not be readable.
- Grip thickness and all head proportions are estimates, not measurements.
- Support marks remain on the back of the shaft. Sand them smooth.
- Only the 5.8 mm size has been printed. Other sizes render cleanly but are untested in use. Very small sizes (under about 3.5 mm) will be fragile in PLA.

## Files

| File | What it is |
|---|---|
| `crochet_hook_v3.scad` | The v3 model. Open this one. |
| `crochet_hook.scad` | v1/v2 model (superseded, kept for history). |
| `render_views.scad` | Helper that renders review PNGs from an STL. |
| `frozen/crochet_hook_v3.f69aae23.stl` | The 5.8 mm STL that was printed. Slice this. |
| `frozen/crochet_hook_v3.2f408952.scad` | The source of that STL. Same geometry as `crochet_hook_v3.scad` at its defaults; it predates the Customizer `hook_size` setting (there it is `size_mm`, and `part` must be set to `hook_fast`). |
| `frozen/crochet_hook_v3_1212.b9b7216f.gcode` | G-code that was printed. **Longer LK10 only.** |
| `profiles/process_supports.json` | OrcaSlicer process profile used for that G-code. |
| `images/` | Renders, the support preview and the comparison with the reference hook. |
| `viewer.html` | Self-contained 3D viewer for the printed STL (three.js and the STL are inlined). Open it in a browser. No server needed. |

The number in each frozen file name is the first 8 hex digits of its sha256.

## License

- **Design files: [CC BY 4.0](LICENSE-CC-BY-4.0.txt).** The OpenSCAD models (`crochet_hook_v3.scad`, `crochet_hook.scad`, `frozen/*.scad`), STL, G-code, slicer profile, images and this README. You may share and adapt them, including commercially, if you credit the author and link the license.
- **Code: [MIT](LICENSE-MIT.txt).** `render_views.scad` and the viewer page code in `viewer.html`.
- **Third party: three.js r147**, inlined in `viewer.html`, is MIT-licensed by the three.js authors. See [LICENSE-three.txt](LICENSE-three.txt).
