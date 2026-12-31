// ============================================================================
// cad/fort_structure.scad — Structural Timber Framing, Posts, Deck & Accessories
//
// Exact same structural footprint and layout as Toddlers Fort V1:
//   - 4x 90 x 90 x 1800 mm H4 corner posts (600 buried, 600 lower, 600 upper)
//   - 11x 90 x 45 mm H3 modular panel frames centered inside the 90 mm posts
//   - Lower walls (Panels 1-4): sandwich of 18 mm Exterior carved Marine Ply
//     + 45 mm timber frame + 18 mm Interior Tunnel carved Marine Ply = 81 mm
//     (fits cleanly inside the 90 mm post depth with 4.5 mm shadow-line reveal!)
//   - Upper railings (Panels 5-11): 45 mm timber frame + 18 mm Exterior carved
//     Marine Ply
//   - Platform deck (90x45 joists + decking) + Slide, Climbing Ramp & Rope Ladder
// ============================================================================

include <params.scad>
use <panels.scad>

// --- 4x Main Corner Posts (90 x 90 x 1800 mm) ---
module main_posts(explode_xy = 0) {
    d = 755 + explode_xy;
    color(col_post)
    for (x = [-d, d])
        for (y = [-d, d])
            translate([x, y, 300])
                cube([post_w, post_w, post_l], center = true);
}

// --- Lower Timber Frame (90 x 45 mm, centered on Y = 0, Z = 0..600) ---
module lower_frame(is_doorway = false) {
    color(col_frame) {
        // Full-width top plate (Z = 510..600)
        translate([0, 0, deck_h - frame_w / 2])
            cube([panel_w, frame_d, frame_w], center = true);

        if (is_doorway) {
            // Split bottom plates (no trip bar across doorway!)
            for (sx = [-1, 1]) {
                translate([sx * (panel_w / 2 - door_side_w / 2), 0, frame_w / 2])
                    cube([door_side_w, frame_d, frame_w], center = true);
            }
            // 4 vertical studs (2 outer + 2 doorway jambs, 510 mm tall)
            for (sx = [-1, 1]) {
                translate([sx * (panel_w / 2 - frame_w / 2), 0, deck_h / 2])
                    cube([frame_w, frame_d, deck_h - 2 * frame_w], center = true);
                translate([sx * (door_open_w / 2 + frame_w / 2), 0, deck_h / 2])
                    cube([frame_w, frame_d, deck_h - 2 * frame_w], center = true);
            }
        } else {
            // Solid bottom plate (Z = 0..90)
            translate([0, 0, frame_w / 2])
                cube([panel_w, frame_d, frame_w], center = true);
            // 2 outer vertical studs (510 mm tall)
            for (sx = [-1, 1]) {
                translate([sx * (panel_w / 2 - frame_w / 2), 0, deck_h / 2])
                    cube([frame_w, frame_d, deck_h - 2 * frame_w], center = true);
            }
        }
    }
}

// --- Lower Wall Sandwich Assembly (Local coords: +Y = outward, -Y = into tunnel) ---
// tunnel_style: "songline" (back wall), "boab" (left tunnel wall), "serpent" (right tunnel wall)
module lower_wall_assembly(is_doorway = false, explode_ply = 0, tunnel_style = "songline", engrave = true) {
    // 1. Central 90x45 timber frame (Y = -22.5..+22.5)
    lower_frame(is_doorway = is_doorway);

    // 2. Exterior 18 mm Carved Marine Ply (Y = +22.5..+40.5, carved face points +Y outward)
    translate([panel_w / 2, frame_d / 2 + explode_ply, ply_bottom_offset])
        rotate([90, 0, 180])
            if (is_doorway) doorway_ply_3d(col_ply_ext, engrave = engrave);
            else            solid_ply_3d(col_ply_ext, engrave = engrave);

    // 3. Interior Tunnel 18 mm Carved Marine Ply (Y = -40.5..-22.5, carved face points -Y into tunnel)
    translate([-panel_w / 2, -frame_d / 2 - explode_ply, ply_bottom_offset])
        rotate([90, 0, 0])
            if (is_doorway)                     doorway_ply_3d(col_ply_int, engrave = engrave);
            else if (tunnel_style == "boab")    tunnel_boab_ply_3d(col_ply_int, engrave = engrave);
            else if (tunnel_style == "serpent") tunnel_serpent_ply_3d(col_ply_int, engrave = engrave);
            else                                tunnel_ply_3d(col_ply_int, engrave = engrave);
}

