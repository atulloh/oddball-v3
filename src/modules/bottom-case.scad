include<../globals.scad>;
use<../modules/shapes.scad>;
use<../modules/top-case.scad>;
use<../modules/daughterboard.scad>;
use<../modules/engraving.scad>;

module bottomCase() {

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
                p.x * UNIT,// + (sign(p.x - max_outline_u_x * 0.5) > 0 ? coverage + 0.5 : -coverage - 0.5),
                p.y * UNIT]];// + (sign(p.y - max_outline_u_y * 0.5) > 0 ? coverage : -coverage + 4) + TOP_CASE_BEZEL + PLATE_BEZEL]];

    world_space_verts =
        [for (p = case_space_verts) [
            p.x * cos(HAND_ROTATION_Z),
            p.y,
            p.x * sin(HAND_ROTATION_Z)
        ]];

    // Project through one apex below the fixed left edge. Every side quad
    // therefore remains planar, while the long right side tapers inward.
    base_z = 0;
    apex_depth = 500;
    apex = [
        min([for (p = world_space_verts) p.x]),
        (min([for (p = world_space_verts) p.y]) + max([for (p = world_space_verts) p.y])) * 0.5,
        base_z - apex_depth
    ];

    function project_to_base(p) =
        let(t = (base_z - apex.z) / (p.z - apex.z))
        apex + (p - apex) * t;

    floor_verts = [for (p = world_space_verts) project_to_base(p)];

    vertices =
    concat(
    floor_verts,
    world_space_verts
    );

    translate([0,TOP_CASE_BEZEL + PLATE_BEZEL,0])
    difference()
        {
            union() {
                polyhedron(vertices, faces);
                //                linear_extrude(100)
                //                    projection()
                //                        rotate([0, -HAND_ROTATION_Z, 0])
                //                            linear_extrude(0.001)
                //                                polygon(TOP_CASE_OUTLINE_U * UNIT);
            }

            // This was a temporary visual clipping plane; it removed part of
            // the generated polyhedron from the final bottom case.

            //        translate([
            //            (floor_verts[1].x - floor_verts[0].x) / 2 + floor_verts[0].x,
            //            (floor_verts[2].y - floor_verts[0].y) / 2 + floor_verts[0].y,
            //            0]){
            //            linear_extrude(0.5){
            //
            //                difference(){
            //                    circle(r = 40 * scale);
            //                
            //                    scale([-scale,scale,scale])
            //                        engraving();
            //                }
            //
            //                
            //                    *scale([-scale,scale,scale])
            //                        engraving();
            //            }
            //            
            //            *linear_extrude(1)
            //                difference(){
            //                    square([50,10], center = true);
            //                    scale([-1,scale,scale])
            //                        engraving();
            //                }
            //        }
        }
}

bottomCase();

*if (DEBUG)
%topCase();
