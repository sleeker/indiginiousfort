// ============================================================================
// cad/cnc_sheet2_vcarve.scad — LowRider v4 CNC Sheet 2 (90 deg V-Carve Pass)
// Run BEFORE cnc_sheet2_profile.dxf without moving stock! Depth: ~2.0 mm.
// ============================================================================
include <params.scad>
use <panels.scad>

export_2d  = false;
show_sheet = true;

module place_large_rot_2d(pos) {
    translate([pos[0] + ply_h, pos[1]]) rotate([0, 0, 90]) children();
}

module sheet2_vcarve_2d() {
    place_large_rot_2d([nest_col1_x, nest_row1_y]) solid_ply_vcarve_2d();
    place_large_rot_2d([nest_col2_x, nest_row1_y]) tunnel_ply_vcarve_2d();
    translate([sheet_margin, nest_row2_y]) mini_ply_vcarve_2d(lad_mini_w);
    translate([sheet_margin + lad_mini_w + part_gap, nest_row2_y]) mini_ply_vcarve_2d(lad_mini_w);
    translate([sheet_margin + 2 * (lad_mini_w + part_gap), nest_row2_y]) mini_ply_vcarve_2d(ramp_mini_w);
}

if (!export_2d && show_sheet) ghost_lowrider_sheet([sheet_w, sheet_l], sheet_thickness);
sheet_panel_extrude(thickness = vcarve_depth, export_2d = export_2d) sheet2_vcarve_2d();
