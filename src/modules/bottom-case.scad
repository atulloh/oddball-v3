include<../globals.scad>;
use<../modules/shapes.scad>;
use<../modules/top-case-left.scad>;
use<../modules/daughterboard.scad>;
use<../modules/daughterboard-outline.scad>;
use<../modules/engraving.scad>;

module bottomCase(){

    max_outline_u_x = max([for (i = TOP_CASE_OUTLINE_U) i.x]);
    max_outline_u_y = max([for (i = TOP_CASE_OUTLINE_U) i.y]);

    outline_vertex_count = len(TOP_CASE_OUTLINE_U);

    faces = concat(
        [[for (i = [0 : outline_vertex_count - 1]) i]],
        [[for (i = [outline_vertex_count * 2 - 1 : -1 : outline_vertex_count]) i]],
        [for (i = [0 : outline_vertex_count - 1])
            [
                outline_vertex_count + i,
                outline_vertex_count + (i + 1) % outline_vertex_count,
                (i + 1) % outline_vertex_count,
            i
            ]]
    );

    case_space_verts = 
        [for (p = TOP_CASE_OUTLINE_U) [
            p.x * UNIT + TOP_CASE_BEZEL + PLATE_BEZEL,
            p.y * UNIT]];
    
    case_outline_center = [
        (min([for (p = case_space_verts) p.x]) + max([for (p = case_space_verts) p.x])) * 0.5,
        (min([for (p = case_space_verts) p.y]) + max([for (p = case_space_verts) p.y])) * 0.5
    ];
    bottom_case_overlap = 1;
    expanded_case_space_verts = [for (p = case_space_verts)
        let(radial = p - case_outline_center)
        case_outline_center + radial * ((norm(radial) + bottom_case_overlap) / norm(radial))
    ];
    
    world_space_verts =
        [for (p = expanded_case_space_verts) [
            p.x * cos(HAND_ROTATION_Z),
            p.y,
            p.x * sin(HAND_ROTATION_Z)
        ]];

    // Project through one apex below the fixed left edge. Every side quad
    // therefore remains planar, while the long right side tapers inward.
    base_z = -1;
    apex_depth = 500;
    apex = [
        min([for (p = world_space_verts) p.x]) + 30,
            (min([for (p = world_space_verts) p.y]) + max([for (p = world_space_verts) p.y])) * 0.5,
            base_z - apex_depth
        ];

    function project_to_base(p) =
    let(t = (base_z - apex.z) / (p.z - apex.z))
        apex + (p - apex) * t;

    floor_verts = [for (p = world_space_verts) project_to_base(p)];

    vertices = concat(floor_verts, world_space_verts);

    difference() {
        union() {
            translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0])
                polyhedron(vertices, faces);

            rotate([0, -HAND_ROTATION_Z, 0]) {

                translate([TOP_CASE_BEZEL + PLATE_BEZEL, TOP_CASE_BEZEL + PLATE_BEZEL, 0]) {
                    linear_extrude(1)
                        offset(-TOLERENCE) {
                            polygon(TOP_CASE_OUTLINE_U * UNIT);
                        }
                }
            }
        }

        translate([0, TOP_CASE_BEZEL + PLATE_BEZEL, 0]) {
            // Daughterboard
            translate([0,0,DAUGHTERBOARD_POSITION_Z - DAUGHTERBOARD_CLEARANCE]){
                
                // underside/supports
                linear_extrude(DAUGHTERBOARD_CLEARANCE)
                    difference(){
                        offset(DAUGHTERBOARD_TOLERANCE)
                            polygon(DAUGHTERBOARD_OUTLINE_U * UNIT);

                        translate([-DAUGHTERBOARD_BOLT_OFFSET, 0])
                            circle(d = DAUGHTERBOARD_BOLT_MOUNT_DIAMETER);
        
                        translate([DAUGHTERBOARD_BOLT_OFFSET, 0])
                            circle(d = DAUGHTERBOARD_BOLT_MOUNT_DIAMETER);
                    }
                
                translate([0,0,DAUGHTERBOARD_CLEARANCE]) {
                    linear_extrude(100)
                        offset(DAUGHTERBOARD_TOLERANCE)
                            polygon(DAUGHTERBOARD_OUTLINE_U * UNIT);
                    
                }
                
                // USB
                translate([80, 55.5, USB_CONNECTOR_SIZE.z * 0.5 + DAUGHTERBOARD_THICKNESS])
                    rotate([-90,0,0]){
                        linear_extrude(100)
                            squircle([USB_CONNECTOR_SIZE.x + USB_INNER_CUTOUT_CLEARANCE, USB_CONNECTOR_SIZE.z + USB_INNER_CUTOUT_CLEARANCE], 1, true);

                        translate([0, 0, 6])
                            linear_extrude(100)
                                squircle([USB_CONNECTOR_SIZE.x + USB_OUT_CUTOUT_CLEARANCE, USB_CONNECTOR_SIZE.z + USB_OUT_CUTOUT_CLEARANCE], 2, true);
                    }

                // TRRS
                translate([100, 53, TRRS_CONNECTOR_SIZE * 0.5 + DAUGHTERBOARD_THICKNESS])
                    rotate([-90,0,0]){
                        linear_extrude(100)
                            circle(TRRS_CONNECTOR_SIZE * 0.5 + TRRS_INNER_CUTOUT_CLEARANCE, true);

                        translate([0, 0, 6])
                            linear_extrude(100)
                                circle(TRRS_CONNECTOR_SIZE * 0.5 + TRRS_OUTER_CUTOUT_CLEARANCE, true);
                    }
            }
        }
    }
    
}

bottomCase();

if (DEBUG)
%topCaseLeft();
