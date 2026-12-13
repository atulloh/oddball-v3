include <../globals.scad>;
use <shapes.scad>

// draws a rough no-profile keycap at 0,0 1U space
module keycap(size = [1, 1]){
  
    raw_size = 18;
    height = 9;

    translate([1U * 0.5, 1U * 0.5, 7])
        linear_extrude(height, scale = [(size.x - 0.3) / size.x, (size.y - 0.3) / size.y])
          squircle(size * raw_size, 1, center = true);	
}

keycap();