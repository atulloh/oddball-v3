include<../globals.scad>;
use<../modules/top-case.scad>;

intersection()
{
    rotate([-TYPING_ANGLE,0,0])    
        topCase();
    translate([-2,4,0])
        cube([23,42,13]);
}