// --- Upper Railing Timber Frame (90 x 45 mm, Z = 600..1200) ---
module upper_frame(open_w = 0) {
    color(col_frame) {
        if (open_w == 0) {
            translate([0, 0, deck_h + frame_w / 2])
                cube([panel_w, frame_d, frame_w], center = true);
            translate([0, 0, deck_h + railing_h - frame_w / 2])
                cube([panel_w, frame_d, frame_w], center = true);
            for (sx = [-1, 1]) {
                translate([sx * (panel_w / 2 - frame_w / 2), 0, deck_h + railing_h / 2])
                    cube([frame_w, frame_d, railing_h - 2 * frame_w], center = true);
            }
        } else {
            side_w = (panel_w - open_w) / 2;
            for (sx = [-1, 1]) {
                cx = sx * (panel_w / 2 - side_w / 2);
                translate([cx, 0, deck_h + frame_w / 2])
                    cube([side_w, frame_d, frame_w], center = true);
                translate([cx, 0, deck_h + railing_h - frame_w / 2])
                    cube([side_w, frame_d, frame_w], center = true);
                translate([sx * (panel_w / 2 - frame_w / 2), 0, deck_h + railing_h / 2])
                    cube([frame_w, frame_d, railing_h - 2 * frame_w], center = true);
                translate([sx * (open_w / 2 + frame_w / 2), 0, deck_h + railing_h / 2])
                    cube([frame_w, frame_d, railing_h - 2 * frame_w], center = true);
            }
        }
    }
}

// --- Upper Railing Wall Assembly (+Y = outward) ---
module upper_wall_assembly(open_w = 0, explode_ply = 0, engrave = true) {
    // 1. Timber framing (Panels 5..11)
    upper_frame(open_w = open_w);

    // 2. Exterior 18 mm Carved Marine Ply (carved face points +Y outward)
    if (open_w == 0) {
        translate([panel_w / 2, frame_d / 2 + explode_ply, deck_h + ply_bottom_offset])
            rotate([90, 0, 180])
                solid_ply_3d(col_ply_ext, engrave = engrave);
    } else {
        side_w = (panel_w - open_w) / 2;
        // Left mini-panel (local X = -panel_w/2 .. -open_w/2)
        translate([-open_w / 2, frame_d / 2 + explode_ply, deck_h + ply_bottom_offset])
            rotate([90, 0, 180])
                mini_ply_3d(side_w, col_ply_ext, engrave = engrave);
        // Right mini-panel (local X = +open_w/2 .. +panel_w/2)
        translate([panel_w / 2, frame_d / 2 + explode_ply, deck_h + ply_bottom_offset])
            rotate([90, 0, 180])
                mini_ply_3d(side_w, col_ply_ext, engrave = engrave);
    }
}

// --- Platform Deck (Subframe joists + decking boards) ---
module platform_deck() {
    color(col_frame) {
        // 2 ledgers + 5 internal joists (7 x 1420 mm)
        for (y = [-665 : 221.66 : 670])
            translate([0, y, 533])
                cube([panel_w, frame_d, frame_w], center = true);
    }
    color(col_deck) {
        // Decking boards spanning X (90 x 22 mm with ~5 mm drainage gaps)
        for (by = [-755 : 95 : 760])
            translate([0, by, 589])
                cube([platform_w, deck_slat_w, deck_slat_t], center = true);
    }
}

// --- Play Accessories (Slide, Slatted Climbing Ramp, Angled Rope Ladder) ---
module accessories(explode_dist = 0) {
    // Right: Existing 1800 x 400 mm toddler slide
    color("SteelBlue")
    translate([800 + explode_dist, 0, deck_h])
        rotate([0, slide_ang, 0])
            translate([slide_l / 2, 0, -25])
                cube([slide_l, slide_w, 50], center = true);

    // Back: 800 mm wide slatted climbing ramp
    color("Peru")
    translate([0, 800 + explode_dist, deck_h])
        rotate([-ramp_ang, 0, 0])
            translate([0, ramp_l / 2, -25]) {
                translate([-375, 0, 25]) cube([45, ramp_l, 90], center = true);
                translate([375, 0, 25])  cube([45, ramp_l, 90], center = true);
                for (i = [-ramp_l / 2 + 100 : 150 : ramp_l / 2 - 50])
                    translate([0, i, 45]) cube([ramp_w, 90, 22], center = true);
            }

    // Left: 600 mm wide angled rope ladder
    color("Sienna")
    translate([-800 - explode_dist, 0, deck_h])
        rotate([0, -lad_ang, 0])
            translate([-lad_l / 2, 0, -25]) {
                translate([0, -275, 0]) rotate([0, 90, 0]) cylinder(h = lad_l, r = 8, center = true, $fn = 16);
                translate([0, 275, 0])  rotate([0, 90, 0]) cylinder(h = lad_l, r = 8, center = true, $fn = 16);
                for (i = [-lad_l / 2 + 150 : 180 : lad_l / 2 - 100])
                    translate([i, 0, 0]) rotate([90, 0, 0]) cylinder(h = lad_w, r = 15, center = true, $fn = 18);
            }
}
