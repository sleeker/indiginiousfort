// ============================================================================
// cad/artwork.scad — CNC-Machinable Indigenous-Inspired Geometric Motifs
//
// Matching the Indigenous Kitchen (Bush Tucker Mud Kitchen) V-carve visual
// language for the LowRider v4 CNC with a 90 deg V-bit (vbit-90deg, ~2 mm deep):
//   - Gathering / meeting-place concentric circles, dot rings & U-symbols
//   - Sweeping twin wavy bush-tucker / songline tracks with alternating dots
//   - Framed rounded-rectangle borders clear of perimeter screw pilot holes
//
// Built with fast single-polygon wavy ribbons for clean single-contour DXF
// toolpaths and snappy 3D OpenSCAD previews.
// ============================================================================

include <params.scad>

// --- Helper: Open U-shape symbol (person / campsite arc) ---
module u_symbol_2d(outer_r = 22, thickness = 9, leg_len = 12) {
    inner_r = outer_r - thickness;
    union() {
        difference() {
            circle(r = outer_r, $fn = 28);
            circle(r = inner_r, $fn = 28);
            translate([-outer_r - 1, -outer_r - 1])
                square([2 * outer_r + 2, outer_r + 1]);
        }
        for (sx = [-1, 1]) {
            cx = sx * (inner_r + thickness / 2);
            translate([cx - thickness / 2, -leg_len])
                square([thickness, leg_len]);
            translate([cx, -leg_len])
                circle(d = thickness, $fn = 16);
        }
    }
}

// --- Helper: Ring of V-carved dots ---
module dot_ring_2d(radius = 50, count = 16, dot_d = 6.0) {
    for (i = [0 : count - 1]) {
        a = i * 360 / count;
        rotate([0, 0, a])
            translate([radius, 0])
                circle(d = dot_d, $fn = 14);
    }
}

// --- Helper: Thin stroke ring (concentric meeting-place circles) ---
module stroke_ring_2d(radius = 40, width = 4.0) {
    difference() {
        circle(r = radius + width / 2, $fn = 40);
        circle(r = max(0.5, radius - width / 2), $fn = 40);
    }
}

// --- Helper: Smooth single-polygon wavy track ribbon (clean DXF + fast 3D) ---
module wavy_track_2d(length = 400, amp = 14, waves = 3.5, width = 4.0, steps = 56) {
    hw = width / 2;
    top_pts = [
        for (i = [0 : steps])
            let(
                t = i / steps,
                x = t * length,
                y = amp * sin(360 * waves * t)
            )
            [x, y + hw]
    ];
    bot_pts = [
        for (i = [steps : -1 : 0])
            let(
                t = i / steps,
                x = t * length,
                y = amp * sin(360 * waves * t)
            )
            [x, y - hw]
    ];
    polygon(concat(top_pts, bot_pts));
}

// --- Helper: Alternating dot trail along a horizontal track ---
module wavy_dot_trail_2d(length = 400, count = 14, y_offset = 24, dot_d = 6.0) {
    step = length / max(1, count - 1);
    for (i = [0 : count - 1]) {
        x = i * step;
        y = (i % 2 == 0) ? y_offset : -y_offset;
        translate([x, y]) circle(d = dot_d, $fn = 14);
    }
}

// --- Helper: Rounded rectangle border stroke ---
module rounded_rect_stroke_2d(size = [380, 310], r = 18, width = 4.0) {
    difference() {
        offset(r = r)
            translate([r, r])
                square([size[0] - 2 * r, size[1] - 2 * r]);
        offset(r = max(1, r - width))
            translate([r, r])
                square([size[0] - 2 * r, size[1] - 2 * r]);
    }
}

