include <../globals.scad>;
use<./shapes.scad>;
use<./mx-switch.scad>;
use<./keycap.scad>;

// helpful to aggregate an array's contents
function sum(v, i = 0, r = 0) = i < len(v) ? sum(v, i + 1, r + v[i]) : r;

// functions to calculate 2D outlines vertices for Cherry style stablisers plate cutouts

function plateBelow3UStabs(width) = [
    [width * UNIT * 0.5, +4.73],
    [+3.325, +4.73],
    [+3.325, +5.53],
    [-3.325, +5.53],
    [-3.325, +2.30],
    [-4.200, +2.30],
    [-4.200, -0.50],
    [-3.325, -0.50],
    [-3.325, -6.77],
    [-1.500, -6.77],
    [-1.500, -7.97],
    [+1.500, -7.97],
    [+1.500, -6.77],
    [+3.325, -6.77],
    [+3.325, -5.97],
    [width * UNIT * 0.5, -5.97]];

function plateEqualOrAbove3UStabs(width) = [
    [width * UNIT * 0.5, +2.30],
    [+3.325, +2.30],
    [+3.325, +5.53],
    [-3.325, +5.53],
    [-3.325, +2.30],
    [-4.200, +2.30],
    [-4.200, -0.50],
    [-3.325, -0.50],
    [-3.325, -6.77],
    [-1.500, -6.77],
    [-1.500, -7.97],
    [+1.500, -7.97],
    [+1.500, -6.77],
    [+3.325, -6.77],
    [+3.325, -2.30],
    [width * UNIT * 0.5, -2.30]];    

function pcbStabs() = [
    [+3.325, +5.53],
    [-3.325, +5.53],
    [-3.325, -7.97],
    [+3.325, -7.97]];

module mx_cutout(
    size = [1.0, 1.0],
    stablisers = "plate",
    stabliserRotation = 0){
    
    // translate into centred UNIT space
    translate(size * UNIT * 0.5){

        // main cutout
        squircle(
            size = [MX_CUTOUT_WIDTH, MX_CUTOUT_WIDTH], 
            radius = MX_CUTOUT_CORNER_RADIUS,
            center = true);

        // main cutout notches        
        notch_width = 3.5;
        notch_depth = 1;
        notch_offset = notch_width * 0.5 + 0.98;

        notches = [
          [-MX_CUTOUT_WIDTH * 0.5, + MX_CUTOUT_WIDTH * 0.5 - notch_offset, 0],
          [-MX_CUTOUT_WIDTH * 0.5, - MX_CUTOUT_WIDTH * 0.5 + notch_offset, 0],
          [+MX_CUTOUT_WIDTH * 0.5, - MX_CUTOUT_WIDTH * 0.5 + notch_offset, 180],
          [+MX_CUTOUT_WIDTH * 0.5, + MX_CUTOUT_WIDTH * 0.5 - notch_offset, 180],
        ];

        for (notch = notches)
            translate([notch.x, notch.y]){
                rotate([0,0,notch.z]) {
                    *squircle(
                    size = [notch_depth, notch_width],
                    radius = MX_CUTOUT_CORNER_RADIUS,
                    center = true);

                    translate([-notch_depth * 0.375, 0])
                        square(
                        size = [notch_depth * 0.75, notch_width],
                        center = true);

                    translate([-notch_depth * 0.875, 0])
                        square(
                        size = [notch_depth*0.25, notch_width - notch_depth * 0.5],
                        center = true);

                    translate([-notch_depth, notch_width * 0.5 - 0])
                        rotate([0, 0, -90])
                            corner(radius = notch_depth * 0.25);

                    translate([-notch_depth, -notch_width * 0.5])
                        rotate([0, 0, 0])
                            corner(radius = notch_depth * 0.25);

                    translate([0, notch_width * 0.5])
                        rotate([0, 0, 90])
                            inverseCorner(radius = notch_depth * 0.25);

                    translate([0, -notch_width * 0.5])
                        rotate([0, 0, 180])
                            inverseCorner(radius = notch_depth * 0.25);
                }
            }

        // stablisers

        stab_spacing = [for(i = STAB_SPACINGS) if (floor(size.x) == i.x) i][0];
        
        if(stab_spacing){
            rotate([0,0, stabliserRotation]){

                if(stablisers == "plate"){
                    
                    stab_outline = 
                        size.x < 3
                            ? plateBelow3UStabs(size.x)
                            : plateEqualOrAbove3UStabs(size.x);

                    translate([-stab_spacing[1] * 0.5, 0])
                        polygon(stab_outline);

                    translate([+stab_spacing[1] * 0.5, 0])
                        mirror([1,0])
                            polygon(stab_outline);
                }
                else if(stablisers == "pcb") {

                    stab_outline = 
                        size.x < 3
                            ? plateBelow3UStabs(size.x)
                            : plateEqualOrAbove3UStabs(size.x);

                    translate([-stab_spacing[1] * 0.5, -1.22])
                        squircle(
                            size = [6.65, 13.5], 
                            radius = MX_CUTOUT_CORNER_RADIUS,
                            center = true);

                    translate([+stab_spacing[1] * 0.5, -1.22])
                        mirror([1,0])
                            squircle(
                                size = [6.65, 13.5], 
                                radius = MX_CUTOUT_CORNER_RADIUS,
                                center = true);
                }
            }
        }
                
        if(DEBUG)
            %translate([1,1] * UNIT * -0.5){
                mx_switch($fn = 10);
                keycap(size, $fn = 10);
            }
    }    
}

// examples

example_sizes = [
    [1, 1],
    [2, 1],
    [2.25, 1],
    [2.5, 1],
    [2.75, 1],
    [2, 2],
    [3, 1],
    [7, 1],
    [8, 1],
    [9, 1],
    [10, 1]];

spacing = 2;

for (i = [0 : len(example_sizes) - 1]){
    translate([0, (sum([for(j = [0 : i]) example_sizes[j].y]) - example_sizes[i].y) * UNIT + i * spacing]){
        difference(){
            square([example_sizes[i].x + 1, example_sizes[i].y] * UNIT);
            translate([UNIT * 0.5, 0])
                mx_cutout(example_sizes[i]);
        }
    }
}