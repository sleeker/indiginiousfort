// ============================================================================
// indiginiousfort — All CNC Marine Plywood Parts Laid Flat (5 Sheets, Z = 0)
// Render: ./scripts/render-views.sh -> renders/flat_layout.png
//
// Displays all 15 CNC-cut 18 mm Marine Plywood panels nested across 5
// LowRider v4 sheets (1200 x 2400 mm; Sheet 5 fits on a half-sheet) with
// their matching 90 deg V-carve Indigenous artwork.
// ============================================================================
include <params.scad>
use <panels.scad>

sheet_pitch = sheet_w + 180; // Spacing between sheets in flat overview

// Helper: Place a 1420 x 565 panel rotated +90 deg so it spans 565 (X) x 1420 (Y)
module place_large_rot(pos) {
    translate([pos[0] + ply_h, pos[1], 0])
        rotate([0, 0, 90])
            children();
}

// Helper: Subtle sheet outline board underneath each nested sheet
module sheet_backdrop(w = sheet_w, l = sheet_l) {
    color("#D9CFC1", 0.35)
        translate([0, 0, -2])
            cube([w, l, 1.5]);
}

module flat_layout_sheets(engrave = true) {
    // --- SHEET 1: Panel 1 Ext, Panel 1 Int, Panel 10 Ext (485), Panel 11 Ext (485) ---
    translate([0 * sheet_pitch, 0, 0]) {
        sheet_backdrop();
        place_large_rot([nest_col1_x, nest_row1_y]) doorway_ply_3d(col_ply_ext, engrave = engrave);
        place_large_rot([nest_col2_x, nest_row1_y]) doorway_ply_3d(col_ply_int, engrave = engrave);
        translate([sheet_margin, nest_row2_y, 0])
            mini_ply_3d(slide_mini_w, col_ply_ext, engrave = engrave);
        translate([sheet_margin + slide_mini_w + part_gap, nest_row2_y, 0])
            mini_ply_3d(slide_mini_w, col_ply_ext, engrave = engrave);
    }

    // --- SHEET 2: Panel 2 Ext, Panel 2 Int, Panel 8 Ext (385), Panel 9 Ext (385), Panel 6 Ext (285) ---
    translate([1 * sheet_pitch, 0, 0]) {
        sheet_backdrop();
        place_large_rot([nest_col1_x, nest_row1_y]) solid_ply_3d(col_ply_ext, engrave = engrave);
        place_large_rot([nest_col2_x, nest_row1_y]) tunnel_ply_3d(col_ply_int, engrave = engrave);
        translate([sheet_margin, nest_row2_y, 0])
            mini_ply_3d(lad_mini_w, col_ply_ext, engrave = engrave);
        translate([sheet_margin + lad_mini_w + part_gap, nest_row2_y, 0])
            mini_ply_3d(lad_mini_w, col_ply_ext, engrave = engrave);
        translate([sheet_margin + 2 * (lad_mini_w + part_gap), nest_row2_y, 0])
            mini_ply_3d(ramp_mini_w, col_ply_ext, engrave = engrave);
    }

    // --- SHEET 3: Panel 3 Ext, Panel 3 Int (Boab Grove), Panel 7 Ext (285) ---
    translate([2 * sheet_pitch, 0, 0]) {
        sheet_backdrop();
        place_large_rot([nest_col1_x, nest_row1_y]) solid_ply_3d(col_ply_ext, engrave = engrave);
        place_large_rot([nest_col2_x, nest_row1_y]) tunnel_boab_ply_3d(col_ply_int, engrave = engrave);
        translate([sheet_margin, nest_row2_y, 0])
            mini_ply_3d(ramp_mini_w, col_ply_ext, engrave = engrave);
    }

    // --- SHEET 4: Panel 4 Ext, Panel 4 Int (Rainbow Serpent) ---
    translate([3 * sheet_pitch, 0, 0]) {
        sheet_backdrop();
        place_large_rot([nest_col1_x, nest_row1_y]) solid_ply_3d(col_ply_ext, engrave = engrave);
        place_large_rot([nest_col2_x, nest_row1_y]) tunnel_serpent_ply_3d(col_ply_int, engrave = engrave);
    }

    // --- SHEET 5 (Half-Sheet 1200 x 1500 mm): Panel 5 Ext (Front Upper Railing) ---
    translate([4 * sheet_pitch, 0, 0]) {
        sheet_backdrop(w = sheet_w, l = 1500);
        place_large_rot([nest_col1_x, nest_row1_y]) solid_ply_3d(col_ply_ext, engrave = engrave);
    }
}

flat_layout_sheets(engrave = true);
