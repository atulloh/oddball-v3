include<../globals.scad>;

height = 16;

module diffuser(){

    union(){
        difference(){
            linear_extrude(height)
                difference(){
                    circle(diffuser_outer_radius - TOLERENCE);
                    circle(diffuser_inner_radius + TOLERENCE);
                }
            
            linear_extrude(height - DIFFUSER_SUPPORT_HEIGHT)
                for (i = [0:3]) {   
                                                        
                    angle = 120 * i;

                    rotate([0,0,angle])
                        translate([0,diffuser_outer_radius * 0.5,0])
                            square([DIFFUSER_SUPPORT_WIDTH + TOLERENCE * 2, diffuser_outer_radius + 1], center = true);
                }
        }

        translate([0,0,height - DIFFUSER_SUPPORT_HEIGHT])
            linear_extrude(DIFFUSER_SUPPORT_HEIGHT)
                difference(){
                    circle(diffuser_outer_radius - TOLERENCE + DIFFUESR_TOP_OFFSET);
                    circle(diffuser_inner_radius + TOLERENCE);
                }
    }
}

diffuser();