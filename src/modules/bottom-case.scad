include<../globals.scad>;
use<../modules/shapes.scad>;
use<../modules/top-case.scad>;
use<../modules/daughterboard.scad>;
use<../modules/engraving.scad>;

module bottomCase(){
    coverage = 4;
    sx = [0, 0];
    sy = [0, -2.56];

    cutout_min_offset = 6;
    cutout_max_offset = 8;
    cutout_extra_height = 1;

    max_outline_u_x = max([for(i = TOP_CASE_OUTLINE_U) i.x]);
    max_outline_u_y = max([for(i = TOP_CASE_OUTLINE_U) i.y]);
    
    underside_tolerence = TOLERENCE + 0.5;

    faces = [
        [0,1,2,3],
        [4,5,1,0],
        [7,6,5,4],
        [5,6,2,1],
        [6,7,3,2],
        [7,4,0,3]];

    case_space_verts = 
        [for (p = TOP_CASE_OUTLINE_U) [
            p.x * 1U + (sign(p.x - max_outline_u_x * 0.5) > 0 ? coverage + 0.5 : -coverage - 0.5), 
            p.y * 1U + (sign(p.y - max_outline_u_y * 0.5) > 0 ? coverage : -coverage + 4) + TOP_CASE_BEZEL + PLATE_BEZEL]];

    world_space_verts = 
        [for (p = case_space_verts) [
            p.x,
            p.y * cos(TYPING_ANGLE),
            p.y * sin(TYPING_ANGLE)]];

    floor_verts =
        [for (p = world_space_verts) [
            p.x + (sign(p.x - max_outline_u_x * 0.5 * 1U) < 0 ? sx[0] : sx[1]),
            p.y + (sign(p.y - max_outline_u_y * 0.5 * 1U) < 0 ? sy[0] : sy[1]),
            0
        ]];
        
    vertices = 
        concat(
            floor_verts,
            world_space_verts
        );

    above_fill = 3;
    usb_cover_width = 2.25;

