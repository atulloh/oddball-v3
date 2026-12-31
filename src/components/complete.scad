include<../globals.scad>;
use<../modules/top-case.scad>;
use<../modules/bottom-case.scad>;
use<../modules/mx-switch.scad>;
use<../modules/keycap.scad>;

spread = 150;

translate([-spread,0,0]) {

    topCase(
        keys = KEYS_L,
        plateOutline = PLATE_OUTLINE_L,
        topCaseOutline = TOP_CASE_OUTLINE_L,
        hasTrackball = false);
    
    bottomCase();
}

translate([spread,0,0]) {

    mirror([1,0,0]){
        topCase(
            keys = KEYS_BASE,
            plateOutline = PLATE_OUTLINE_R,
            topCaseOutline = TOP_CASE_OUTLINE_R,
            hasTrackball = true);
    
        bottomCase(TOP_CASE_OUTLINE_R);
    }
}