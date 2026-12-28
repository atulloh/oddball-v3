include <../globals.scad>;
use<../modules/shapes.scad>;

module daughterboardOutline(){
    difference(){
        
        // daughterboard PCB
        squircle(DAUGHTERBOARD_SIZE, 4, true);

        // bolt cutouts
        translate([-DAUGHTERBOARD_BOLT_OFFSET, 0])
            circle(d = CASE_BOLT_DIAMETER);
        
        translate([DAUGHTERBOARD_BOLT_OFFSET, 0])
            circle(d = CASE_BOLT_DIAMETER);
    }
}

daughterboardOutline();