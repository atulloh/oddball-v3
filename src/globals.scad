// measurements are in millimetres
// angles are in degrees

// drawing options
DEBUG = true;
DRAW_HIGH_RES = true;
HIGH_RES = 70;
LOW_RES = 10;
$fn = DRAW_HIGH_RES ? HIGH_RES : LOW_RES;

// maufacturing
THREE_D = 1;
CNC = 2;
METHOD = CNC;
TOLERENCE = METHOD == THREE_D ? 0.25 : 0.127;

UNIT = 19.05;
MX_CUTOUT_WIDTH = 14;
MX_CUTOUT_CORNER_RADIUS = 0.25;

HAND_ROTATION_Z = 15;
//HAND_ROTATION = [5, -8.5, 0];
//THUMB_ROTATION = [10, -2, -10.25];
//THUMB_OFFSET = [80.5, -22, 8.5];

// plate
PLATE_BEZEL = 1;
PLATE_CUTOUT_RADIUS = 0.5;
PLATE_THICKNESS = 4;
//PLATE_OUTLINE_U = [
//        [0, 0.00],
//        [0, 3.00],
//        [2, 3.00],
//        [2, 3.25],
//        [3, 3.25],
//        [3, 3.37],
//        [4, 3.37],
//        [4, 3.25],
//        [5, 3.25],
//        [5, 3.12],
//        [6, 3.12],
//        [6, -0.025],
//       // [6.425, -0.12],
//        //[6.15, -1.3],
//        [5.19, -1.075],
//        [5.16, -1.2],
//        [4.16, -0.96],
//        [4.45, 0.25],
//        [4, 0.25],
//        [4, 0.37],
//        [3, 0.37],
//        [3, 0.25],
//        [2, 0.25],
//        [2, 0.00]];

PLATE_OUTLINE_U = [
        [0, 0.00],
        [0, 3.00],
        [2, 3.00],
        [2, 3.25],
        [3, 3.25],
        [3, 3.37],
        [4, 3.37],
        [4, 3.25],
        [5, 3.25],
        [5, 3.12],
        [6, 3.12],
        [6, -0.025],
        [5.45, -0.025],
        [5.19, -1.075],
        [5.16, -1.2],
        [4.16, -0.96],
        [4.45, 0.25],
        [4, 0.25],
        [4, 0.37],
        [3, 0.37],
        [3, 0.25],
        [2, 0.25],
        [2, 0.00]];



// top case
TOP_CASE_BEZEL = 5;
TOP_CASE_CLEARANCE = 0;
// TODO: better name; this is the extra height added to the case top after all other heights (e.g. pcb clearance, plate thickness, etc) have been taken into account
//TOP_CASE_OUTLINE_U = [
//        [0, 0.00],
//        [0, 3.00],
//        [2, 3.25],
//        [3, 3.37],
//        [4, 3.37],
//        [5, 3.25],
//        [6, 3.12],
//        [6.425, -0.12],
//        [6.15, -1.3],
//        [5.15, -1.2]];

TRACKBALL_DIAMETER = 25;
TRACKBALL_POSITION_U = [6.3, -1];
TRACKBALL_CLEARANCE = 1.5;

function circle_tangent_point(point, center, radius, side) =
    let(v = point - center,
        distance = norm(v),
        angle = atan2(v.y, v.x) + side * acos(radius / distance))
    center + radius * [cos(angle), sin(angle)];

function circle_arc_points(center, radius, start_angle, end_angle, segments = 32) =
    [for (i = [0 : segments])
        let(angle = start_angle + (end_angle - start_angle) * i / segments)
        center + radius * [cos(angle), sin(angle)]];

trackball_clearance_radius_U = (TRACKBALL_DIAMETER * 0.5 + TRACKBALL_CLEARANCE) / UNIT;
trackball_upper_tangent = circle_tangent_point(
    [6, 3.12], TRACKBALL_POSITION_U, trackball_clearance_radius_U, -1);
trackball_lower_tangent = circle_tangent_point(
    [0, 0], TRACKBALL_POSITION_U, trackball_clearance_radius_U, 1);

