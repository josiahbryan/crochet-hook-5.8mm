// Crochet hook v3: 5.8 mm inline-style head with a one-piece, CENTRED handle, shaped after
// the reference hook (a 5.0 mm hook with an ergonomic grip: a flared thumb pad, a slight pinch
// behind it and a straight domed tail), from photos and calipers. v1/v2 source: crochet_hook.scad.
// (An earlier v3 option with an off-centre handle was tried and rejected.)
//
// COORDINATE FRAME (use/view frame, hook as you hold it, throat facing you):
//   +X  along the hook axis, tip at x = 0, handle end at x = total_len.
//   +Z  the side the throat opens to. The thumb pad and the "5.8mm" label are on +Z too
//       (as on the reference hook: throat, pad and size label all face the same way).
//   +Y  sideways, right-handed. Shaft axis = X axis. Handle centred on the axis.
// PRINT frame, only through to_print(): no rotation (throat faces UP),
//   lifted so the handle's back (-Z) sits on the bed with a bed_flat (0.3 mm) flat on the
//   handle only. The shaft and flare are then 2.1 mm above the bed and need slicer supports
//   (back of the shaft, away from the throat; tree, build plate only).
//
// SOURCES / GUESSES
//   Photos of the reference hook (not included). Pixel ratios: exposed
//   metal ~24 % of length, pad ~1/3 of handle starting at the joint, bulge around the pad,
//   slight pinch behind it, straight to a domed end, label ~1/4 of the length from the end.
//   Measured with calipers: total 143.2, tail 9.6 x 10.0 (flat to flat), grip widest 13.6.
//   Head ratios: estimates (no mm proportions found online; christacodesign.com and
//   marlybird.com describe inline vs tapered qualitatively only).

/* [Hook] */
// Hook size in mm = shaft and throat diameter (5.5 = US I-9, 6.0 = US J-10). The head, throat and both labels follow it.
hook_size = 5.8;    // [2.0:0.25:9.0]
// hook_fast = printable hook (what was printed); hook = full-body rounding (over 45 min); view = use frame; core_preview = fast check
part = "hook_fast"; // [hook_fast, hook, view, core_preview]

/* [Advanced: handle shape (mm)] */
d = hook_size;
r = d / 2;
label = str(hook_size, "mm");
flare_label = str(hook_size);

// ---------- head + throat (ratios of d; estimates) ----------
tip_r        = max(1.2, 0.25 * d); // rounded nose, 1.45 mm at 5.8
head_full_x  = 1.00 * d;
throat_depth = 0.55 * d;  // 3.19 mm (target 0.5-0.6 d). Core left under throat 2.61 mm
lip_t        = 0.30 * d;  // lip thickness at the beak tip
beak_x       = 1.20 * d;
// undercut under the lip at 45 deg so it prints throat-up without support (v2: 0.80 d, ~20 deg)
pocket_x     = beak_x - (throat_depth - lip_t);
floor_end_x  = 1.90 * d;
ramp_end_x   = 3.40 * d;
round_part_convex  = 0.4;
round_part_concave = 0.5;

// ---------- body ----------
total_len   = 143.2;      // measured with calipers (reference hook total length)
joint_x     = 34.4;       // photo ratio: exposed metal ~24 % of total (0.24 * 143.2)
tail_w      = 9.6;        // measured with calipers: tail "9.6 across one way" -> Y (width)
tail_t      = 10.0;       // measured with calipers: tail "10.0 flat side to flat side" -> Z
                          //   ASSUMPTION: the flats are the pad/label face and the back face
grip_w      = 13.6;       // measured with calipers: flared grip at its widest (around the pad) -> Y
grip_t      = tail_t;     // GUESS: not measured; kept = tail so the back is one straight line
                          //   on the bed (v3-opt1 used 11.0)
