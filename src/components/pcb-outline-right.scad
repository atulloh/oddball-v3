include<../globals.scad>;
use<../modules/pcb-outline.scad>;

pcbOutline(
    keys = KEYS_BASE,
    topCaseOutline = TOP_CASE_OUTLINE_R,
    hasTrackball = true);