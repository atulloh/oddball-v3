include<../globals.scad>;
use <./mx-cutout.scad>;

module plate(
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
            stab_rotation = key[4];
            
            translate((position + [0.5,0.5]) * UNIT)
                rotate([0,0,rotation])
                    translate(-size * 0.5 * UNIT)
                        mx_cutout(
                            size = size,
                            stablisers = stablisers,
                            stabliserRotation = stab_rotation);
        }
    }
}

linear_extrude(10)
    plate(
        outline = PLATE_OUTLINE_U * UNIT,
        keys = KEYS);