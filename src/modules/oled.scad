include <../globals.scad>;
use <shapes.scad>

module oled(){
    
    linear_extrude(OLED_PCB_THICKNESS)
        squircle(OLED_PCB_SIZE, 1);

    translate([0,0,OLED_PCB_THICKNESS])
        linear_extrude(OLED_SCREEN_THICKNESS)
            translate(OLED_SCREEN_OFFSET)
                squircle(OLED_SCREEN_SIZE, 1);
}

oled();