bed_flat    = 0.3;        // print: flat on the handle back only (<= 0.3 mm)
// handle stations: [x, width Y, height Z] (outside sizes, all >= d); x from photo ratios x 143.2
stations = [
  [joint_x, d,      d     ],  // shaft ends, flare starts (smooth hull, no step)
  [45.0,    10.6,   9.4   ],  // end of flare
  [58.5,    grip_w, grip_t],  // bulge around the pad (widest)
  [71.5,    12.8,   grip_t],
  [82.0,    tail_w + 0.2, tail_t], // slight pinch just behind the pad, then straight
  [95.0,    tail_w, tail_t],
  [129.0,   tail_w, tail_t],
];
end_dome_rx = 10;          // domed end: centre 133.2, end at 143.2
end_c = [total_len - end_dome_rx, tail_w, tail_t];

// thumb pad on +Z: sunken oval with a soft raised rim (sizes on the CORE surface)
pad_x0 = 39; pad_x1 = 75.5; // ~1/3 of the handle (108.8 / 3 = 36.3), starting at the flare
pad_w  = 8.0;              // dish width (Y)
pad_depth = 0.6;           // dish depth below the surface
rim_w  = 1.6;              // rim width around the dish
rim_h  = 0.35;             // rim height above the surface

// labels: debossed after rounding, depth = edge_r (cut is the shell between core and skin)
label_x    = 107.4;        // centre, 1/4 of the length from the end (35.8 mm), as on the reference hook
label_size = 4.0;          // ~4 mm text height
flare_label_x = 40.5;      // small "5.8" on the -Y SIDE of the flare (the back faces the
flare_label_size = 3.0;    //   supports in this orientation, so it is not used for text)
font = "Liberation Sans:style=Bold";

/* [Hidden] */
// ---------- print ----------
edge_r = 0.6;
e = edge_r;
$e = edge_r;   // inset used by core(): edge_r for the minkowski/deboss core, 0 = full-size body
$fn = 48;
sph_fn = 20;
lift = tail_t / 2 - bed_flat;   // use z = -lift becomes the bed (z = 0)

// ---------- throat cut (2D in x, v = use Z) ----------
module throat_poly() {
  polygon([
    [pocket_x,    r - throat_depth],
    [floor_end_x, r - throat_depth],
    [ramp_end_x,  r + 0.05],
    [ramp_end_x,  r + 4],
    [beak_x + 0.05 * d, r + 4],
    [beak_x,      r - lip_t],
  ]);
}
module throat_2d() {
  offset(r = round_part_concave) offset(delta = -round_part_concave)
    offset(delta = round_part_convex) offset(r = -round_part_convex)
      throat_poly();
}
module throat_cut_core() {
  rotate([90, 0, 0]) linear_extrude(height = 4 * d + 20, center = true)
    offset(r = $e) throat_2d();
}

// ---------- core pieces (final shape shrunk by e) ----------
module disc(x, rr) { translate([x, 0, 0]) rotate([0, 90, 0]) cylinder(r = rr, h = 0.01, center = true, $fn = 64); }
module sect(s) {
  if (s[1] <= d + 1e-6 && s[2] <= d + 1e-6) disc(s[0], r - $e);
  else translate([s[0], 0, 0]) scale([1, s[1] / 2 - $e, s[2] / 2 - $e])
         rotate([0, 90, 0]) cylinder(r = 1, h = 0.01, center = true, $fn = 48);
}
module handle_core() {
  for (i = [0 : len(stations) - 2]) hull() { sect(stations[i]); sect(stations[i + 1]); }
  hull() {
    sect(stations[len(stations) - 1]);
    translate([end_c[0], 0, 0])
      scale([end_dome_rx - $e, end_c[1] / 2 - $e, end_c[2] / 2 - $e]) sphere(1, $fn = 40);
  }
}
function top_at(x, i = 0) = (i >= len(stations) - 1) ? stations[len(stations) - 1][2] / 2 - $e
  : (x <= stations[i + 1][0])
    ? let(a = stations[i], b = stations[i + 1], t = (x - a[0]) / (b[0] - a[0]))
      (a[2] + t * (b[2] - a[2])) / 2 - $e
    : top_at(x, i + 1);

