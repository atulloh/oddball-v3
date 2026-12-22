include <../globals.scad>;
use<./pcb-outline.scad>;

module pcbKeys(){

        
    for(key = KEYS){
        size = key[0];
        position = key[1];
        rotation = key[2];

        translate((position + [0.5,0.5]) * UNIT)
            rotate([0,0,rotation])
                square([MX_CUTOUT_WIDTH, MX_CUTOUT_WIDTH], center = true);
    }

    translate(ROTARY_POSITION_U * UNIT + [1,1] * (UNIT - MX_CUTOUT_WIDTH) * 0.5)
        square([MX_CUTOUT_WIDTH, MX_CUTOUT_WIDTH]);

}

pcbKeys();