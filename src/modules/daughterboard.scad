include <../globals.scad>;
use <./shapes.scad>;
use <./daughterboard-outline.scad>;

module daughterboard(){

    // USB connector
    translate([-USB_CONNECTOR_SIZE.x * 0.5, diffuser_outer_radius + USB_OFFSET_Y - DAUGHTERBOARD_CLEARANCE, DAUGHTERBOARD_THICKNESS]){
        linear_extrude(USB_CONNECTOR_SIZE.z){
            square([USB_CONNECTOR_SIZE.x, USB_CONNECTOR_SIZE.y]);

            translate([0,-6.25])
                square([USB_CONNECTOR_SIZE.x, 6.25]);
        }
    }

    linear_extrude(DAUGHTERBOARD_THICKNESS)
        daughterboardOutline();
}

daughterboard();