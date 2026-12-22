include<../globals.scad>;
use<../modules/top-case.scad>;

intersection(){
    rotate([-TYPING_ANGLE,0,0])
        topCase();

    translate([UNIT * 3 , UNIT * 3 + 6,3])
        cylinder(r = trackball_ring_radius + 10,h = 50);
}