TOP_CASE_OUTLINE_U = [
        [0, 0.00],
        [0, 3.00],
        [2, 3.25],
        [3, 3.37],
        [4, 3.37],
        [5, 3.25],
        [6, 3.12],
        each circle_arc_points(
            TRACKBALL_POSITION_U,
            trackball_clearance_radius_U,
            atan2(trackball_upper_tangent.y - TRACKBALL_POSITION_U.y,
                  trackball_upper_tangent.x - TRACKBALL_POSITION_U.x),
            atan2(trackball_lower_tangent.y - TRACKBALL_POSITION_U.y,
                  trackball_lower_tangent.x - TRACKBALL_POSITION_U.x))
    ];

// case bolts
CASE_BOLT_DIAMETER = 2.4;
CASE_BOLT_HEAD_DIAMETER = 4;
CASE_BOLT_HEAD_HEIGHT = 1.5;
CASE_BOLT_X_OFFSET = 0;//-1.5;
CASE_BOLT_FRONT_Y_OFFSET = 0;// PLATE_BEZEL + UNIT;
CASE_BOLT_REAR_Y_OFFSET = 0;// PLATE_BEZEL;
CASE_BOLT_LONG_LENGTH = 16;
CASE_BOLT_SHORT_LENGTH = 6.5;
CASE_BOLT_THREAD_DEPTH = 3.5;
CASE_BOLT_SUPPOT_DIAMETER = 5;

// this is just a data object stored as an array    
function caseBolt(
position = [0, 0],
length = 0) = [
    position,
    length];

CASE_BOLTS = [
    caseBolt(
                [1, 0] * UNIT + [0, 0],
    CASE_BOLT_SHORT_LENGTH),
    caseBolt(
                [1, 3] * UNIT + [0,0],
    CASE_BOLT_LONG_LENGTH),
    caseBolt(
                [5, -1] * UNIT + [0,0],
    CASE_BOLT_SHORT_LENGTH),
    caseBolt(
                [5, 3] * UNIT + [-CASE_BOLT_X_OFFSET, CASE_BOLT_REAR_Y_OFFSET],
    CASE_BOLT_LONG_LENGTH)];

PCB_BOLT_SUPPORT_CLEARANCE = 2.5;
PCB_BACK_OFFSET = 4.37 + (TOP_CASE_BEZEL - 1) / UNIT + (1 - MX_CUTOUT_WIDTH / UNIT) * 0.5;
PCB_INNER_WIDTH_OFFSET = 3 / UNIT;
PCB_OUTLINE = [
        [0, 0],
    // bump
        [0, (CASE_BOLTS[0][0].y - TOP_CASE_BEZEL - PLATE_BEZEL - PCB_BOLT_SUPPORT_CLEARANCE) / UNIT],
        [PCB_BOLT_SUPPORT_CLEARANCE / UNIT, (CASE_BOLTS[0][0].y - TOP_CASE_BEZEL - PLATE_BEZEL) / UNIT],
        [0, (CASE_BOLTS[0][0].y - TOP_CASE_BEZEL - PLATE_BEZEL + PCB_BOLT_SUPPORT_CLEARANCE) / UNIT],
    // bump
        [0, (CASE_BOLTS[1][0].y - TOP_CASE_BEZEL - PLATE_BEZEL - PCB_BOLT_SUPPORT_CLEARANCE) / UNIT],
        [PCB_BOLT_SUPPORT_CLEARANCE / UNIT, (CASE_BOLTS[1][0].y - TOP_CASE_BEZEL - PLATE_BEZEL) / UNIT],
        [0, (CASE_BOLTS[1][0].y - TOP_CASE_BEZEL - PLATE_BEZEL + PCB_BOLT_SUPPORT_CLEARANCE) / UNIT],
        [0, PCB_BACK_OFFSET],
        [1 + PCB_INNER_WIDTH_OFFSET, PCB_BACK_OFFSET],
        [1 + PCB_INNER_WIDTH_OFFSET, 1],
        [5 - PCB_INNER_WIDTH_OFFSET, 1],
        [5 - PCB_INNER_WIDTH_OFFSET, PCB_BACK_OFFSET],
        [7, PCB_BACK_OFFSET],
    // bump
        [7, (CASE_BOLTS[3][0].y - TOP_CASE_BEZEL - PLATE_BEZEL - PCB_BOLT_SUPPORT_CLEARANCE) / UNIT],
        [7 - PCB_BOLT_SUPPORT_CLEARANCE / UNIT, (CASE_BOLTS[3][0].y - TOP_CASE_BEZEL - PLATE_BEZEL) / UNIT],
        [7, (CASE_BOLTS[3][0].y - TOP_CASE_BEZEL - PLATE_BEZEL + PCB_BOLT_SUPPORT_CLEARANCE) / UNIT],
    // bump
        [7, (CASE_BOLTS[2][0].y - TOP_CASE_BEZEL - PLATE_BEZEL - PCB_BOLT_SUPPORT_CLEARANCE) / UNIT],
        [7 - PCB_BOLT_SUPPORT_CLEARANCE / UNIT, (CASE_BOLTS[2][0].y - TOP_CASE_BEZEL - PLATE_BEZEL) / UNIT],
        [7, (CASE_BOLTS[2][0].y - TOP_CASE_BEZEL - PLATE_BEZEL + PCB_BOLT_SUPPORT_CLEARANCE) / UNIT],
        [7, 0]];

