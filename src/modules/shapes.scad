module corner(radius){
    if(radius > 0)
        intersection(){
            square([radius,radius]);
            translate([radius, radius])
                circle(radius);
        }
}

module inverseCorner(radius){
    if(radius > 0)
        difference(){
            square([radius,radius]);
            translate([radius, radius])
                circle(radius);
        }
}

// draws a square with rounded corners
module squircle(
    size = [1,1],
    radius = 1,
    center = false){
    
    x = size[0];
    y = size[1];
    radius = min(x * 0.5, min(y * 0.5, radius));
    translation = [0,0];

    module body(){
    
        corner(radius);
        
        translate([0, y])        
            rotate([0,0,-90])
                corner(radius);
        
        translate([x, y])        
            rotate([0,0,180])
                corner(radius);
        
        translate([x, 0])        
            rotate([0,0, 90])
                corner(radius);
        
        if(radius > 0 && radius * 2 < x){
            translate([radius, 0])
                square([x - 2 * radius, radius]);

            translate([radius, y - radius])
                square([x - 2 * radius, radius]);
        }
        
        if(radius * 2 < y)
            translate([0, radius])
                square([x, y - radius * 2]);
    }
    
    if(center)
        translate([-x * 0.5, -y * 0.5])
            body();
    else
        body();
}