include<../globals.scad>;
use<../modules/top-case.scad>;

mirror([1,0,0])
    rotate([0,HAND_ROTATION_Z,0])
        topCase(
            keys = KEYS_BASE,
            plateOutline = PLATE_OUTLINE_R,
            topCaseOutline = TOP_CASE_OUTLINE_R,
            hasTrackball = true);