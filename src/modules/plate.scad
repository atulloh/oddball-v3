include<../globals.scad>;
use <./mx-cutout.scad>;

module plateHoles(keys = []){
    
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

module plate(
    outline = [],
    bezel = 0,
    keys = []){
    
    difference(){

        // main outline
        offset(delta = bezel)
            polygon(outline);

        plateHoles(keys);
    }
}

linear_extrude(10)
    plate(
        outline = PLATE_OUTLINE_L * UNIT,
        keys = KEYS_L);