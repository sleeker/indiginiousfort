// ============================================================================
// indiginiousfort — Assembled Model
// Render: ./scripts/render-views.sh -> renders/assembled.png
// ============================================================================
include <params.scad>
use <fort_structure.scad>

// 4x Concreted Corner Posts
main_posts();

// Platform Deck (Subframe + Decking)
platform_deck();

// Lower Level (Tunnel / Cubby) — 4 Sandwich Walls (Exterior + Frame + Interior Tunnel Ply)
// Local +Y of each wall assembly points OUTWARD from the fort center.
translate([0, -755, 0]) rotate([0, 0, 180]) lower_wall_assembly(is_doorway = true);                          // Panel 1: Front Doorway
translate([0,  755, 0]) rotate([0, 0,   0]) lower_wall_assembly(is_doorway = false, tunnel_style = "songline"); // Panel 2: Back Solid (Songline Int)
translate([-755, 0, 0]) rotate([0, 0,  90]) lower_wall_assembly(is_doorway = false, tunnel_style = "boab");     // Panel 3: Left Solid (Boab Grove Int)
translate([ 755, 0, 0]) rotate([0, 0, -90]) lower_wall_assembly(is_doorway = false, tunnel_style = "serpent");  // Panel 4: Right Solid (Serpent Int)

// Upper Level (Toddler Safety Railing) — 7 External Carved Marine Ply Walls
translate([0, -755, 0]) rotate([0, 0, 180]) upper_wall_assembly(open_w = 0);            // Panel 5: Front Solid
translate([0,  755, 0]) rotate([0, 0,   0]) upper_wall_assembly(open_w = ramp_open_w);  // Panels 6 & 7: Back Ramp
translate([-755, 0, 0]) rotate([0, 0,  90]) upper_wall_assembly(open_w = lad_open_w);   // Panels 8 & 9: Left Ladder
translate([ 755, 0, 0]) rotate([0, 0, -90]) upper_wall_assembly(open_w = slide_open_w); // Panels 10 & 11: Right Slide

// Play Accessories (Slide, Climbing Ramp, Rope Ladder)
accessories();
