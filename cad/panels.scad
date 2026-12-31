// ============================================================================
// cad/panels.scad — Marine Plywood CNC Panel Profiles, V-Carve & 3D Modules
//
// Each panel provides:
//   - `<name>_profile_2d()` : Through-cut CNC outline + doorway cutout + pilots
//   - `<name>_vcarve_2d()`  : Matching 90 deg V-bit Indigenous artwork
//   - `<name>_3d()`         : 18 mm 3D marine ply panel with two-tone V-carve
//                             preview (ochre stain + cream carved grooves)
// ============================================================================

include <params.scad>
use <artwork.scad>

// --- Helper: Extrude a marine ply panel with contrasting V-carve inlay ---
// Renders fast in 3D while making the Indigenous artwork clearly legible.
module marine_ply_panel_3d(
    thickness = sheet_thickness,
    ply_color = col_ply_ext,
    engrave   = true
) {
    color(ply_color)
        linear_extrude(height = thickness, convexity = 6)
            children(0);

    if (engrave && $children >= 2) {
        color(col_vcarve)
            translate([0, 0, thickness - 0.4])
                linear_extrude(height = 0.7, convexity = 6)
                    children(1);
    }
}

// --- Helper: Perimeter screw pilot holes aligned to 90x45 timber framing ---
// Framing plates cover Y = 0..70 (bottom) and Y = 490..565 (top);
// end studs cover X = 0..90 and X = w-90..w.
module perimeter_pilots_2d(w, h) {
    if (show_pilots) {
        edge_x = 22;
        edge_y_bot = 22;
        edge_y_top = h - 22;
        // Bottom & top plate screws (spaced ~280 mm max)
        n_x = max(2, ceil((w - 2 * edge_x) / 280) + 1);
        for (i = [0 : n_x - 1]) {
            px = edge_x + i * (w - 2 * edge_x) / (n_x - 1);
            translate([px, edge_y_bot]) circle(d = pilot_dia, $fn = 12);
            translate([px, edge_y_top]) circle(d = pilot_dia, $fn = 12);
        }
        // Left & right end-stud mid-height screws
        for (py = [h * 0.35, h * 0.65]) {
            translate([edge_x, py])     circle(d = pilot_dia, $fn = 12);
            translate([w - edge_x, py]) circle(d = pilot_dia, $fn = 12);
        }
    }
}

// ============================================================================
// 1. DOORWAY PANEL (Panel 1 Exterior & Panel 1 Interior) — 1420 x 565 mm
//    Single CNC-cut U-arch panel with 600 x 490 mm rounded crawl-through door.
// ============================================================================
module doorway_ply_profile_2d() {
    difference() {
        square([panel_w, ply_h]);

        // Arched crawl-through doorway cutout (X = 410..1010, Y = 0..490)
        hull() {
            translate([door_side_w, -1])
                square([door_open_w, 10]);
            translate([door_side_w + door_arch_r, door_cutout_h - door_arch_r])
                circle(r = door_arch_r, $fn = 32);
            translate([door_side_w + door_open_w - door_arch_r, door_cutout_h - door_arch_r])
                circle(r = door_arch_r, $fn = 32);
        }

        // Screw pilot holes along top plate, left/right split bottom plates, & 4 studs
        if (show_pilots) {
            // Top plate across full width
            for (px = [22, 220, 410, 710, 1010, 1200, panel_w - 22])
                translate([px, ply_h - 22]) circle(d = pilot_dia, $fn = 12);
            // Left & right split bottom plates
            for (px = [22, 205, door_side_w - 22, panel_w - door_side_w + 22, panel_w - 205, panel_w - 22])
                translate([px, 22]) circle(d = pilot_dia, $fn = 12);
            // Outer & doorway-jamb vertical studs
            for (px = [22, door_side_w - 22, panel_w - door_side_w + 22, panel_w - 22])
                for (py = [180, 360])
                    translate([px, py]) circle(d = pilot_dia, $fn = 12);
        }
    }
}

