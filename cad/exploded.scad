// ============================================================================
// indiginiousfort — Exploded View
// Render: ./scripts/render-views.sh -> renders/exploded.png
//
// Separates the 4 corner posts, deck, timber frames, exterior carved marine
// ply panels, interior tunnel carved marine ply liners, and accessories so
// every modular layer is clearly visible.
// ============================================================================
include <params.scad>
use <fort_structure.scad>

explode_wall = 280;  // Outward separation of wall frames from posts
explode_ply  = 110;  // Separation of exterior & interior marine ply from frames
explode_up_z = 260;  // Vertical lift of upper railing assembly
explode_acc  = 450;  // Outward separation of slide, ramp & ladder

module exploded_fort(engrave = true) {
    // 4x Corner Posts
    main_posts(explode_xy = 0);

    // Platform Deck (lifted slightly to reveal lower tunnel interior liners!)
    translate([0, 0, 110])
        platform_deck();

    // Lower Level (Tunnel / Cubby) — Exploded Exterior Ply + Frame + Interior Tunnel Liner
    translate([0, -(755 + explode_wall), 0]) rotate([0, 0, 180])
        lower_wall_assembly(is_doorway = true, explode_ply = explode_ply, engrave = engrave);
    translate([0,  (755 + explode_wall), 0]) rotate([0, 0,   0])
        lower_wall_assembly(is_doorway = false, explode_ply = explode_ply, tunnel_style = "songline", engrave = engrave);
    translate([-(755 + explode_wall), 0, 0]) rotate([0, 0,  90])
        lower_wall_assembly(is_doorway = false, explode_ply = explode_ply, tunnel_style = "boab", engrave = engrave);
    translate([ (755 + explode_wall), 0, 0]) rotate([0, 0, -90])
        lower_wall_assembly(is_doorway = false, explode_ply = explode_ply, tunnel_style = "serpent", engrave = engrave);

    // Upper Level (Toddler Safety Railing) — Lifted & Exploded
    translate([0, -(755 + explode_wall), explode_up_z]) rotate([0, 0, 180])
        upper_wall_assembly(open_w = 0, explode_ply = explode_ply, engrave = engrave);
    translate([0,  (755 + explode_wall), explode_up_z]) rotate([0, 0,   0])
        upper_wall_assembly(open_w = ramp_open_w, explode_ply = explode_ply, engrave = engrave);
    translate([-(755 + explode_wall), 0, explode_up_z]) rotate([0, 0,  90])
        upper_wall_assembly(open_w = lad_open_w, explode_ply = explode_ply, engrave = engrave);
    translate([ (755 + explode_wall), 0, explode_up_z]) rotate([0, 0, -90])
        upper_wall_assembly(open_w = slide_open_w, explode_ply = explode_ply, engrave = engrave);

    // Play Accessories
    accessories(explode_dist = explode_acc);
}

exploded_fort(engrave = true);
