include <../globals.scad>;

module pcbOutline(
    keys = KEYS_L,
    topCaseOutline = TOP_CASE_OUTLINE_L,
    hasTrackball = false){

    pcbRadius = 2;
    big = 10;

    module rawOutline(){
        offset(delta = -(UNIT - MX_CUTOUT_WIDTH) * 0.5 + 1.5)
            polygon([for(position = topCaseOutline) position] * UNIT);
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

        for(key = keys){
            position = key[1];
            translate((position + [0.5,0.5]) * UNIT)
                circle(r = 0.5);
        }

        // PCB bolt
        for(bolt = PCB_BOLTS)
            translate(bolt * UNIT)
                circle(r = 0.5);
        
        if(hasTrackball){
            translate(TRACKBALL_POSITION_U * UNIT)
                circle(r = 0.5);
        }
    }
}

pcbOutline();