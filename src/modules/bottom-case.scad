include<../globals.scad>;
use<../modules/shapes.scad>;
use<../modules/top-case.scad>;
use<../modules/daughterboard.scad>;
use<../modules/engraving.scad>;

module bottomCase(){

    difference()
    {
        union(){
            linear_extrude(100)
                projection()
                    rotate([0,-HAND_ROTATION_Z,0])
                    linear_extrude(0.001)
                        polygon(TOP_CASE_OUTLINE_U * 1U);
        }

        rotate([0,-HAND_ROTATION_Z,0]){
            linear_extrude(1000)
                square([1000,1000], true);
        }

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

*if(DEBUG)
    %topCase();