include <BOSL2/std.scad>

inner_height=25;
inner_width=25;
thickness_walls=3;
thickness_bottom=2;
width=inner_width+thickness_walls*2;
height=inner_height+thickness_bottom;
brim1=7;
brim2=16;
length1 = 150;
length2 = 100;


ushape = union(
  difference(
    rect([width, height]),
    back(thickness_bottom/2, rect([width-thickness_walls*2, height-thickness_bottom]))
  ),
  left((brim1-brim2)/2, fwd((height-thickness_bottom)/2, rect([width+brim1+brim2, thickness_bottom])))
);


l_path = [
  [0, 0],
  [length1, 0],
  [length1, length2]
];

//region(ushape);
//stroke(l_path, width=1);
//ydistribute(length2*3) {
  path_sweep2d(ushape, l_path);
  //yflip() path_sweep2d(ushape, l_path);
//}