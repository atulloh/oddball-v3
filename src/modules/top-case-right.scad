include<../globals.scad>;
use<../modules/shapes.scad>;
use<../modules/mx-switch.scad>;
use<../modules/mx-cutout.scad>;
use<../modules/keycap.scad>;
use<../modules/plate.scad>;
use<../modules/plate-extension.scad>;
use<../modules/daughterboard.scad>;
use<../modules/bottom-case.scad>;
use<../modules/pcb-outline.scad>;

module topCase(keys = []) {

    rotate([0, -HAND_ROTATION_Z, 0]) {

        difference() {
            union() {
                translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0]) {

                    // we are now working in the plate plane with 1U 0,0

                    difference() {
                        union() {
                            difference() {

                                union() {

                                    // main slab
                                    linear_extrude(top_case_height)
                                        offset(delta = TOP_CASE_BEZEL + PLATE_BEZEL) {
                                            polygon(TOP_CASE_OUTLINE_U * 1U);
                                            translate(TRACKBALL_POSITION_U * 1U){
                                                circle(d = TRACKBALL_DIAMETER);
                                            }
                                        }
                                }

                                // plate cutouts
                                translate([0, 0, plate_offset]) {
                                    linear_extrude(top_case_height - plate_offset) {
                                        plate(
                                        outline = PLATE_OUTLINE_U * 1U,
                                        bezel = PLATE_BEZEL);
                                    }
                                }

                                // below plate cutout
                                tiny = 0.005;
                                translate([0, 0, -tiny])
                                    linear_extrude(plate_offset + tiny * 2)
                                        polygon(TOP_CASE_OUTLINE_U * 1U);
                                        
                                // trackball
                                translate([
                                    TRACKBALL_POSITION_U.x * 1U,
                                    TRACKBALL_POSITION_U.y * 1U,
                                    PCB_HEIGHT + PCB_UNDERSIDE_CLEARANCE + TRACKBALL_DIAMETER * 0.5 + 5 // TOOD: switch to pmw + offset
                                    ]){
                                    
                                    sphere(d = TRACKBALL_DIAMETER + TRACKBALL_CLEARANCE * 2);
                                }                                
                            }
                        }
                    }

                    // above plate swich openings
                    translate([0, 0, plate_offset]) {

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
                    }

                    if (DEBUG) {

                        %translate([0, 0,
                                        + plate_offset
                                        + PLATE_THICKNESS
                                    - TOP_OF_PLATE_TO_PCB_DISTANCE
                                - 1.6])
                            linear_extrude(1.6)
                                pcbOutline($fn = LOW_RES);

                        %for (key = KEYS) {
                            size = key[0];
                            position = key[1];
                            rotation = key[2];

                            translate([0, 0, plate_offset + PLATE_THICKNESS])
                                translate((position + [0.5, 0.5]) * 1U)
                                    rotate([0, 0, rotation])
                                        translate(-[0.5, 0.5] * 1U) {
                                            mx_switch($fn = LOW_RES);
                                            keycap(size, $fn = LOW_RES);
                                        }
                        }
                        
                        // trackball
                        %translate([
                            TRACKBALL_POSITION_U.x * 1U,
                            TRACKBALL_POSITION_U.y * 1U,
                            PCB_HEIGHT + PCB_UNDERSIDE_CLEARANCE + TRACKBALL_DIAMETER * 0.5 + 5 // TOOD: switch to pmw + offset
                            ]){
                            
                            sphere(d = TRACKBALL_DIAMETER);
                        }    
                    }

                    // pcb bolt support
                    translate([0, 0, plate_offset - pcb_support_height])
                        translate([0.5, 3.25] * 1U)
                            linear_extrude(pcb_support_height)
                                circle(d = CASE_BOLT_SUPPOT_DIAMETER);

                    // case bolt supports
                    union() {
                        for (bolt = CASE_BOLTS) {
                            translate(bolt[0])
                                linear_extrude(plate_offset)
                                    circle(d = CASE_BOLT_SUPPOT_DIAMETER);
                        }
                    }
                }
            }

            // pcb bolt
            translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0]) {
                translate([0, 0, plate_offset - pcb_support_height - TOLERENCE])
                    translate([0.5, 3.25] * 1U)
                        linear_extrude(PCB_BOLT_LENGTH - DAUGHTERBOARD_THICKNESS + 1 + TOLERENCE)
                            circle(d = M2_HOLE_DIAMETER);

                for (bolt = CASE_BOLTS)
                translate(bolt[0])
                    translate([0, 0, -0.005])
                        cylinder(d = M2_HOLE_DIAMETER, h = CASE_BOLT_THREAD_DEPTH);
            }
        }
    }
}

%translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0])
    bottomCase();

topCaseRight();