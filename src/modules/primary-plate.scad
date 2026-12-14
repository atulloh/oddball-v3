include<../globals.scad>;
use<../modules/shapes.scad>;
use<../modules/mx-switch.scad>;
use<../modules/mx-cutout.scad>;
use<../modules/keycap.scad>;
use<../modules/plate.scad>;
use<../modules/plate-extension.scad>;
use<../modules/bottom-case.scad>; 
use<../modules/pcb-outline.scad>;

btu_diameter = 4.8;

module primaryPlate(){

    linear_extrude(PLATE_THICKNESS - 1.5)
        plateExtension(
            outline = PLATE_OUTLINE_U * 1U,
            bezel = PLATE_BEZEL,
            keys = KEYS);

    translate([0, 0, PLATE_THICKNESS - 1.5])
        linear_extrude(1.5)
            plate(
                outline = PLATE_OUTLINE_U * 1U,
                bezel = PLATE_BEZEL,
                keys = KEYS);
    
    if(false && DEBUG){

        translate([0,0, 
            + plate_offset 
            + PLATE_THICKNESS
            - TOP_OF_PLATE_TO_PCB_DISTANCE
            - 1.6])
            linear_extrude(1.6)
                pcbOutline($fn = LOW_RES);

        %for(key = KEYS){
            size = key[0];
            position = key[1];
            rotation = key[2];
            
            translate([0,0, plate_offset + PLATE_THICKNESS])
                translate((position + [0.5,0.5]) * 1U)
                    rotate([0,0,rotation])
                        translate(-[0.5,0.5] * 1U){
                            mx_switch($fn = LOW_RES);
                            keycap(size, $fn = LOW_RES);
                        }
        }       
    }

    // pcb bolt support
    translate([0,0, plate_offset - pcb_support_height])
        translate([0.5,3.25] * 1U)
            linear_extrude(pcb_support_height)
                circle(d = CASE_BOLT_SUPPOT_DIAMETER);
}

primaryPlate();

//if(DEBUG)
//    %bottomCase();