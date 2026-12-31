// ============================================================================
// cad/cnc_sheet1_profile.scad — LowRider v4 CNC Sheet 1 (Through-Cut Profile)
// Stock: 1200 x 2400 x 18 mm Marine Plywood | Bit: 6.35 mm (1/4") downcut/comp
// Parts: Panel 1 Ext (1420x565), Panel 1 Int (1420x565),
//        Panel 10 Ext (485x565), Panel 11 Ext (485x565)
// ============================================================================
include <params.scad>
use <panels.scad>

export_2d  = false;
show_sheet = true;

s1_used_x = (nest_col2_x + ply_h) - sheet_margin;          // 1154 mm <= 1170 mm
s1_used_y = (nest_row2_y + ply_h) - sheet_margin;          // 2009 mm <= 2370 mm
assert_fits_lowrider_v4([s1_used_x, s1_used_y, sheet_thickness], "Sheet 1 Profile", enforce_margin = true);

module place_large_rot_2d(pos) {
    translate([pos[0] + ply_h, pos[1]]) rotate([0, 0, 90]) children();
}

module sheet1_profile_2d() {
    place_large_rot_2d([nest_col1_x, nest_row1_y]) doorway_ply_profile_2d();
    place_large_rot_2d([nest_col2_x, nest_row1_y]) doorway_ply_profile_2d();
    translate([sheet_margin, nest_row2_y]) mini_ply_profile_2d(slide_mini_w);
    translate([sheet_margin + slide_mini_w + part_gap, nest_row2_y]) mini_ply_profile_2d(slide_mini_w);
}

if (!export_2d && show_sheet) ghost_lowrider_sheet([sheet_w, sheet_l], sheet_thickness);
sheet_panel_extrude(thickness = sheet_thickness, export_2d = export_2d) sheet1_profile_2d();
