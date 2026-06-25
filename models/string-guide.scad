include <BOSL2/std.scad>

$fn=96;
rotate_extrude(320)
translate([1.75,0]) {
  square([1,8]);
  square([3,1]);
}