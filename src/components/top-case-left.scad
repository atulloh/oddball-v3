include<../globals.scad>;
use<../modules/top-case.scad>;

rotate([0,HAND_ROTATION_Z,0])
    topCase(
        keys = KEYS_L,
        plateOutline = PLATE_OUTLINE_L,
        topCaseOutline = TOP_CASE_OUTLINE_L,
        hasTrackball = false);