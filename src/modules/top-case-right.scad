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

module topCaseRight(keys = []) {

    rotate([0, -HAND_ROTATION_Z, 0]) {

        difference() {
            union() {
                translate([TOP_CASE_BEZEL + PLATE_BEZEL, TOP_CASE_BEZEL + PLATE_BEZEL, 0]) {

                    // we are now working in the plate plane with UNIT 0,0

                    difference() {
                        union() {
                            difference() {

                                union() {

                                    // main slab
                                    linear_extrude(top_case_height)
                                        offset(delta = TOP_CASE_BEZEL + PLATE_BEZEL) {
                                            polygon(TOP_CASE_OUTLINE_U * UNIT);
                                        }
                                    
                                    translate([TRACKBALL_POSITION_U.x * UNIT,TRACKBALL_POSITION_U.y * UNIT, top_case_height ]){
                                        cylinder(
                                            h = 5, 
                                            r1 = TRACKBALL_DIAMETER * 0.5 + TRACKBALL_CLEARANCE + TOP_CASE_BEZEL + PLATE_BEZEL - 2.7,
                                            r2 = TRACKBALL_DIAMETER * 0.5 + TRACKBALL_CLEARANCE + 2, 
                                            center = false);
                                    }
                                }

                                // plate cutouts
                                translate([0, 0, plate_offset]) {
                                    linear_extrude(top_case_height - plate_offset) {
                                        plate(
                                        outline = PLATE_OUTLINE_U * UNIT,
                                        bezel = PLATE_BEZEL);
                                    }
                                }

                                // below plate cutout
                                tiny = 0.005;
                                translate([0, 0, -tiny])
                                    linear_extrude(plate_offset + tiny * 2) {
                                        polygon(TOP_CASE_OUTLINE_U * UNIT);

                                        translate([TRACKBALL_POSITION_U.x * UNIT,TRACKBALL_POSITION_U.y * UNIT, top_case_height ])
                                        {
//                                            circle(
//                                            r1 = TRACKBALL_DIAMETER * 0.5 + TRACKBALL_CLEARANCE + TOP_CASE_BEZEL +
//                                                PLATE_BEZEL - 2.7,
//                                            r2 = TRACKBALL_DIAMETER * 0.5 + TRACKBALL_CLEARANCE + 2,
//                                            center = false);
                                        }
                                    }
                                        
                                // trackball
                                translate([
                                    TRACKBALL_POSITION_U.x * UNIT,
                                    TRACKBALL_POSITION_U.y * UNIT,
                                    0]){
                                        // TOOD: switch to pmw + offset
                                        translate([0,0, PCB_HEIGHT + PCB_UNDERSIDE_CLEARANCE + TRACKBALL_DIAMETER * 0.5 + TRACKBALL_CLEARANCE + 5])
                                            sphere(d = TRACKBALL_DIAMETER + TRACKBALL_CLEARANCE * 2);
                                        
                                        translate([0,0, SENSOR_COVER_HIEGHT])
                                            // laser channel
                                            linear_extrude(top_case_height){
                                                reduction = 4;
                                                squircle(
                                                size = SENSOR_LENS_SIZE - [reduction, reduction],
                                                radius = 5,
                                                center = true
                                                );
                                            }
                                }
                            }
                        }
                    }

                    // above plate swich openings
                    translate([0, 0, plate_offset]) {

                        linear_extrude(PLATE_THICKNESS - 1.5)
                            plateExtension(
                            outline = PLATE_OUTLINE_U * UNIT,
                            bezel = PLATE_BEZEL,
                            keys = KEYS);

                        translate([0, 0, PLATE_THICKNESS - 1.5])
                            linear_extrude(1.5)
                                plate(
                                outline = PLATE_OUTLINE_U * UNIT,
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
                                translate((position + [0.5, 0.5]) * UNIT)
                                    rotate([0, 0, rotation])
                                        translate(-[0.5, 0.5] * UNIT) {
                                            mx_switch($fn = LOW_RES);
                                            keycap(size, $fn = LOW_RES);
                                        }
                        }
                        
                        // trackball
                        %translate([
                            TRACKBALL_POSITION_U.x * UNIT,
                            TRACKBALL_POSITION_U.y * UNIT,
                            PCB_HEIGHT + PCB_UNDERSIDE_CLEARANCE + TRACKBALL_DIAMETER * 0.5 + 5 // TOOD: switch to pmw + offset
                            ]){
                            
                            sphere(d = TRACKBALL_DIAMETER);
                        }    
                    }

                    // PCB bolt supports
                    for (bolt = PCB_BOLTS) {
                        translate([
                                bolt.x * UNIT,
                                bolt.y * UNIT,
                                plate_offset - pcb_support_height])
                            linear_extrude(pcb_support_height) 
                                circle(d = PCB_BOLT_SUPPOT_DIAMETER);
                    }

                    // case bolt supports
                    for (bolt = CASE_BOLTS) {
                        translate([
                            bolt[0].x * UNIT,
                            bolt[0].y * UNIT,
                            BOTTOM_CASE_INTERLOCk]) {
                            rotate([0, 0, bolt[1]]) {
                                linear_extrude(plate_offset - BOTTOM_CASE_INTERLOCk) {
                                    // leg
                                    translate([0, bolt[2] * 0.5])
                                        square([CASE_BOLT_SUPPOT_DIAMETER, bolt[2]], center = true);
                                    // tip
                                    translate([0, bolt[2], 0])
                                        circle(d = CASE_BOLT_SUPPOT_DIAMETER);
                                }
                            }
                        }
                    }
                }
            }
            
            translate([TOP_CASE_BEZEL + PLATE_BEZEL, TOP_CASE_BEZEL + PLATE_BEZEL, 0]) {
                
                // PCB bolt holes
                for (bolt = PCB_BOLTS) {
                    translate([
                            bolt.x * UNIT,
                            bolt.y * UNIT,
                            plate_offset - pcb_support_height])
                        linear_extrude(PCB_BOLT_LENGTH + 1 - PCB_HEIGHT)
                            circle(d = M2_HOLE_DIAMETER);
                }
            
                // case bolt holes 
                for (bolt = CASE_BOLTS) {
                    translate(bolt[0] * UNIT)
                        rotate([0, 0, bolt[1]])
                            translate([0, bolt[2], 0]) {
                                
                                linear_extrude(plate_offset + PLATE_THICKNESS)
                                    circle(d = CASE_BOLT_DIAMETER);
                                
                                translate([0,0,plate_offset + PLATE_THICKNESS - CASE_BOLT_HEAD_HEIGHT])
                                    cylinder(d1 = CASE_BOLT_DIAMETER, d2 = CASE_BOLT_HEAD_DIAMETER, h = CASE_BOLT_HEAD_HEIGHT);
                            }
                }
            }
        }
    }
}

if(DEBUG)
    %bottomCase();

topCaseRight();