pad_cx = (pad_x0 + pad_x1) / 2;
module pad_rim() {
  translate([pad_cx, 0, top_at(pad_cx) + rim_h - 4])
    scale([(pad_x1 - pad_x0) / 2 + rim_w, pad_w / 2 + rim_w, 4]) sphere(1, $fn = 48);
}
module pad_dish() {
  translate([pad_cx, 0, top_at(pad_cx) - pad_depth + 4])
    scale([(pad_x1 - pad_x0) / 2, pad_w / 2, 4]) sphere(1, $fn = 48);
}

module head_core(x_end) {   // tip ball + head taper + straight shaft to x_end (no throat cut)
  hull() { translate([tip_r, 0, 0]) sphere(tip_r - $e, $fn = 32); disc(head_full_x, r - $e); }
  hull() { disc(head_full_x, r - $e); disc(x_end, r - $e); }
}
module core() {
  difference() {
    union() {
      head_core(joint_x);
      handle_core();
      intersection() { pad_rim(); translate([pad_x0 - 6, -20, 0]) cube([pad_x1 - pad_x0 + 12, 40, 20]); }
    }
    throat_cut_core();
    pad_dish();
  }
}

// ---------- labels (use frame) ----------
// "5.8mm" on +Z (pad face), reading tip -> end like the reference hook's size label
module label_prism() {
  translate([label_x, 0, 0]) linear_extrude(height = 20)
    text(label, size = label_size, font = font, halign = "center", valign = "center");
}
// small "5.8" on the -Y side of the flare, reading tip -> end seen from -Y (Z up)
module flare_label_prism() {
  translate([flare_label_x, 0, 0]) rotate([90, 0, 0]) linear_extrude(height = 20)
    text(flare_label, size = flare_label_size, font = font, halign = "center", valign = "center");
}

// ---------- orientation ----------
module to_print() { translate([0, 0, lift]) children(); }
module from_print() { translate([0, 0, -lift]) children(); }

module body_print() {
  minkowski() {
    intersection() {
      to_print() core();
      translate([-50, -50, e - 1e-3]) cube([total_len + 100, 100, 100]);  // 0.3 mm handle flat
    }
    sphere(e, $fn = sph_fn);
  }
}
module hook_print() {
  difference() {
    body_print();
    // deboss = text prism minus the core: cuts exactly the e-thick skin -> depth = edge_r
    to_print() difference() { union() { label_prism(); flare_label_prism(); } core(); }
  }
}

// FAST print path (the full minkowski ran > 45 min): round only the head/throat with a
// small minkowski; the rest of the body is already smooth (hulls of ellipses/spheres) and is
// built full size ($e = 0). Shaft stays an exact r cylinder. Bed flat 0.3 mm on the handle only.
head_mink_x = 22;   // minkowski piece covers x 0..22.6 (throat ramp ends at 19.7)
head_body_x = 21;   // full-size shaft starts here (overlaps the minkowski piece)
module core_rest() {
  difference() {
    union() {
      hull() { disc(head_body_x, r - $e); disc(joint_x, r - $e); }
      handle_core();
      intersection() { pad_rim(); translate([pad_x0 - 6, -20, 0]) cube([pad_x1 - pad_x0 + 12, 40, 20]); }
    }
    pad_dish();
  }
}
module hook_fast() {
  difference() {
    intersection() {
      union() {
        minkowski() {
          to_print() difference() { head_core(head_mink_x); throat_cut_core(); }
          sphere(e, $fn = sph_fn);
        }
        to_print() core_rest($e = 0);
      }
      translate([-50, -50, 0]) cube([total_len + 100, 100, 100]);
    }
    to_print() difference() { union() { label_prism(); flare_label_prism(); } core(); }
  }
}

if (part == "hook") hook_print();
else if (part == "hook_fast") hook_fast();
else if (part == "view") from_print() hook_print();
else if (part == "core_preview") {
  core();
  color("red") { intersection() { label_prism(); translate([0, -20, 4]) cube([200, 40, 2]); }
                 intersection() { flare_label_prism(); translate([0, -6, -20]) cube([200, 2, 40]); } }
}
