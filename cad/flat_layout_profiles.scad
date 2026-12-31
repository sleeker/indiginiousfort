// ============================================================================
// indiginiousfort — All CNC Marine Plywood Cut Profiles Laid Flat (No Artwork)
// Render: ./scripts/render-views.sh -> renders/flat_layout_profiles.png
//
// Displays all 15 CNC-cut 18 mm Marine Plywood panels nested across 5
// LowRider v4 sheets (1200 x 2400 mm; Sheet 5 fits on a half-sheet) showing
// only the through-cut profiles, doorway cutouts, and screw pilot holes
// without the V-carved surface artwork.
// ============================================================================
use <flat_layout.scad>

flat_layout_sheets(engrave = false);
