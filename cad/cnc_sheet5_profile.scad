// ============================================================================
// cad/cnc_sheet5_profile.scad — LowRider v4 CNC Sheet 5 (Through-Cut Profile)
// Stock: 1200 x 1500+ x 18 mm Marine Plywood (Half-Sheet or 5th Full Sheet)
// Parts: Panel 5 Ext (1420x565 — Front Upper Solid Railing)
// ============================================================================
include <params.scad>
use <panels.scad>

export_2d  = false;
show_sheet = true;

assert_fits_lowrider_v4([ply_h, panel_w, sheet_thickness], "Sheet 5 Profile", enforce_margin = true);

module place_large_rot_2d(pos) {
    translate([pos[0] + ply_h, pos[1]]) rotate([0, 0, 90]) children();
}

module sheet5_profile_2d() {
    place_large_rot_2d([nest_col1_x, nest_row1_y]) solid_ply_profile_2d();
}

if (!export_2d && show_sheet) ghost_lowrider_sheet([sheet_w, 1500], sheet_thickness);
sheet_panel_extrude(thickness = sheet_thickness, export_2d = export_2d) sheet5_profile_2d();