// keys

// this is just a data object stored as an array    
function key(
size = [1, 1],
position = [0, 0],
rotation = 0,
stablisers = "pcb",
stabliserRotation = 0) = [
    size,
    position,
    rotation,
    stablisers,
    stabliserRotation];


KEYS = [
    key(position = [0, 0]),
    key(position = [0, 1]),
    key(position = [0, 2]),
    key(position = [1, 0]),
    key(position = [1, 1]),
    key(position = [1, 2]),
    key(position = [2, 0.25]),
    key(position = [2, 1.25]),
    key(position = [2, 2.25]),
    key(position = [3, 0.37]),
    key(position = [3, 1.37]),
    key(position = [3, 2.37]),
    key(position = [4, 0.25]),
    key(position = [4, 1.25]),
    key(position = [4, 2.25]),
    key(position = [5, 0.12]),
    key(position = [5, 1.12]),
    key(position = [5, 2.12]),
    key(position = [4.3, -0.96], size = [1, 1.25], rotation = -13)];
  //  key(position = [5.3, -1.08], size = [1, 1.25], rotation = -13)];

STAB_SPACINGS = [
        [2, 23.88],
        [3, 38.10],
        [7, 114.3],
        [8, 133.35],
        [9, 133.35],
        [10, 133.35]];

KEYCAP_BOTTOM_HEIGHT_ABOVE_PLATE = 8; // AKA the side profile bezel

// bearing and housing
BEARING_DIAMETER = 4.5;
BEARING_BOLT_TOP_DIAMETER = 4;
BEARING_BOLT_TOP_HEIGHT = 1.5;
BEARING_BOLT_LENGTH = 4;
BEARING_ANGLE = 26;

// trackball
TRACKBALL_RING_BEZEL = 3;
TRACKBALL_RING_BOTOM_BEZEL = 5.75;
TRACKBALL_HEIGHT_ABOVE_PLATE = 17 - 0.5; // measured from trackball centre
TRACKBALL_RING_HEIGHT_ABOVE_KEYCAP_BOTTOM = 11;

// PCB
PCB_HEIGHT = 1.6;
PCB_UNDERSIDE_CLEARANCE = 3;
TOP_OF_PLATE_TO_PCB_DISTANCE = 5;

// PCB bolts
PCB_BOLTS_U = [
// [0.5, 3.25],
// [1, 1],
// [6, 1],
// [6, 3]
];
PCB_BOLT_LENGTH = 6;

// rotary encoder
ROTARY_POSITION_U = [0,3.5];
ROTARY_CUTOUT_SIZE = [15, 17]; // TODO: measure, probably want to include pins
ROTARY_ABOVE_CUTOUT_SIZE = 19;

// OLED
// specs: https://www.banggood.com/Geekcreit-0_96-Inch-4Pin-Blue-Yellow-IIC-I2C-OLED-Display-Module-Geekcreit-for-Arduino-products-that-work-with-official-Arduino-boards-p-969144.html?utm_design=18&utm_email=1613958031_2324&utm_source=emarsys&utm_medium=Shipoutinform190813&utm_campaign=trigger-logistics&utm_content=leander&sc_src=email_2671705&sc_eh=e18979d65dcec11d1&sc_llid=27987691&sc_lid=104858042&sc_uid=IXc4uzXbsD&cur_warehouse=CN
OLED_PCB_SIZE = [29, 27.94];
OLED_PCB_CLEARANCE = [1, 1];
OLED_POSITION_U = [6, 4.4 + TOP_CASE_BEZEL / UNIT - ((OLED_PCB_SIZE.y * 0.5 + OLED_PCB_CLEARANCE.y) / UNIT)];
OLED_PCB_THICKNESS = 1;
OLED_SCREEN_SIZE = [26, 14];
OLED_SCREEN_THICKNESS = 1;
OLED_SCREEN_OFFSET = [0, 2];

