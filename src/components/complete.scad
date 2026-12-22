include<../globals.scad>;
use<../modules/top-case-left.scad>;
use<../modules/bottom-case.scad>;
use<../modules/mx-switch.scad>;
use<../modules/keycap.scad>;

topCaseLeft();
bottomCase();

*rotate([0, -HAND_ROTATION_Z, 0]) {
    translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0]) {

        for (key = KEYS) {
            size = key[0];
            position = key[1];
            rotation = key[2];

            translate([0, 0, plate_offset + PLATE_THICKNESS])
                translate((position + [0.5, 0.5]) * UNIT)
                    rotate([0, 0, rotation])
                        translate(-[0.5, 0.5] * UNIT) {
                            mx_switch($fn = LOW_RES);
                            keycap(size, $fn = LOW_RES);
                        }
        }
    }
}