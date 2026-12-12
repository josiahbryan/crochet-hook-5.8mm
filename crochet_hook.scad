// Inline crochet hook, parametric (v1/v2; superseded by crochet_hook_v3.scad).
//
// COORDINATE FRAME (use/view frame, "the hook as you hold it, throat facing you"):
//   +X  runs along the hook axis from the tip (x = 0) to the handle end (x ~ total_len).
//   +Z  is the side the throat (hook opening) faces. The thumb-rest flats face +/-Z too,
//       so the thumb on the rest tells you which way the hook points (usual hook layout).
//   +Y  completes a right-handed frame (sideways).
//   The shaft axis is the X axis (y = 0, z = 0).
// PRINT frame: reached only through to_print(): rotate -90 about X (use +Z -> print +Y, so
//   the throat opens SIDEWAYS and the hook profile is drawn in-plane by the nozzle), then
//   lift so the round shaft's lowest line sits on the bed (z = 0). Handle and thumb rest,
//   which are wider than the shaft, get a flat on the bed side; the working shaft stays round.
//
// SOURCES: hook anatomy (inline = throat same diameter as shaft, head in line with shaft,
//   deeper throat than tapered): christacodesign.com "Inline vs Tapered", marlybird.com
//   "Crochet Hook Terminology". Those pages give NO millimetre proportions; every ratio
//   below is an estimate from typical 6 in (150 mm) aluminium inline hooks, uncertainty
//   noted per line. Size convention: hook size = shaft diameter in mm.

part = "hook";        // "hook" = print orientation (export this) | "view" = use frame (renders)

// ---------- size ----------
size_mm   = 5.8;      // shaft/throat diameter. 5.5 = US I-9, 6.0 = US J-10. Requested 5.8.
d = size_mm;
r = d / 2;

// ---------- head + throat (ratios of d; estimates, +/-20 %) ----------
tip_r        = max(1.2, 0.25 * d); // tip ball radius, 1.45 mm at 5.8 (v1: 0.21d = 1.22). >= 1 mm, no point.
head_full_x  = 1.00 * d;  // x where the head reaches full shaft diameter
throat_depth = 0.55 * d;  // cut depth from the surface, 3.19 mm at 5.8 (v1: 0.45d). Target
                          // 0.5-0.6d (v2). Leaves 2.61 mm of core under the throat.
lip_t        = 0.30 * d;  // lip thickness at the beak tip (1.74 mm)
pocket_x     = 0.80 * d;  // front end of the slanted cut under the lip
beak_x       = 1.20 * d;  // beak tip (end of the overhanging lip)
floor_end_x  = 1.90 * d;  // end of the flat throat floor
ramp_end_x   = 3.40 * d;  // where the long ramp meets the shaft surface again (~17 deg)
round_part_convex = 0.4;  // extra 2D round on the beak tip (adds to edge_r)
round_part_concave = 0.5; // 2D round inside the throat corners

// ---------- body (mm; estimates from 150 mm aluminium hooks, +/-5 mm) ----------
total_len   = 150;
shaft_end_x = 45;         // working shaft (exactly d) runs head -> here
thumb_x1    = 60;         // thumb rest flat region start
thumb_x2    = 82;         // thumb rest flat region end
thumb_w     = 10.5;       // thumb rest width (Y)
thumb_t     = d;          // thumb rest thickness (Z), flats on +/-Z. v1: 4.4 (thinner than the
                          // shaft = weak neck in PLA). v2: never below the shaft diameter.
handle_x    = [96, 118, 140];  // handle section stations
handle_wy   = [9.0, 10.0, 9.0]; // handle width (Y) at the stations
handle_tz   = [8.0, 9.0, 8.0];  // handle height (Z) at the stations
handle_end_rx = 10;       // end dome length (x semi-axis); end at 140 + 10 = 150 (v1: 9 -> 149)

// ---------- print ----------
edge_r   = 0.6;           // every outside edge rounded by a sphere of this radius (minkowski)
bed_flat_ok = true;       // handle/thumb rest flattened where they reach below the shaft line

$fn = 64;
sph_fn = 24;
e = edge_r;

// ---------- 2D throat cut, (x, v) where v = use-frame Z (up = throat side) ----------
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
module throat_2d() {      // closing rounds beak (part convex); opening rounds throat corners
  offset(r = round_part_concave) offset(delta = -round_part_concave)
    offset(delta = round_part_convex) offset(r = -round_part_convex)
      throat_poly();
}
// the core cut is grown by e, so after minkowski(sphere e) the throat is back to throat_2d
module throat_cut_core() {
  rotate([90, 0, 0]) linear_extrude(height = 4 * d + 20, center = true)
    offset(r = e) throat_2d();
}

// ---------- core (everything shrunk by e) ----------
module disc(x, rr) { translate([x, 0, 0]) rotate([0, 90, 0]) cylinder(r = rr, h = 0.01, center = true); }
module ell(x, sx, sy, sz) { translate([x, 0, 0]) scale([sx, sy, sz]) sphere(1, $fn = 32); }
module thumb_pad(x) {     // flat-topped pad section: 2 flattened ellipsoids side by side
  for (s = [-1, 1]) translate([x, s * (thumb_w / 2 - 3), 0]) scale([3 - e, 3 - e, thumb_t / 2 - e]) sphere(1, $fn = 32);
}
module core() {
  difference() {
    union() {
      hull() { translate([tip_r, 0, 0]) sphere(tip_r - e, $fn = 32); disc(head_full_x, r - e); }
      hull() { disc(head_full_x, r - e); disc(shaft_end_x, r - e); }
      hull() { disc(shaft_end_x, r - e); thumb_pad(thumb_x1); }
      hull() { thumb_pad(thumb_x1); thumb_pad(thumb_x2); }
      hull() { thumb_pad(thumb_x2); ell(handle_x[0], 2, handle_wy[0] / 2 - e, handle_tz[0] / 2 - e); }
      hull() { ell(handle_x[0], 2, handle_wy[0] / 2 - e, handle_tz[0] / 2 - e);
               ell(handle_x[1], 2, handle_wy[1] / 2 - e, handle_tz[1] / 2 - e); }
      hull() { ell(handle_x[1], 2, handle_wy[1] / 2 - e, handle_tz[1] / 2 - e);
               ell(handle_x[2], handle_end_rx - e, handle_wy[2] / 2 - e, handle_tz[2] / 2 - e); }
    }
    throat_cut_core();
  }
}

// ---------- orientation ----------
module to_print() { translate([0, 0, r]) rotate([-90, 0, 0]) children(); }
module from_print() { rotate([90, 0, 0]) translate([0, 0, -r]) children(); }

module hook_print() {
  minkowski() {
    intersection() {
      to_print() core();
      // bed flat: trim the core e above the bed so the rounded flat edge ends at z = 0.
      // The shaft core's lowest line is exactly at z = e, so the shaft is not cut.
      if (bed_flat_ok) translate([-50, -50, e - 1e-3]) cube([total_len + 100, 100, 100]);
    }
    sphere(e, $fn = sph_fn);
  }
}

if (part == "hook") hook_print();
else if (part == "view") from_print() hook_print();