    difference()
    {
        union(){
            polyhedron(vertices, faces);
            
            rotate([TYPING_ANGLE,0,0])
                translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0]){
                    translate([0, TRACKBALL_POSITION_U.y * 1U, 0])
                        translate([
                            max_outline_u_x * 1U * 0.5,
                            diffuser_outer_radius + USB_OFFSET_Y + usb_cover_width * 0.5,
                            daughterboard_offset + USB_CONNECTOR_SIZE.z * 0.25 + (USB_OUT_CUTOUT_CLEARANCE + cutout_extra_height - TOLERENCE) * 0.5 + DAUGHTERBOARD_THICKNESS]){

                            // extra bar on top
                            cube([
                                max_outline_u_x * 1U - underside_tolerence * 2,
                                usb_cover_width,
                                (USB_CONNECTOR_SIZE.z + USB_OUT_CUTOUT_CLEARANCE) * 0.5 + cutout_extra_height - TOLERENCE], center = true);
                        }

                    

                    linear_extrude(above_fill)
                        difference(){
                            union(){
                                offset(delta = -underside_tolerence)
                                    polygon(TOP_CASE_OUTLINE_U * 1U);

                                translate([underside_tolerence, max_outline_u_y * 1U - underside_tolerence, 0])
                                    square([max_outline_u_x * 1U - underside_tolerence * 2, underside_tolerence]);
                            }

                            translate([0, -TOP_CASE_BEZEL - PLATE_BEZEL, 0])
                                for(bolt = CASE_BOLTS){
                                    translate(bolt[0])
                                        circle(d = CASE_BOLT_SUPPOT_DIAMETER + underside_tolerence * 2);
                                }
                        }
                }
        }

        daughterboard_spacing = 1;

        rotate([TYPING_ANGLE,0,0])
            translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0]){
                translate(TRACKBALL_POSITION_U * 1U){
                    
                    daughterboard_mount_height = 0.5;
                    daughterboard_cutout_depth = -daughterboard_offset + above_fill + daughterboard_mount_height + 0.01;

                    translate([0,0, daughterboard_offset]){

                        *%daughterboard();
                        
                        // daughterboard cutout
                        translate([0,0, -daughterboard_mount_height]){
                            difference(){
                                linear_extrude(daughterboard_cutout_depth)
                                    circle(r = diffuser_outer_radius + daughterboard_spacing);

                                // backfill over usb cutout
                                linear_extrude(daughterboard_cutout_depth)
                                    translate([-diffuser_outer_radius, diffuser_outer_radius + USB_OFFSET_Y, 0])
                                        square(diffuser_outer_radius * 2);
                                
                                for(bolt = DAUGHTERBOARD_BOLTS)
                                    translate(bolt)
                                        linear_extrude(daughterboard_mount_height)
                                            circle(d = DAUGHTERBOARD_BOLT_MOUNT_DIAMETER);
                            }

                            // sensor cutout
                            sensor_cutout_depth = 3;
                            translate([0, 0, -sensor_cutout_depth])
                                linear_extrude(sensor_cutout_depth + 0.01)
                                    squircle(
                                        size = [20, 22.35],
                                        radius = 7.55,
                                        center = true);

                            // cable channel
                            channel_size = [16,6];
                            rotate([0,0,30]){
                                translate([diffuser_outer_radius + channel_size.x * 0.5 - 3, 0, daughterboard_mount_height + DAUGHTERBOARD_THICKNESS]){
                                    linear_extrude(20 + 0.01){
                                        squircle(
                                            size = channel_size,
                                            radius = 1,
                                            center = true);

                                        ra = 10;
                                        translate([channel_size.x * 0.5, channel_size.y * 0.5 - ra])
                                            circle(r = ra);
                                    }
                                }
                            }

                            translate([0,0,-CASE_BOLT_THREAD_DEPTH + daughterboard_mount_height + DAUGHTERBOARD_THICKNESS])
                                for(bolt = DAUGHTERBOARD_BOLTS)
                                    translate(bolt)
                                        linear_extrude(CASE_BOLT_THREAD_DEPTH + 0.01)
                                            circle(d = M2_HOLE_DIAMETER);
                        }

                        // usb channel
                        translate([0, diffuser_outer_radius - cutout_max_offset + usb_cover_width * 0.5, USB_CONNECTOR_SIZE.z * 0.5 + DAUGHTERBOARD_THICKNESS])
                            rotate([-90,0,0]){
                                linear_extrude(100)
                                    squircle([USB_CONNECTOR_SIZE.x + USB_INNER_CUTOUT_CLEARANCE, USB_CONNECTOR_SIZE.z + USB_INNER_CUTOUT_CLEARANCE], 1, true);

                                translate([0, 0, 6])
                                    linear_extrude(100)
                                        squircle([USB_CONNECTOR_SIZE.x + USB_OUT_CUTOUT_CLEARANCE, USB_CONNECTOR_SIZE.z + USB_OUT_CUTOUT_CLEARANCE], 2, true);           
                            }
                    }
                }
        
                much = 100;

                for(bolt = CASE_BOLTS)
                    translate([0,0, -bolt[1] + CASE_BOLT_THREAD_DEPTH - 0.5])
                        translate(bolt[0] - [0, TOP_CASE_BEZEL + PLATE_BEZEL]){

                            translate([0,0, CASE_BOLT_HEAD_HEIGHT])
                                cylinder(d = CASE_BOLT_DIAMETER, h = 100);

                            cylinder(
                                d1 = CASE_BOLT_HEAD_DIAMETER,
                                d2 = CASE_BOLT_DIAMETER,
                                h = CASE_BOLT_HEAD_HEIGHT);

                            translate([0,0, - much])
                                cylinder(
                                    d = CASE_BOLT_HEAD_DIAMETER,
                                    h = much);
                        }
            }

        scale = 0.7;

        translate([
            (floor_verts[1].x - floor_verts[0].x) / 2 + floor_verts[0].x,
            (floor_verts[2].y - floor_verts[0].y) / 2 + floor_verts[0].y,
            0]){
            linear_extrude(0.5){

                difference(){
                    circle(r = 40 * scale);
                
                    scale([-scale,scale,scale])
                        engraving();
                }

                
                    *scale([-scale,scale,scale])
                        engraving();
            }
            
            *linear_extrude(1)
                difference(){
                    square([50,10], center = true);
                    scale([-1,scale,scale])
                        engraving();
                }
        }
    }
}    

bottomCase();

*if(DEBUG)
    %topCase();