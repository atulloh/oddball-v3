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

module topCase(
    keys = KEYS_L,
    plateOutline = PLATE_OUTLINE_L,
    topCaseOutline = TOP_CASE_OUTLINE_L,
    hasTrackball = false) {

    rotate([0, -HAND_ROTATION_Z, 0]) {

        difference() {
            union() {
                translate([TOP_CASE_BEZEL + PLATE_BEZEL, TOP_CASE_BEZEL + PLATE_BEZEL, 0]) {

                    // we are now working in the plate plane with UNIT 0,0

                    // main slab
                    linear_extrude(top_case_height)
                        offset(delta = TOP_CASE_BEZEL + PLATE_BEZEL) {
                            polygon(topCaseOutline * UNIT);
                        }

                    // trackball ring
                    if (hasTrackball) {
                        translate([TRACKBALL_POSITION_U.x * UNIT, TRACKBALL_POSITION_U.y * UNIT, top_case_height])
                            {
                                cylinder(
                                h = 5,
                                r1 = TRACKBALL_DIAMETER * 0.5 + TRACKBALL_CLEARANCE + TOP_CASE_BEZEL +
                                    PLATE_BEZEL - 2.7,
                                r2 = TRACKBALL_DIAMETER * 0.5 + TRACKBALL_CLEARANCE + 2,
                                center = false);
                            }
                    }

                    if (DEBUG) {

                        %translate([0, 0,
                                        +plate_offset
                                        + PLATE_THICKNESS
                                    - TOP_OF_PLATE_TO_PCB_DISTANCE
                                - 1.6])
                            linear_extrude(1.6)
                                pcbOutline($fn = LOW_RES);

                        %for (key = keys) {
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

                        if (hasTrackball) {
                            *%translate([
                                    TRACKBALL_POSITION_U.x * UNIT,
                                    TRACKBALL_POSITION_U.y * UNIT,
                                            PCB_HEIGHT + PCB_UNDERSIDE_CLEARANCE + TRACKBALL_DIAMETER * 0.5 + 5
                                // TOOD: switch to pmw + offset
                                ]) {

                                sphere(d = TRACKBALL_DIAMETER);
                            }
                        }
                    }
                }
            }
            
            translate([TOP_CASE_BEZEL + PLATE_BEZEL, TOP_CASE_BEZEL + PLATE_BEZEL, 0]) {

                // switch openings
                translate([0, 0, plate_offset]) {

                    linear_extrude(PLATE_THICKNESS - 1.5)
                        plateExtensionHoles(keys = keys);

                    translate([0, 0, PLATE_THICKNESS - 1.5])
                        linear_extrude(1.5)
                            plateHoles(keys = keys);
                }
                
                // above plate cutout
                translate([0, 0, plate_offset + PLATE_THICKNESS])
                    linear_extrude(top_case_height - plate_offset) 
                        offset(delta = PLATE_BEZEL)
                            polygon(plateOutline * UNIT);

                difference() {

                    // below plate cutout
                    linear_extrude(plate_offset)
                        polygon(topCaseOutline * UNIT);
                    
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

                if(hasTrackball) {
                    translate(TRACKBALL_POSITION_U * UNIT) {
                        
                        // TOOD: switch to pmw + offset
                        translate([0, 0, PCB_HEIGHT + PCB_UNDERSIDE_CLEARANCE + TRACKBALL_DIAMETER * 0.5
                            + TRACKBALL_CLEARANCE + 5]) {
                            
                            sphere(d = TRACKBALL_DIAMETER + TRACKBALL_CLEARANCE * 2);

                            // bearing cutouts
                            for (i = [0:2]) {

                                angle = 120 * i - 30;

                                rotate([0, 0, angle]) {
                                    
                                    // ball
                                    rotate([0, -90 + BEARING_ANGLE, 0])
                                        translate([0, 0, -(TRACKBALL_DIAMETER + BEARING_DIAMETER) * 0.5]) {

                                            if (DEBUG)
                                                %sphere(d = BEARING_DIAMETER);

                                            translate([0, 0, -BEARING_DIAMETER * 0.5])
                                                cylinder(
                                                d = BEARING_DIAMETER + TOLERENCE * 2,
                                                h = BEARING_DIAMETER);
                                        }
                                    
                                    // bolt
                                    rotate([0,-90 + BEARING_ANGLE + 16])
                                        // minus a little extra to ensure it can be tight against the bearing
                                        translate([0,0,-TRACKBALL_DIAMETER * 0.5 - 0.5]){

                                            translate([0,0, -(BEARING_BOLT_LENGTH + TOLERENCE * 2)])
                                                cylinder(
                                                d = M2_HOLE_DIAMETER,
                                                h = BEARING_BOLT_LENGTH + TOLERENCE * 2
                                                );

                                            translate([0, 0, -(BEARING_BOLT_TOP_HEIGHT + TOLERENCE * 2) ])
                                                cylinder(
                                                d1 = M2_HOLE_DIAMETER,
                                                d2 = BEARING_BOLT_TOP_DIAMETER,
                                                h = BEARING_BOLT_TOP_HEIGHT + TOLERENCE * 2
                                                );
                                        }
                                }
                            }
                        }

                        translate([0, 0, SENSOR_COVER_HIEGHT])
                            // laser channel
                            linear_extrude(top_case_height) {
                                reduction = 4;
                                squircle(
                                size = SENSOR_LENS_SIZE - [reduction, reduction],
                                radius = 5,
                                center = true
                                );
                            }
                    }
                }
                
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

topCase();