// --- Helper: Signature Gathering / Meeting Place Motif ---
// Mirrors the Indigenous Kitchen side-panel gathering ring (concentric circles,
// dot rings, and outer circle of U-shape gathering symbols).
module gathering_motif_2d(scale_f = 1.0, include_u_ring = true) {
    scale([scale_f, scale_f]) {
        circle(d = 14, $fn = 20);
        dot_ring_2d(radius = 24, count = 10, dot_d = 6.0);
        stroke_ring_2d(radius = 42, width = 4.2);
        dot_ring_2d(radius = 60, count = 18, dot_d = 6.5);
        stroke_ring_2d(radius = 78, width = 4.2);
        dot_ring_2d(radius = 96, count = 24, dot_d = 6.5);
        stroke_ring_2d(radius = 114, width = 4.2);

        if (include_u_ring) {
            u_count = 12;
            u_ring_r = 148;
            for (i = [0 : u_count - 1]) {
                a = i * 360 / u_count;
                rotate([0, 0, a])
                    translate([0, u_ring_r])
                        u_symbol_2d(outer_r = 24, thickness = 9.5, leg_len = 12);
            }
        }
    }
}

// --- Helper: Secondary Waterhole / Campfire Concentric Ring ---
module waterhole_motif_2d(scale_f = 1.0) {
    scale([scale_f, scale_f]) {
        circle(d = 12, $fn = 18);
        stroke_ring_2d(radius = 24, width = 3.8);
        dot_ring_2d(radius = 38, count = 12, dot_d = 5.5);
        stroke_ring_2d(radius = 52, width = 3.8);
        dot_ring_2d(radius = 68, count = 18, dot_d = 6.0);
    }
}

// ============================================================================
// 1. SOLID LARGE EXTERIOR PANEL ARTWORK (1420 x 565 mm)
//    Used on Panels 2, 3, 4 Exterior and Panel 5 (Front Upper Railing)
// ============================================================================
module solid_large_panel_vcarve_2d(w = panel_w, h = ply_h) {
    inset = 42;
    cy = h / 2;

    // Framed border clear of perimeter screw pilot holes
    translate([inset, inset])
        rounded_rect_stroke_2d([w - 2 * inset, h - 2 * inset], r = 20, width = 4.2);

    // Central Gathering / Meeting Place motif
    translate([w / 2, cy])
        gathering_motif_2d(scale_f = 1.0, include_u_ring = true);

    // Left & Right secondary waterhole motifs
    translate([235, cy])
        waterhole_motif_2d(scale_f = 0.95);
    translate([w - 235, cy])
        waterhole_motif_2d(scale_f = 0.95);

    // Twin wavy songline tracks linking waterholes to central meeting place
    for (sx = [-1, 1]) {
        // Inner tracks between waterhole and central gathering
        tx = (sx < 0) ? 315 : (w / 2 + 190);
        tlen = 205;
        translate([tx, cy + 16])
            wavy_track_2d(length = tlen, amp = 12, waves = 2.0, width = 3.8, steps = 36);
        translate([tx, cy - 16])
            wavy_track_2d(length = tlen, amp = 12, waves = 2.0, width = 3.2, steps = 36);
        translate([tx + 15, cy])
            wavy_dot_trail_2d(length = tlen - 30, count = 7, y_offset = 42, dot_d = 6.0);
    }

    // Upper & lower sweeping bush-tucker border tracks on left & right wings
    for (y_pos = [95, h - 95]) {
        translate([80, y_pos])
            wavy_track_2d(length = 340, amp = 11, waves = 3.0, width = 3.5, steps = 40);
        translate([w - 420, y_pos])
            wavy_track_2d(length = 340, amp = 11, waves = 3.0, width = 3.5, steps = 40);
    }
}

// ============================================================================
// 2. INTERIOR TUNNEL LINER ARTWORK (1420 x 565 mm)
//    Used on the inside walls of the crawl-in tunnel (Panels 2, 3, 4 Interior)
//    Features a storytelling journey: 3 connected meeting places + flowing
//    double river/songline tracks + star/dot constellations.
// ============================================================================
module tunnel_liner_vcarve_2d(w = panel_w, h = ply_h) {
    inset = 42;
    cy = h / 2;

    // Framed border
    translate([inset, inset])
        rounded_rect_stroke_2d([w - 2 * inset, h - 2 * inset], r = 20, width = 4.0);

    // Central gathering motif (slightly more compact to give room for sweeping rivers)
    translate([w / 2, cy])
        gathering_motif_2d(scale_f = 0.92, include_u_ring = true);

    // Flanking gathering circles
    translate([250, cy])
        gathering_motif_2d(scale_f = 0.56, include_u_ring = true);
    translate([w - 250, cy])
        gathering_motif_2d(scale_f = 0.56, include_u_ring = true);

