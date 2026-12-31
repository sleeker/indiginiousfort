// ============================================================================
// indiginiousfort — Shared Parametric Dimensions (all units in mm / degrees)
//
// Rework of Toddlers Fort V1 (1600 x 1600 mm footprint, 600 mm deck height,
// 600 mm upper toddler safety railing) using the MakerSpace / workshop flow.
// Replaces all external decking slats AND adds interior tunnel wall linings
// in 18 mm CNC-cut Marine Plywood with Indigenous-inspired 90 deg V-carve
// artwork matching the Indigenous Kitchen aesthetic.
//
// Measure your physical marine plywood sheets with digital calipers before
// final CAM export and update `sheet_thickness` below.
// ============================================================================

include <../workshop/scad-libs/workshop.scad>
include <../workshop/scad-libs/cnc_helpers.scad>

// --- Marine Plywood Stock & CNC Tooling ---
sheet_thickness   = 18.0;           // Nominal 18 mm Marine Plywood (measure actual!)
joint_clearance   = 0.20;           // CNC clearance (mm)
tool_dia          = ENDMILL_1_4_IN; // 6.35 mm (1/4") downcut / compression profile bit
detail_tool_dia   = ENDMILL_1_8_IN; // 3.175 mm (1/8") optional detail bit
vcarve_depth      = 2.0;            // 90 deg V-bit engraving depth (mm)
pilot_dia         = 3.5;            // Pre-drill pilot holes for 10G SS decking screws
show_pilots       = true;
export_2d         = false;          // Set true via -D export_2d=true for DXF export

// --- Fort Overall Dimensions (same footprint & layout as Toddlers Fort V1) ---
platform_w        = 1600;           // Outer footprint X & Y
deck_h            = 600;            // Lower fort / tunnel height (top of deck)
railing_h         = 600;            // Upper toddler safety railing height
ground_depth      = 600;            // Corner post embedment in concrete
post_w            = 90;             // 90 x 90 mm H4 Treated Pine corner posts
post_l            = 1800;           // 600 buried + 600 lower + 600 upper
frame_d           = 45;             // 90 x 45 mm H3 Treated Pine framing thickness
frame_w           = 90;             // 90 x 45 mm H3 Treated Pine framing face width
panel_w           = platform_w - 2 * post_w; // 1420 mm clear span between posts

// --- Panel Openings & Mini-Panel Widths ---
door_open_w       = 600;            // Front lower crawl-through doorway width
door_side_w       = (panel_w - door_open_w) / 2; // 410 mm left/right legs

ramp_open_w       = 850;            // Back upper opening for 800 mm climbing ramp
ramp_mini_w       = (panel_w - ramp_open_w) / 2; // 285 mm (Panels 6 & 7)

lad_open_w        = 650;            // Left upper opening for 600 mm rope ladder
lad_mini_w        = (panel_w - lad_open_w) / 2;  // 385 mm (Panels 8 & 9)

slide_open_w      = 450;            // Right upper opening for 400 mm toddler slide
slide_mini_w      = (panel_w - slide_open_w) / 2; // 485 mm (Panels 10 & 11)

// --- Marine Plywood Cladding Dimensions ---
// 565 mm panel height gives:
//   1) 20 mm bottom clearance off damp ground/grass (prevents plywood wicking)
//   2) 15 mm neat top timber-rail reveal under deck / top rail
//   3) Two 1420 x 565 mm panels nest side-by-side on a 1200 x 2400 mm sheet
//      (15 + 565 + 24 + 565 + 15 = 1184 mm <= 1200 mm), cutting sheet count from 9 to 5!
ply_h             = 565;
ply_bottom_offset = 20;             // Bottom of marine ply sits 20 mm above Z=0 (and Z=600)
door_cutout_h     = 490;            // Doorway opening Z=20..510 (matches 510 mm top-plate underside)
door_arch_r       = 55;             // Smooth rounded top corners on crawl-through doorway

// --- Platform Decking ---
deck_slat_w       = 90;             // 90 x 22 mm H3 pine (or 137 x 23 mm Ekodeck option)
deck_slat_t       = 22;

// --- Play Accessories (unchanged from Toddlers Fort V1) ---
slide_l           = 1800;
slide_h           = 600;
slide_w           = 400;
slide_ang         = asin(slide_h / slide_l);

ramp_w            = 800;
ramp_base         = 1000;
ramp_ang          = atan(deck_h / ramp_base);
ramp_l            = sqrt(ramp_base * ramp_base + deck_h * deck_h);

lad_w             = 600;
lad_base          = 500;
lad_ang           = atan(deck_h / lad_base);
lad_l             = sqrt(lad_base * lad_base + deck_h * deck_h);

// --- LowRider v4 CNC Nesting Constants ---
sheet_w           = LOWRIDER_V4_ENVELOPE[0]; // 1200 mm
sheet_l           = LOWRIDER_V4_ENVELOPE[1]; // 2400 mm
sheet_margin      = LOWRIDER_V4_MARGIN;      // 15 mm perimeter margin
part_gap          = 24;                      // >= 20 mm gap between nested parts

// Shared nesting coordinates on 1200 x 2400 mm sheets (origin at bottom-left)
// Large 1420 x 565 panels are rotated 90 deg so they occupy 565 (X) x 1420 (Y).
nest_col1_x       = sheet_margin;                          // 15 mm
nest_col2_x       = sheet_margin + ply_h + part_gap;       // 604 mm (ends at 1169 <= 1185)
nest_row1_y       = sheet_margin;                          // 15 mm (ends at 1435)
nest_row2_y       = sheet_margin + panel_w + part_gap;     // 1459 mm (ends at 2024 <= 2385)

// --- Visual Color Palette (Matching Indigenous Kitchen Ochre + Cream Finish) ---
col_post          = "#5C3A21";      // Dark H4 treated pine posts
col_frame         = "#C89B54";      // H3 treated pine 90x45 framing
col_deck          = "#B8894A";      // Timber/Ekodeck platform decking
col_ply_ext       = "#8C4622";      // Rich reddish-ochre stained marine ply (exterior)
col_ply_int       = "#9E562D";      // Slightly warmer ochre marine ply (tunnel interior)
col_vcarve        = "#F2E2C4";      // Cream/sand painted V-carved Indigenous artwork

// --- Render Quality ---
$fn               = 36;
