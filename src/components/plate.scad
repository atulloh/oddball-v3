include<../globals.scad>;
use<../modules/mx-switch.scad>;
use<../modules/keycap.scad>;
use<../modules/plate.scad>;
use<../modules/plate-extension.scad>;

translate([0,0, PLATE_THICKNESS - 1.5])
    linear_extrude(1.5)
        plate(
            outline = PLATE_OUTLINE_L * UNIT,
            keys = KEYS_L,
            bezel = PLATE_BEZEL,
            $fn = 100);

linear_extrude(PLATE_THICKNESS - 1.5)
    plateExtension(
        outline = PLATE_OUTLINE_L * UNIT,
        keys = KEYS_L,
        bezel = PLATE_BEZEL,
        $fn = 100);
        
if(DEBUG)
    %for(key = KEYS_L){
        size = key[0];
        position = key[1];
        rotation = key[2];
        stabRotation = key[4];

        translate([0,0, PLATE_THICKNESS])
            translate((position + [0.5,0.5]) * UNIT)
                rotate([0,0, max(rotation, stabRotation)])
                    translate(-[0.5,0.5] * UNIT){
                        mx_switch();
                        keycap(size);
                    }
    }