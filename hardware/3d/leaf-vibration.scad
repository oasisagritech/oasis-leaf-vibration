// Leaf Vibration: actuator cradle and support arm
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// The stand carries the actuator weight so the leaf feels only the contact tip. Nominal 25 mm exciter.
include <oasis_lib.scad>
part = "all";  // "all" or one of: cradle, contact-tip, arm
module cradle() {
  difference() {
    union() { cylinder(d=33, h=14); translate([14, -7, 0]) cube([30, 14, 14]); }
    translate([0,0,3]) cylinder(d=25.4, h=20);
    translate([0,0,-1]) cylinder(d=10, h=8);
    translate([36, 0, 7]) rotate([90,0,0]) hole(4.3, 40);
  }
}
module contact_tip() { cylinder(d=8, h=2); translate([0,0,1.9]) cylinder(d1=5, d2=2.4, h=10); }
module arm() { rod_clamp(12, w=14); translate([-88, -4, 0]) difference() { cube([79, 8, 14]); for (x=[8:8:24]) translate([x, 4, 7]) rotate([90,0,0]) hole(4.3); } }

if (part == "cradle") cradle();
if (part == "contact-tip") contact_tip();
if (part == "arm") arm();
if (part == "all") {
  translate([20, 20, 0]) cradle();
  translate([80, 20, 0]) contact_tip();
  translate([100, 70, 0]) arm();
}
