include <../globals.scad>;
use<../modules/shapes.scad>;

module daughterboardOutline(){
    difference(){
        offset(delta = DAUGHTERBOARD_TOLERANCE)
            polygon(DAUGHTERBOARD_OUTLINE_U * UNIT);

        for(bolt = DAUGHTERBOARD_BOLTS_U) {
            translate(bolt * UNIT)
                circle(d = DAUGHTERBOARD_BOLT_MOUNT_DIAMETER);
        }
    }   
}

daughterboardOutline();