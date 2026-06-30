$fn=64;

flange_guide=1.5;
flange_wall=1;
flange_thickness=flange_guide+flange_wall;
spool_width=7;

module flange() {
  offset=(flange_thickness/4);
  translate([0,0,-(flange_wall/2)]) cylinder(flange_wall, d=40, center=true);
  translate([0,0,flange_guide/2]) cylinder(flange_guide, d1=40, d2=30, center=true);
}

difference() {
  union() {
    translate([0,0,(spool_width+flange_thickness)/2+0.25]) mirror([0,0,1]) flange();
    difference(){
      translate([0,0,-((spool_width+flange_thickness)/2+0.25)]) flange();
      translate([-16,0,0]) rotate([0, 0, 0]) cylinder(10000, d=2.5, center=true);
    }
    cylinder(spool_width, d=30, center=true);
  }
  difference() {
    cylinder(10000, d=6.15, center=true);
    translate([7.5,0,0]) cube([10,10,1000], center=true);
  }
}