include<../globals.scad>;
include<./mx-cutout.scad>;
include<./shapes.scad>;

notch_width = 8;
notch_depth = 2;

module plateExtension(
    outline = [],
    bezel = 0,
    keys = []){
    
    difference(){

        // main outline
        offset(delta = bezel)
            polygon(outline);

        // switch holes
        for(key = keys){
            size = key[0];
            position = key[1];
            rotation = key[2];
            stablisers = key[3];
            stabliser_rotation = key[4];
            
            translate((position + [0.5,0.5]) * UNIT)
                rotate([0,0,rotation]){
                    translate(-size * 0.5 * UNIT)
                        mx_cutout(
                            size = size,
                            stablisers = stablisers,
                            stabliserRotation = stabliser_rotation);

                    // switch notches
                    squircle(
                        size = [notch_width, MX_CUTOUT_WIDTH + notch_depth],
                        radius = MX_CUTOUT_CORNER_RADIUS,
                        center = true);
                    
                        translate([-notch_width * 0.5, MX_CUTOUT_WIDTH * 0.5])
                            rotate([0, 0, 90])
                                inverseCorner(radius = notch_depth * 0.25);
                    
                        translate([notch_width * 0.5, MX_CUTOUT_WIDTH * 0.5])
                            rotate([0, 0, 0])
                                inverseCorner(radius = notch_depth * 0.25);
                    
                        translate([-notch_width * 0.5, -MX_CUTOUT_WIDTH * 0.5])
                            rotate([0, 0, 180])
                                inverseCorner(radius = notch_depth * 0.25);
                    
                        translate([notch_width * 0.5, -MX_CUTOUT_WIDTH * 0.5])
                            rotate([0, 0, -90])
                                inverseCorner(radius = notch_depth * 0.25);

                    // stab opening
                    stab_spacing = [for(i = STAB_SPACINGS) if (floor(size.x) == i.x) i][0];
                    if(stablisers && stab_spacing){

                        extra = 1;

                        rotate([0,0, stabliser_rotation]){
                            translate([-stab_spacing[1] * 0.5, 0])
                                squircle(
                                    size = [8, UNIT + extra],
                                    radius = MX_CUTOUT_CORNER_RADIUS,
                                    center = true);
                            translate([stab_spacing[1] * 0.5, 0])
                                squircle(
                                    size = [8, UNIT + extra], 
                                    radius = MX_CUTOUT_CORNER_RADIUS,
                                    center = true);      
                            translate([0, -UNIT * 0.25 - extra * 0.5])
                                squircle(
                                    size = [UNIT, UNIT * 0.5], 
                                    radius = MX_CUTOUT_CORNER_RADIUS,
                                    center = true);      
                        }
                    }
                }
        }
    }
}

plateExtension(
    outline = [[0,0], [0,UNIT], [UNIT,UNIT], [UNIT,0]],
    keys = [key()]);