module doorway_ply_vcarve_2d() {
    doorway_panel_vcarve_2d(panel_w, ply_h);
}

module doorway_ply_3d(ply_color = col_ply_ext, engrave = true) {
    marine_ply_panel_3d(sheet_thickness, ply_color = ply_color, engrave = engrave) {
        doorway_ply_profile_2d();
        doorway_ply_vcarve_2d();
    }
}

// ============================================================================
// 2. SOLID LARGE EXTERIOR PANEL (Panels 2, 3, 4 Ext & Panel 5 Ext) — 1420 x 565
// ============================================================================
module solid_ply_profile_2d() {
    difference() {
        square([panel_w, ply_h]);
        perimeter_pilots_2d(panel_w, ply_h);
    }
}

module solid_ply_vcarve_2d() {
    solid_large_panel_vcarve_2d(panel_w, ply_h);
}

module solid_ply_3d(ply_color = col_ply_ext, engrave = true) {
    marine_ply_panel_3d(sheet_thickness, ply_color = ply_color, engrave = engrave) {
        solid_ply_profile_2d();
        solid_ply_vcarve_2d();
    }
}

// ============================================================================
// 3. INTERIOR TUNNEL LINER PANELS (Panels 2, 3, 4 Int) — 1420 x 565 mm
//    - Panel 2 Int (Back):  Gathering & songline mural (tunnel_ply_*)
//    - Panel 3 Int (Left):  Kimberley Boab grove mural (tunnel_boab_ply_*)
//    - Panel 4 Int (Right): Full-length Rainbow Serpent (tunnel_serpent_ply_*)
// ============================================================================
module tunnel_ply_profile_2d() {
    difference() {
        square([panel_w, ply_h]);
        perimeter_pilots_2d(panel_w, ply_h);
    }
}

module tunnel_ply_vcarve_2d() {
    tunnel_liner_vcarve_2d(panel_w, ply_h);
}

module tunnel_ply_3d(ply_color = col_ply_int, engrave = true) {
    marine_ply_panel_3d(sheet_thickness, ply_color = ply_color, engrave = engrave) {
        tunnel_ply_profile_2d();
        tunnel_ply_vcarve_2d();
    }
}

module tunnel_boab_ply_vcarve_2d() {
    tunnel_boab_vcarve_2d(panel_w, ply_h);
}

module tunnel_boab_ply_3d(ply_color = col_ply_int, engrave = true) {
    marine_ply_panel_3d(sheet_thickness, ply_color = ply_color, engrave = engrave) {
        tunnel_ply_profile_2d();
        tunnel_boab_ply_vcarve_2d();
    }
}

module tunnel_serpent_ply_vcarve_2d() {
    tunnel_serpent_vcarve_2d(panel_w, ply_h);
}

module tunnel_serpent_ply_3d(ply_color = col_ply_int, engrave = true) {
    marine_ply_panel_3d(sheet_thickness, ply_color = ply_color, engrave = engrave) {
        tunnel_ply_profile_2d();
        tunnel_serpent_ply_vcarve_2d();
    }
}

// ============================================================================
// 4. UPPER RAILING MINI-PANEL (Panels 6-7: 285, 8-9: 385, 10-11: 485 x 565 mm)
// ============================================================================
module mini_ply_profile_2d(w = 385) {
    difference() {
        square([w, ply_h]);
        perimeter_pilots_2d(w, ply_h);
    }
}

module mini_ply_vcarve_2d(w = 385) {
    mini_panel_vcarve_2d(w, ply_h);
}

module mini_ply_3d(w = 385, ply_color = col_ply_ext, engrave = true) {
    marine_ply_panel_3d(sheet_thickness, ply_color = ply_color, engrave = engrave) {
        mini_ply_profile_2d(w);
        mini_ply_vcarve_2d(w);
    }
}
