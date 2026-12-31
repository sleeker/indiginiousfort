// ============================================================================
// cad/cnc_sheet1_vcarve.scad — LowRider v4 CNC Sheet 1 (90 deg V-Carve Pass)
// Run BEFORE cnc_sheet1_profile.dxf without moving stock! Depth: ~2.0 mm.
// ============================================================================
include <params.scad>
use <panels.scad>

export_2d  = false;
show_sheet = true;

module place_large_rot_2d(pos) {
    translate([pos[0] + ply_h, pos[1]]) rotate([0, 0, 90]) children();
}

module sheet1_vcarve_2d() {
    place_large_rot_2d([nest_col1_x, nest_row1_y]) doorway_ply_vcarve_2d();
    place_large_rot_2d([nest_col2_x, nest_row1_y]) doorway_ply_vcarve_2d();
    translate([sheet_margin, nest_row2_y]) mini_ply_vcarve_2d(slide_mini_w);
    translate([sheet_margin + slide_mini_w + part_gap, nest_row2_y]) mini_ply_vcarve_2d(slide_mini_w);
}

if (!export_2d && show_sheet) ghost_lowrider_sheet([sheet_w, sheet_l], sheet_thickness);
sheet_panel_extrude(thickness = vcarve_depth, export_2d = export_2d) sheet1_vcarve_2d();
