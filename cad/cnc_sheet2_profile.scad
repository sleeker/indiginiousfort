// ============================================================================
// cad/cnc_sheet2_profile.scad — LowRider v4 CNC Sheet 2 (Through-Cut Profile)
// Stock: 1200 x 2400 x 18 mm Marine Plywood | Bit: 6.35 mm (1/4") downcut/comp
// Parts: Panel 2 Ext (1420x565), Panel 2 Int (1420x565),
//        Panel 8 Ext (385x565), Panel 9 Ext (385x565), Panel 6 Ext (285x565)
// ============================================================================
include <params.scad>
use <panels.scad>

export_2d  = false;
show_sheet = true;

s2_used_x = max(nest_col2_x + ply_h, sheet_margin + 2 * (lad_mini_w + part_gap) + ramp_mini_w) - sheet_margin;
s2_used_y = (nest_row2_y + ply_h) - sheet_margin;
assert_fits_lowrider_v4([s2_used_x, s2_used_y, sheet_thickness], "Sheet 2 Profile", enforce_margin = true);

module place_large_rot_2d(pos) {
    translate([pos[0] + ply_h, pos[1]]) rotate([0, 0, 90]) children();
}

module sheet2_profile_2d() {
    place_large_rot_2d([nest_col1_x, nest_row1_y]) solid_ply_profile_2d();
    place_large_rot_2d([nest_col2_x, nest_row1_y]) tunnel_ply_profile_2d();
    translate([sheet_margin, nest_row2_y]) mini_ply_profile_2d(lad_mini_w);
    translate([sheet_margin + lad_mini_w + part_gap, nest_row2_y]) mini_ply_profile_2d(lad_mini_w);
    translate([sheet_margin + 2 * (lad_mini_w + part_gap), nest_row2_y]) mini_ply_profile_2d(ramp_mini_w);
}

if (!export_2d && show_sheet) ghost_lowrider_sheet([sheet_w, sheet_l], sheet_thickness);
sheet_panel_extrude(thickness = sheet_thickness, export_2d = export_2d) sheet2_profile_2d();
