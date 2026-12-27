// Leaf Vibration: actuator cradle and support arm
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// The stand carries the actuator weight so the leaf feels only the contact tip. Nominal 25 mm exciter.
// Revision 3 (2026-12-18): cradle arm is a slim filleted neck to a rounded bolt boss; support bar is a diamond truss
// with a rounded end; chamfered contact tip. Exciter seat, bolt holes and clamp bore are unchanged.
include <oasis_lib.scad>
part = "all";  // "all" or one of: cradle, contact-tip, arm
module ext_y(y0, y1) { translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(height = y1 - y0) children(); }
module cradle() {
  difference() {
    union() {
      hull() { cylinder(d=31.8, h=0.6); translate([0, 0, 0.6]) cylinder(d=33, h=12.6); cylinder(d=31.4, h=14); }   // cup, softened edges
      // neck: 8 mm wide and 9 mm tall, filleted into the cup and the 14 x 14 bolt boss
      intersection() {
        translate([14, -7, 0]) cube([30, 14, 14]);
        linear_extrude(14) offset(r=-3) offset(r=3) union() {
          circle(d=33); translate([14, -4]) square([16, 8]); translate([30, -7]) rr2(0, 0, 14, 14, 3);
        }
      }
    }
    translate([16.5, -8, 9]) ext_y(0, 16) polygon([[3, 0], [13.5, 0], [13.5, 6], [1, 6]]);  // lower the neck top
    translate([0,0,3]) cylinder(d=25.4, h=20);
    translate([0,0,-1]) cylinder(d=10, h=8);
    translate([36, 0, 7]) rotate([90,0,0]) hole(4.3, 40);
  }
}
module rr2(x0, y0, x1, y1, r) { hull() for (x = [x0 + r, x1 - r], y = [y0 + r, y1 - r]) translate([x, y]) circle(r = r); }
module contact_tip() { hull() { cylinder(d=7, h=0.5); translate([0, 0, 0.5]) cylinder(d=8, h=1.5); } translate([0,0,1.9]) cylinder(d1=5, d2=2.4, h=10); }
module arm() {
  rod_clamp(12, w=14);
  difference() {
    hull() {                                                             // bar: rounded top edges and far end
      translate([-78, -4, 0]) cube([69, 8, 1]);
      for (y = [-1, 1]) translate([-78, y, 11]) rotate([0, 90, 0]) cylinder(r=3, h=69);
      for (z = [4, 10]) translate([-84, 4, z]) rotate([90, 0, 0]) cylinder(r=4, h=8);
      translate([-88, -4, 0]) cube([1, 8, 1]);
      translate([-88, -1, 13]) cube([1, 2, 1]);
    }
    for (x=[8:8:24]) translate([-88 + x, 0, 7]) rotate([90,0,0]) hole(4.3);
    // truss: diamond windows (51-degree sides) and pointed windows along the bottom flange; nothing to bridge
    for (i = [0:4]) translate([-56 + i * 10, 0, 0]) ext_y(-5, 5) polygon([[0, 2], [4, 7], [0, 12], [-4, 7]]);
    for (i = [0:3]) translate([-51 + i * 10, 0, 0]) ext_y(-5, 5) polygon([[-2.7, 2], [2.7, 2], [0, 5.4]]);
  }
}

mat_scale() if (part == "cradle") cradle();
mat_scale() if (part == "contact-tip") contact_tip();
mat_scale() if (part == "arm") arm();
mat_scale() if (part == "all") {
  translate([20, 20, 0]) cradle();
  translate([80, 20, 0]) contact_tip();
  translate([100, 70, 0]) arm();
}
