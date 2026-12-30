include <../globals.scad>;

module pcbOutline(){

    pcbRadius = 2;
    big = 10;

    module rawOutline(){
        offset(delta = -(UNIT - MX_CUTOUT_WIDTH) * 0.5 + 1.5)
            polygon([for(position = TOP_CASE_OUTLINE_U) position] * UNIT);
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
            translate((position + [0.5,0.5]) * UNIT)
                circle(r = 0.5);
        }

        // PCB bolt
        // TODO
        *translate([0.5,3.25] * UNIT)
            circle(r = 0.5);
    }
}

pcbOutline();