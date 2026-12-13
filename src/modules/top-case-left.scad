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

module topCaseLeft(){

    rotate([0,0,0]){
        rotate([0,0,10]){
            difference(){
                union(){
                    translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0]){
                        
                        // we are now working in the plate plane with 1U 0,0

                        difference(){
                            union(){
                                difference(){

                                    union(){

                                        // main slab
                                        linear_extrude(top_case_height)
                                            offset(delta = TOP_CASE_BEZEL + PLATE_BEZEL)
                                                polygon(TOP_CASE_OUTLINE_U * 1U);

                                        // ring around ball
                                        translate(TRACKBALL_POSITION_U * 1U)                        
                                            translate([0,0, plate_offset + PLATE_THICKNESS + KEYCAP_BOTTOM_HEIGHT_ABOVE_PLATE])
                                                cylinder(
                                                    r1 = trackball_ring_radius + TRACKBALL_RING_BOTOM_BEZEL - TRACKBALL_RING_BEZEL,
                                                    r2 = trackball_ring_radius,
                                                    h = TRACKBALL_RING_HEIGHT_ABOVE_KEYCAP_BOTTOM,
                                                    $fn = HIGH_RES);
                                    }

                                    // plate cutouts
                                    translate([0,0, plate_offset]){
                                        linear_extrude(top_case_height - plate_offset){
                                            plate(
                                                outline = PLATE_OUTLINE_U * 1U,
                                                bezel = PLATE_BEZEL);

                                            translate((ROTARY_POSITION_U + [0.5, 0.5]) * 1U)
                                                circle(d = ROTARY_ABOVE_CUTOUT_SIZE);

                                            translate(OLED_POSITION_U * 1U )
                                                translate(OLED_SCREEN_OFFSET)
                                                    squircle(
                                                        size = OLED_SCREEN_SIZE,
                                                        radius = 2,
                                                        center =  true);
                                        }
                                    }
                                    
                                    // below plate cutout
                                    tiny = 0.005;
                                    translate([0,0,-tiny])
                                        linear_extrude(plate_offset + tiny * 2)
                                            polygon(TOP_CASE_BOTTOM_OUTLINE_U * 1U);
                                }
                            } 
                        }

                        // above plate swich openings
                        translate([0,0,plate_offset]){
                                    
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
                        
                        if(DEBUG){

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

                    // case bolt supports
                    union(){
                        for(bolt = CASE_BOLTS){
                            translate(bolt[0])
                                linear_extrude(plate_offset)
                                    circle(d = CASE_BOLT_SUPPOT_DIAMETER);
                        }
                    }
                }
                
                // pcb bolt
                translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0]){
                    translate([0,0, plate_offset - pcb_support_height - TOLERENCE])
                        translate([0.5,3.25] * 1U)
                            linear_extrude(PCB_BOLT_LENGTH - DAUGHTERBOARD_THICKNESS + 1 + TOLERENCE)
                                circle(d = M2_HOLE_DIAMETER);
                }

                for(bolt = CASE_BOLTS)
                    translate(bolt[0])
                        translate([0, 0, -0.005])
                            cylinder(d = M2_HOLE_DIAMETER, h = CASE_BOLT_THREAD_DEPTH);
            }
        }
    }
}

topCaseLeft();

//if(DEBUG)
//    %bottomCase();