include <../globals.scad>;

module pcbOutline(){

    pcbRadius = 2;
    big = 10;

    module rawOutline(){
        offset(delta = -(1U - MX_CUTOUT_WIDTH) * 0.5 + 1.5)
            polygon([for(position = PCB_OUTLINE) position] * 1U);
    }

    difference(){
        minkowski(){
            difference(){
                offset(delta = big)
                    rawOutline();

                minkowski(){
                    difference(){
                        offset(delta = big)
                            rawOutline();
                        
                        offset(delta = pcbRadius)
                            rawOutline();
                    }
                    circle(r = pcbRadius * 2);
                }
            }
            circle(r = pcbRadius);
        }

        for(key = KEYS){
            position = key[1];
            translate((position + [0.5,0.5]) * 1U)
                circle(r = 0.5);
        }

        // OLED pins
        for(i = [0:3]) {
            translate([6, 4.5] * 1U + [(-1.5 + i) * 2.54, 2])
                circle(r = 0.5);
        }

        // OLED spacers
        translate([6, 4.5] * 1U)
            for(x = [-1,1])
                for(y = [-1,1])
                    translate([x * 14, -11 + y * 13])
                        circle(r = 0.5);

        // encoder
        translate((ROTARY_POSITION_U + [0.5,0.5]) * 1U)
            circle(r = 0.5);

        // PCB bolt
        translate([0.5,3.25] * 1U)
            circle(r = 0.5);
    }
}

pcbOutline();