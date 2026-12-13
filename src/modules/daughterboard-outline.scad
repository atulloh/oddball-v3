include <../globals.scad>;

module daughterboardOutline(){
    difference(){
        
        // daughterboard PCB
        circle(r = diffuser_outer_radius - DAUGHTERBOARD_CLEARANCE);
        
        translate([-diffuser_outer_radius * 0.5, diffuser_outer_radius + USB_OFFSET_Y - DAUGHTERBOARD_CLEARANCE, 0])
            square(diffuser_outer_radius);

        // bolt cutouts
        for(bolt = DAUGHTERBOARD_BOLTS)
            translate(bolt)
                circle(d = CASE_BOLT_DIAMETER);
    }
}

daughterboardOutline();