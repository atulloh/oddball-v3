include<../globals.scad>;
include<./shapes.scad>;

circle_d = 30;
inner_circle_d = 8;

module engraving(){
    
    translate([-circle_d * 0.666, 0]){

        // D
        translate([circle_d * 0,0]){
            difference(){
                circle(d = circle_d);

                circle(d = inner_circle_d);

                translate([-circle_d / 4, 0])
                    square([circle_d / 2, circle_d], center = true);
            }
            
            translate([-circle_d / 6, 0])
                square([circle_d / 3, circle_d], center = true);
        }
        
        // E
        translate([circle_d * 0.666,0]){
            difference(){
                circle(d = circle_d);

                difference(){
                    circle(d = inner_circle_d);
                    square([inner_circle_d + 100, 3], center = true);
                }

                translate([0,-4 ])
                    square([10, 2.5]);
            }
        }
        
        // X
        translate([circle_d * 1.333,0]){
            difference(){
                circle(d = circle_d * 1.1);

                for (i = [0:3]) {   
                    rotate([0,0,i * 90])
                        translate([16,0])
                            rotate([0,0,45])
                                square([10,10], center = true);
                }
            }
        }

        // lines
        *translate([-circle_d * 0.333,-21.5])
            square([circle_d * 2.16666, 4]);

        *translate([-circle_d * 0.333,-27])
            square([circle_d * 2.16666, 4]);
    }
} 

engraving();