    // Flowing upper & lower double river tracks spanning across the tunnel wall
    for (dy = [155, -155]) {
        translate([85, cy + dy])
            wavy_track_2d(length = w - 170, amp = 14, waves = 5.5, width = 3.8, steps = 72);
        translate([85, cy + dy + (dy > 0 ? -16 : 16)])
            wavy_track_2d(length = w - 170, amp = 12, waves = 5.5, width = 3.0, steps = 72);
    }

    // Connecting dotted songline trails between the three gathering places
    for (tx = [365, w / 2 + 175]) {
        translate([tx, cy])
            wavy_track_2d(length = 170, amp = 10, waves = 1.5, width = 3.6, steps = 28);
        translate([tx + 12, cy])
            wavy_dot_trail_2d(length = 146, count = 6, y_offset = 24, dot_d = 6.0);
    }
}

// ============================================================================
// 3. FRONT LOWER DOORWAY PANEL ARTWORK (1420 x 565 mm with 600 x 490 arch)
//    Used on Panel 1 Exterior & Panel 1 Interior
// ============================================================================
module doorway_panel_vcarve_2d(w = panel_w, h = ply_h) {
    side_w = door_side_w; // 410 mm
    inset = 36;

    // Left & Right side pillars (each 410 x 565 mm)
    for (ox = [0, w - side_w]) {
        translate([ox, 0]) {
            // Pillar border
            translate([inset, inset])
                rounded_rect_stroke_2d([side_w - 2 * inset, h - 2 * inset], r = 16, width = 3.8);

            // Centered meeting-place motif with U-symbols
            translate([side_w / 2, h / 2])
                gathering_motif_2d(scale_f = 0.68, include_u_ring = true);

            // Top & bottom wavy accent tracks + dots
            for (ty = [95, h - 95]) {
                translate([inset + 26, ty])
                    wavy_track_2d(length = side_w - 2 * inset - 52, amp = 9, waves = 2.5, width = 3.4, steps = 32);
                translate([inset + 40, ty])
                    wavy_dot_trail_2d(length = side_w - 2 * inset - 80, count = 7, y_offset = 20, dot_d = 5.5);
            }
        }
    }

    // Top doorway lintel strip (Y = 490..565, X = 410..1010)
    lintel_y = door_cutout_h + (h - door_cutout_h) / 2; // 527.5 mm
    translate([side_w + 30, lintel_y])
        wavy_track_2d(length = door_open_w - 60, amp = 10, waves = 4.0, width = 3.6, steps = 48);
    translate([side_w + 55, lintel_y])
        wavy_dot_trail_2d(length = door_open_w - 110, count = 11, y_offset = 17, dot_d = 5.2);
}

// ============================================================================
// 4. UPPER RAILING MINI-PANEL ARTWORK (285, 385, or 485 x 565 mm)
//    Used on Panels 6-7 (285), Panels 8-9 (385), Panels 10-11 (485)
// ============================================================================
module mini_panel_vcarve_2d(w = 385, h = ply_h) {
    inset = 32;
    cy = h / 2;
    cx = w / 2;

    // Framed border
    translate([inset, inset])
        rounded_rect_stroke_2d([w - 2 * inset, h - 2 * inset], r = 14, width = 3.6);

    // Centered gathering / waterhole motif scaled to panel width
    if (w >= 440) {
        translate([cx, cy])
            gathering_motif_2d(scale_f = 0.82, include_u_ring = true);
    } else if (w >= 350) {
        translate([cx, cy])
            gathering_motif_2d(scale_f = 0.65, include_u_ring = true);
    } else {
        translate([cx, cy])
            waterhole_motif_2d(scale_f = 1.05);
    }

    // Top & bottom wavy bush-tucker tracks + dot trails
    track_len = w - 2 * inset - 36;
    for (ty = [90, h - 90]) {
        translate([inset + 18, ty])
            wavy_track_2d(length = track_len, amp = 9, waves = 2.0, width = 3.4, steps = 28);
        translate([inset + 28, ty])
            wavy_dot_trail_2d(length = track_len - 20, count = max(5, floor(w / 55)), y_offset = 19, dot_d = 5.2);
    }
}