// sensor is the PMW3360
// datasheet: https://d3s5r33r268y59.cloudfront.net/datasheets/9604/2017-05-07-18-19-11/PMS0058-PMW3360DM-T2QU-DS-R1.50-26092016._20161202173741.pdf
SENSOR_CLEARANCE = 2.4 - 0.5; // TODO: check
SENSOR_COVER_HIEGHT = 3.4; // TODO: check
SENSOR_LENS_SIZE = [20, 22.35];
SENDOR_LENS_RADIUS = 7.5;

// daughterboard
DAUGHTERBOARD_THICKNESS = 1.6;
DAUGHTERBOARD_BOLT_OFFSET = 6;
DAUGHTERBOARD_BOLT_MOUNT_DIAMETER = 6;
DAUGHTERBOARD_TOLERANCE = 0.5;
DAUGHTERBOARD_CLEARANCE = 1;
DAUGHTERBOARD_POSITION_Z = 8;
DAUGHTERBOARD_OUTLINE_U = [
    [3.75,2.2],
    [5.5,2.2],
    [5.5,2.95],
    [4.15,3.15],
    [3.75,3.15]];

// TRRS
TRRS_CONNECTOR_SIZE = 3.5;
TRRS_INNER_CUTOUT_CLEARANCE = 1;
TRRS_OUTER_CUTOUT_CLEARANCE = 4;

// M2 inserts
M2_HOLE_DIAMETER = METHOD == THREE_D ? 3.2 : 2;

// diffuser
DIFFUSER_WIDTH = 2;
DIFFUSER_SUPPORT_WIDTH = 5;
DIFFUSER_SUPPORT_HEIGHT = 5;
DIFFUESR_TOP_OFFSET = 1;

// USB cutout

USB_CONNECTOR_SIZE = [9, 2.7, 2.37];
USB_INNER_CUTOUT_CLEARANCE = 1;
USB_OUT_CUTOUT_CLEARANCE = 6;
USB_OFFSET_Y = -2;

// computed constants

bearing_radius = BEARING_DIAMETER * 0.5;

top_case_height =
+ KEYCAP_BOTTOM_HEIGHT_ABOVE_PLATE
+ TOP_OF_PLATE_TO_PCB_DISTANCE
+ PCB_HEIGHT
+ PCB_UNDERSIDE_CLEARANCE
+ TOP_CASE_CLEARANCE;

plate_offset =
+ top_case_height
- KEYCAP_BOTTOM_HEIGHT_ABOVE_PLATE
- PLATE_THICKNESS;

daughterboard_offset =
+ plate_offset
+ PLATE_THICKNESS
+ TRACKBALL_HEIGHT_ABOVE_PLATE
- TRACKBALL_DIAMETER * 0.5
- SENSOR_CLEARANCE
- SENSOR_COVER_HIEGHT
- DAUGHTERBOARD_THICKNESS;

trackball_to_ring =
- TRACKBALL_HEIGHT_ABOVE_PLATE
+ KEYCAP_BOTTOM_HEIGHT_ABOVE_PLATE
+ TRACKBALL_RING_HEIGHT_ABOVE_KEYCAP_BOTTOM;

trackball_ring_radius =
sqrt(
(TRACKBALL_DIAMETER * TRACKBALL_DIAMETER) / 4 -
trackball_to_ring * trackball_to_ring)
+ TRACKBALL_RING_BEZEL
+ TRACKBALL_CLEARANCE;

diffuser_inner_radius = trackball_ring_radius + TRACKBALL_RING_BOTOM_BEZEL - TRACKBALL_RING_BEZEL;
diffuser_outer_radius = diffuser_inner_radius + DIFFUSER_WIDTH;

pcb_support_height = TOP_OF_PLATE_TO_PCB_DISTANCE - PLATE_THICKNESS;
