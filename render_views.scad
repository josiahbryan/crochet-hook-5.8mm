// Fast review renders: imports the exported print-orientation STL and moves it back to the
// use frame (throat, pad and label facing +Z, axis on X), so PNGs do not re-run the CGAL work.
// v3: to_print() is translate([0, 0, lift]) with lift = tail_t / 2 - bed_flat = 4.7.
// view = "all" | "head" (first head_len mm only, so --viewall frames a close-up)
//        | "vertical" (tip pointing down the image)
//        | "label" | "flare" (close-ups of the two debossed labels)
stl = "frozen/crochet_hook_v3.f69aae23.stl";
view = "all";
head_len = 26;
lift = 4.7;

module use_frame() { translate([0, 0, -lift]) import(stl); }

if (view == "label") intersection() { use_frame(); translate([92, -20, -20]) cube([30, 40, 40]); }
else if (view == "flare") intersection() { use_frame(); translate([32, -20, -20]) cube([18, 40, 40]); }
else if (view == "head") intersection() { use_frame(); translate([-1, -20, -20]) cube([head_len + 1, 40, 40]); }
else if (view == "vertical") rotate([0, 0, 90]) use_frame();
else use_frame();
