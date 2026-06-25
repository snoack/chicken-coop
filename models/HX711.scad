include <BOSL2/std.scad>
include <BOSL2/screws.scad>

$fn=64;

width=27;
length=60;
height=12;
thickness=2;
overlap=4;
slop=1; //0.8;

module box(size) {
  cuboid(
    size, rounding=5,
    edges=[FWD+LEFT, FWD+RIGHT, BACK+LEFT, BACK+RIGHT]) children();
}

xdistribute(width*1.5) {
  diff()
  box([width,length,height])
  {
    align(TOP, inside=true)
    tag("remove")
    {
      tag_scope()
      diff()
      box([width-thickness*2, length-thickness*2, height-thickness])
      align([FRONT+LEFT, FRONT+RIGHT, BACK+LEFT, BACK+RIGHT], BOTTOM, inside=true, overlap=-5)
      tag("remove")
        cyl(d=12.75, h=height-overlap-thickness);
      box([width-thickness*slop, length-thickness*slop, overlap]);
    }
    align([FRONT+LEFT, FRONT+RIGHT, BACK+LEFT, BACK+RIGHT], BOTTOM, inside=true, overlap=3.8)
      screw_hole("M3",head="flat",counterbore=0,l=10,orient=DOWN);
    
    // cable holes
    align([FRONT+TOP, BACK+TOP], inside=true) {
      tag("remove")
      let (r=3.1)
        cuboid([r*2,thickness,overlap/2+r], rounding=r, edges=[BOTTOM+LEFT, BOTTOM+RIGHT]);
    } 
  }

  diff()
  box([width,length,height])
  {
    align(TOP, inside=true)
    tag("remove")
    {
      tag_scope()
      diff()
      box([width-thickness*2, length-thickness*2, height-thickness])
      align([FWD+LEFT, FWD+RIGHT, BACK+LEFT, BACK+RIGHT], BOTTOM, inside=true, overlap=-5)
      tag("remove")
      tag_scope()
      diff()
      cyl(d=12.75, h=height);
      tag_scope()
      diff()
        box([width, length, overlap])
        tag("remove")
        box([width-thickness, length-thickness, overlap]);
    }
    
    align([FWD+LEFT, FWD+RIGHT, BACK+LEFT, BACK+RIGHT], TOP, inside=true, overlap=5.15)
      cyl(h=4.25, d=4, chamfer2=-2.25, chamfang=82.5, from_end=true);
      
      
    // cable holes
    align([BACK+TOP, FRONT+TOP], inside=true)
    tag("remove")
    let (r=3.1)
      cuboid([r*2,thickness,overlap/2+r], rounding=r, edges=[BOTTOM+LEFT, BOTTOM+RIGHT]);
  }
}