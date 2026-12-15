include <../globals.scad>;

module pcbOutline(){

    pcbRadius = 2;
    big = 10;

    module rawOutline(){
        offset(delta = -(1U - MX_CUTOUT_WIDTH) * 0.5 + 1.5)
            polygon([for(position = PLATE_OUTLINE_U) position] * 1U);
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

        // PCB bolt
        // TODO
        *translate([0.5,3.25] * 1U)
            circle(r = 0.5);
    }
}

pcbOutline();