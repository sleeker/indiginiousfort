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
// 2B. INTERIOR TUNNEL LEFT WALL — BOAB GROVE V-CARVE ARTWORK (1420 x 565 mm)
//     Inspired by the uploaded Kimberley Aboriginal Boab painting:
//       - 5 bottle-trunked boab trees at foreground & midground depths
//       - Spreading gnarled bare-limb crowns with forked secondary branches
//       - Concentric swirling dot-art interiors inside the bulbous trunks
//       - Patterned wavy-dot earth band with scattered boab nut pods
//     Used on Panel 3 Interior (Left Tunnel Wall, Sheet 3)
// ============================================================================

// Helper: Tapered branch segment from p0 (radius r0) to p1 (radius r1)
module tapered_limb_2d(p0, p1, r0, r1) {
    hull() {
        translate(p0) circle(r = r0, $fn = 12);
        translate(p1) circle(r = r1, $fn = 12);
    }
}

// Helper: Smooth bottle-shaped boab trunk polygon (origin at base center)
module boab_trunk_poly_2d(trunk_h = 240, base_w = 140, belly_w = 160, neck_w = 72) {
    // Normalized [half_width_factor, height_factor] profile along right side
    right_pts = [
        [base_w  * 0.50, trunk_h * 0.00],
        [base_w  * 0.52, trunk_h * 0.10],
        [belly_w * 0.50, trunk_h * 0.28],
        [belly_w * 0.49, trunk_h * 0.44],
        [belly_w * 0.43, trunk_h * 0.60],
        [neck_w  * 0.58, trunk_h * 0.76],
        [neck_w  * 0.49, trunk_h * 0.89],
        [neck_w  * 0.55, trunk_h * 1.00],
        [neck_w  * 0.42, trunk_h * 1.04]
    ];
    left_pts = [for (i = [len(right_pts) - 1 : -1 : 0]) [-right_pts[i][0], right_pts[i][1]]];
    polygon(concat(right_pts, left_pts));
}

// Helper: Spreading gnarled boab crown (primary boughs + forked secondary twigs)
module boab_crown_2d(trunk_h = 240, neck_w = 72, crown_s = 1.0, flip_x = 1) {
    // Each primary limb: [base_x_frac, angle_deg_from_up, len1, r0, r1, fork_spread, len2]
    limbs = [
        [-0.44, -66, 92, 9.5, 5.2, 26, 56],
        [-0.32, -40, 108, 10.5, 5.5, 24, 64],
        [-0.14, -17, 114, 10.0, 5.2, 22, 62],
        [ 0.08,   9, 116, 10.2, 5.2, 22, 64],
        [ 0.28,  34, 106, 10.0, 5.2, 24, 60],
        [ 0.44,  62, 90,  9.0, 5.0, 26, 54]
    ];

    scale([flip_x, 1])
    for (L = limbs) {
        bx   = L[0] * neck_w;
        ang  = L[1];
        len1 = L[2] * crown_s;
        r0   = L[3] * crown_s;
        r1   = L[4] * crown_s;
        fsp  = L[5];
        len2 = L[6] * crown_s;

        p0 = [bx, trunk_h * 0.97];
        // Slight organic bend at mid-limb
        pm = [bx + sin(ang * 0.88) * len1 * 0.55, trunk_h * 0.97 + cos(ang * 0.88) * len1 * 0.55];
        p1 = [bx + sin(ang) * len1,               trunk_h * 0.97 + cos(ang) * len1];

        tapered_limb_2d(p0, pm, r0, (r0 + r1) * 0.55);
        tapered_limb_2d(pm, p1, (r0 + r1) * 0.55, r1);

        // Two main forks at end of primary limb
        for (sa = [-1, 1]) {
            a2 = ang + sa * fsp;
            p2 = [p1[0] + sin(a2) * len2, p1[1] + cos(a2) * len2];
            tapered_limb_2d(p1, p2, r1 * 0.92, max(2.2, 2.6 * crown_s));

            // Fine outer twig offshoot from mid-fork
            a3 = a2 + sa * 24;
            pm2 = [(p1[0] + p2[0]) * 0.5, (p1[1] + p2[1]) * 0.5];
            p3  = [pm2[0] + sin(a3) * (len2 * 0.52), pm2[1] + cos(a3) * (len2 * 0.52)];
            tapered_limb_2d(pm2, p3, max(2.2, 3.2 * crown_s), max(1.9, 2.1 * crown_s));
        }

        // Extra upward spur from mid-limb for gnarled Kimberley boab silhouette
        aspur = ang + (ang < 0 ? 18 : -18);
        pspur = [pm[0] + sin(aspur) * (len2 * 0.58), pm[1] + cos(aspur) * (len2 * 0.58)];
        tapered_limb_2d(pm, pspur, r1 * 0.82, max(2.0, 2.3 * crown_s));
    }
}

// Helper: Full V-carved Boab tree (crisp outlined bulbous trunk + dot-art belly + gnarled crown)
module boab_tree_vcarve_2d(
    trunk_h = 240,
    base_w  = 140,
    belly_w = 160,
    neck_w  = 72,
    crown_s = 1.0,
    flip_x  = 1,
    whorl_offset = [10, 0.36]
) {
    // 1. Crisp V-carved outline of the bulbous trunk
    difference() {
        offset(r = 2.2) boab_trunk_poly_2d(trunk_h, base_w, belly_w, neck_w);
        offset(r = -2.2) boab_trunk_poly_2d(trunk_h, base_w, belly_w, neck_w);
    }

    // 2. Traditional concentric dot-art whorls & neck dot rows inside the trunk
    intersection() {
        offset(r = -6.5) boab_trunk_poly_2d(trunk_h, base_w, belly_w, neck_w);
        union() {
            // Primary belly dot whorl (signature spiral/ring texture from uploaded painting)
            wx = whorl_offset[0];
            wy = trunk_h * whorl_offset[1];
            translate([wx, wy]) {
                circle(d = 8.5 * crown_s, $fn = 14);
                for (r_ring = [16, 30, 44, 58, 72, 86]) {
                    cnt = max(6, round(2 * 3.14159 * r_ring / 14.5));
                    dot_ring_2d(radius = r_ring * crown_s, count = cnt, dot_d = 5.4 * max(0.82, crown_s));
                }
            }
            // Secondary smaller dot whorl near lower opposite corner
            translate([-wx * 1.4, trunk_h * 0.14]) {
                circle(d = 6.5 * crown_s, $fn = 12);
                dot_ring_2d(radius = 15 * crown_s, count = 8, dot_d = 4.8 * max(0.82, crown_s));
                dot_ring_2d(radius = 28 * crown_s, count = 14, dot_d = 4.8 * max(0.82, crown_s));
            }
            // Vertical-arc dot bands filling the upper neck into the crown
            for (ny = [trunk_h * 0.68 : 13.5 * max(0.85, crown_s) : trunk_h * 0.96]) {
                for (nx = [-neck_w * 0.45 : 13.0 * max(0.85, crown_s) : neck_w * 0.45]) {
                    translate([nx, ny]) circle(d = 5.0 * max(0.82, crown_s), $fn = 12);
                }
            }
        }
    }

    // 3. Spreading gnarled crown limbs (bold V-carved silhouette)
    boab_crown_2d(trunk_h, neck_w, crown_s, flip_x);
}

// Helper: Boab tree trunk mask (used to keep ground lines/pods cleanly behind trunks)
module boab_trunk_mask_2d(trunk_h = 240, base_w = 140, belly_w = 160, neck_w = 72) {
    offset(r = 5.5) boab_trunk_poly_2d(trunk_h, base_w, belly_w, neck_w);
}

// Helper: Fallen Boab Nut Pod (teardrop seed pod with stem & cross-hatched interior)
module boab_pod_2d(len = 54, wid = 32, ang = 25) {
    rotate([0, 0, ang]) {
        // Outer teardrop pod outline
        difference() {
            hull() {
                translate([-len * 0.14, 0]) circle(d = wid, $fn = 20);
                translate([ len * 0.42, 0]) circle(d = wid * 0.36, $fn = 14);
            }
            hull() {
                translate([-len * 0.14, 0]) circle(d = wid - 6.8, $fn = 20);
                translate([ len * 0.42, 0]) circle(d = max(2.5, wid * 0.36 - 6.0), $fn = 14);
            }
        }
        // Short woody stem
        tapered_limb_2d([len * 0.45, 0], [len * 0.64, 0], 2.2, 1.8);
        // Interior seed-pod dot & rib detail
        translate([-len * 0.16, 0]) circle(d = 5.2, $fn = 12);
        translate([-len * 0.16,  8]) circle(d = 4.2, $fn = 10);
        translate([-len * 0.16, -8]) circle(d = 4.2, $fn = 10);
        translate([ len * 0.08,  5]) circle(d = 4.2, $fn = 10);
        translate([ len * 0.08, -5]) circle(d = 4.2, $fn = 10);
    }
}

module tunnel_boab_vcarve_2d(w = panel_w, h = ply_h) {
    inset = 42;

    // 1. Framed border clear of perimeter screw pilot holes
    translate([inset, inset])
        rounded_rect_stroke_2d([w - 2 * inset, h - 2 * inset], r = 20, width = 4.2);

    // Tree layout specs: [x, base_y, trunk_h, base_w, belly_w, neck_w, crown_s, flip_x, whorl_dx]
    // Foreground & midground grove inspired directly by the uploaded painting
    trees = [
        [ 152, 118, 178,  84,  96, 44, 0.72,  1,  -6],  // Far-left midground boab
        [ 380,  66, 250, 148, 166, 76, 1.02,  1,  16],  // Left-center HERO boab
        [ 645, 144, 168,  78,  90, 42, 0.70, -1,   6],  // Center background boab (tucked higher)
        [ 895,  80, 236, 130, 146, 66, 0.94, -1, -12],  // Right-center HERO boab
        [1200, 108, 198, 106, 118, 54, 0.82,  1,  10]   // Far-right midground boab
    ];

    pods = [
        [ 175,  88, 56, 32,  22],
        [ 515, 112, 58, 34, -28],
        [ 660,  80, 54, 30,  14],
        [ 755, 128, 50, 28, -18],
        [1035, 104, 58, 34,  32],
        [1295,  86, 52, 30, -24]
    ];

    // 2. Patterned earth / ground band (masked cleanly behind tree trunks and fallen pods)
    difference() {
        union() {
            // Subtle horizon divider line
            translate([inset + 14, 172])
                wavy_track_2d(length = w - 2 * inset - 28, amp = 5, waves = 6.0, width = 3.4, steps = 64);

            // Flowing dotted earth rows across the lower ground band
            for (row = [0 : 3]) {
                gy = 64 + row * 28;
                n_dots = 46;
                dx = (w - 2 * inset - 44) / (n_dots - 1);
                for (i = [0 : n_dots - 1]) {
                    px = inset + 22 + i * dx;
                    py = gy + 6.5 * sin(360 * 5.0 * (i / n_dots) + row * 55);
                    translate([px, py]) circle(d = 5.0, $fn = 10);
                }
            }
        }

        // Mask out all tree trunks so trees sit crisply in front of the earth pattern
        for (T = trees) {
            translate([T[0], T[1]])
                boab_trunk_mask_2d(T[2], T[3], T[4], T[5]);
        }
        // Keep a clean halo around each fallen pod so ground dots don't crowd pods
        for (P = pods) {
            translate([P[0], P[1]])
                rotate([0, 0, P[4]])
                    hull() {
                        translate([-P[2] * 0.14, 0]) circle(d = P[3] + 10, $fn = 16);
                        translate([ P[2] * 0.50, 0]) circle(d = P[3] * 0.45 + 8, $fn = 14);
                    }
        }
    }

    // 2B. Draw fallen Boab nut pods cleanly in the earth pockets (masked behind trunks)
    difference() {
        for (P = pods) {
            translate([P[0], P[1]])
                boab_pod_2d(len = P[2], wid = P[3], ang = P[4]);
        }
        for (T = trees) {
            translate([T[0], T[1]])
                boab_trunk_mask_2d(T[2], T[3], T[4], T[5]);
        }
    }

    // 3. Draw the 5 Boab trees (background trees first, foreground hero trees cleanly on top)
    //    Clipped to the inner border so outer twigs never cross the frame.
    intersection() {
        translate([inset + 8, inset + 8])
            square([w - 2 * inset - 16, h - 2 * inset - 16]);
        union() {
            for (T = trees) {
                translate([T[0], T[1]])
                    boab_tree_vcarve_2d(
                        trunk_h      = T[2],
                        base_w       = T[3],
                        belly_w      = T[4],
                        neck_w       = T[5],
                        crown_s      = T[6],
                        flip_x       = T[7],
                        whorl_offset = [T[8], 0.36]
                    );
            }
        }
    }
}

// ============================================================================
// 2C. INTERIOR TUNNEL RIGHT WALL — RAINBOW SERPENT V-CARVE ARTWORK (1420 x 565)
//     A sweeping Indigenous Rainbow Serpent undulating along the full length
//     of the tunnel wall, with:
//       - Organic tapered sinusoidal body (sculpted head -> muscular mid -> tail)
//       - Crisp V-carve outer border + inner dorsal rail
//       - Alternating geometric cross-bands, concentric medallions & dot rows
//       - Expressive almond head with twin eyes & forked tongue
//       - Flowing songline / waterhole country motifs tucked into the S-curve bays
//     Used on Panel 4 Interior (Right Tunnel Wall, Sheet 4)
// ============================================================================

// Serpent centerline position [x, y] for parameter t in [0..1]
function serpent_pos(t, x0, span, cy, amp, waves) = [
    x0 + t * span,
    cy + amp * sin(360 * waves * t + 22)
];

// Analytical unit normal to the serpent centerline at parameter t
function serpent_normal(t, span, amp, waves) =
    let(
        dx = span,
        dy = amp * cos(360 * waves * t + 22) * (360 * waves * 3.14159265 / 180),
        L  = sqrt(dx * dx + dy * dy)
    )
    [-dy / L, dx / L];

// Organic half-width of serpent body along t in [0..1]
function serpent_half_w(t) =
    (t < 0.08) ? (22 + (t / 0.08) * 24) :                       // Neck widening from 22 -> 46 mm
    (t < 0.62) ? (46 + 6 * sin(180 * (t - 0.08) / 0.54)) :      // Full body ~46..52 mm half-width
                 (46 * pow(max(0.0, 1 - (t - 0.62) / 0.38), 0.78) + 4.5); // Graceful tail taper -> 4.5 mm

// Single-polygon smooth serpent body
module serpent_body_poly_2d(x0 = 175, span = 1135, cy = 282.5, amp = 118, waves = 1.85, steps = 96) {
    top_pts = [
        for (i = [0 : steps])
            let(
                t = i / steps,
                p = serpent_pos(t, x0, span, cy, amp, waves),
                n = serpent_normal(t, span, amp, waves),
                r = serpent_half_w(t)
            )
            [p[0] + n[0] * r, p[1] + n[1] * r]
    ];
    bot_pts = [
        for (i = [steps : -1 : 0])
            let(
                t = i / steps,
                p = serpent_pos(t, x0, span, cy, amp, waves),
                n = serpent_normal(t, span, amp, waves),
                r = serpent_half_w(t)
            )
            [p[0] - n[0] * r, p[1] - n[1] * r]
    ];
    polygon(concat(top_pts, bot_pts));
}

// Stylized almond serpent head at t = 0 (aligned to the body entry tangent)
module serpent_head_poly_2d(x0 = 175, span = 1135, cy = 282.5, amp = 118, waves = 1.85) {
    p0  = serpent_pos(0, x0, span, cy, amp, waves);
    p1  = serpent_pos(0.02, x0, span, cy, amp, waves);
    ang = atan2(p0[1] - p1[1], p0[0] - p1[0]); // Points forward (leftward)

    translate(p0)
        rotate([0, 0, ang])
            hull() {
                translate([ 0, 0]) circle(r = 22, $fn = 24);
                translate([28, 0]) circle(r = 31, $fn = 28);
                translate([68, 0]) circle(r = 16, $fn = 20);
                translate([84, 0]) circle(r = 8,  $fn = 16);
            }
}

module tunnel_serpent_vcarve_2d(w = panel_w, h = ply_h) {
    inset = 42;
    cy    = h / 2;
    x0    = 185;
    span  = w - 295; // 1125 mm body + ~85 mm head = ~1210 mm total serpent length!
    amp   = 112;
    waves = 1.85;

    // 1. Framed border clear of perimeter screw pilot holes
    translate([inset, inset])
        rounded_rect_stroke_2d([w - 2 * inset, h - 2 * inset], r = 20, width = 4.2);

    // Waterhole medallion positions tucked into the open bays of the serpent's S-curves
    waterholes = [
        [ 335, 162, 0.72],
        [ 640, 408, 0.74],
        [ 945, 162, 0.72],
        [1245, 406, 0.64]
    ];

    // 2. Background country songlines (cleanly masked behind both the serpent and waterholes)
    difference() {
        union() {
            // Upper & lower flowing river/country tracks spanning the wall
            for (dy = [182, -182]) {
                translate([inset + 26, cy + dy])
                    wavy_track_2d(length = w - 2 * inset - 52, amp = 10, waves = 5.5, width = 3.4, steps = 64);
                translate([inset + 42, cy + dy])
                    wavy_dot_trail_2d(length = w - 2 * inset - 84, count = 22, y_offset = 16, dot_d = 5.2);
            }
        }

        // Mask around the serpent body & head
        offset(r = 16) {
            serpent_body_poly_2d(x0, span, cy, amp, waves);
            serpent_head_poly_2d(x0, span, cy, amp, waves);
        }
        // Mask around waterhole medallions so songlines never collide with them
        for (W = waterholes) {
            translate([W[0], W[1]]) circle(r = 76 * W[2], $fn = 28);
        }
    }

    // 2B. Waterhole medallions (cleanly masked behind the serpent)
    difference() {
        for (W = waterholes) {
            translate([W[0], W[1]]) waterhole_motif_2d(scale_f = W[2]);
        }
        offset(r = 16) {
            serpent_body_poly_2d(x0, span, cy, amp, waves);
            serpent_head_poly_2d(x0, span, cy, amp, waves);
        }
    }

    // 3. Crisp outer V-carve outline of the full Rainbow Serpent (head + undulating body)
    difference() {
        offset(r = 2.6) {
            serpent_body_poly_2d(x0, span, cy, amp, waves);
            serpent_head_poly_2d(x0, span, cy, amp, waves);
        }
        offset(r = -2.6) {
            serpent_body_poly_2d(x0, span, cy, amp, waves);
            serpent_head_poly_2d(x0, span, cy, amp, waves);
        }
    }

    // 4. Inner parallel dorsal rail along the thick body
    difference() {
        offset(r = -11.5) serpent_body_poly_2d(x0, span, cy, amp, waves);
        offset(r = -15.0) serpent_body_poly_2d(x0, span, cy, amp, waves);
    }

    // 5. Traditional Aboriginal geometric dorsal bands, medallions & dot spine inside body
    intersection() {
        offset(r = -15.5) serpent_body_poly_2d(x0, span, cy, amp, waves);
        union() {
            // Alternating centerline dots + flanking dots along the full length
            n_spine = 64;
            for (i = [1 : n_spine - 2]) {
                t = i / n_spine;
                p = serpent_pos(t, x0, span, cy, amp, waves);
                n = serpent_normal(t, span, amp, waves);
                r = serpent_half_w(t);

                if (i % 8 == 4 && r > 32) {
                    // Concentric serpent spirit medallion every 8th step
                    translate(p) {
                        circle(d = 9.0, $fn = 14);
                        stroke_ring_2d(radius = min(20, r * 0.44), width = 3.4);
                    }
                } else if (i % 8 == 0 && r > 22) {
                    // Twin transverse chevron/band bars across the serpent's back
                    ang = atan2(n[1], n[0]);
                    translate(p)
                        rotate([0, 0, ang]) {
                            translate([0, -5]) square([r * 1.9, 3.6], center = true);
                            translate([0,  5]) square([r * 1.9, 3.6], center = true);
                        }
                } else {
                    // Centerline dot + paired outer dot tracks where body is wide enough
                    translate(p) circle(d = 6.0, $fn = 12);
                    if (r > 30) {
                        translate([p[0] + n[0] * (r * 0.48), p[1] + n[1] * (r * 0.48)])
                            circle(d = 5.0, $fn = 10);
                        translate([p[0] - n[0] * (r * 0.48), p[1] - n[1] * (r * 0.48)])
                            circle(d = 5.0, $fn = 10);
                    }
                }
            }
        }
    }

    // 6. Expressive Serpent Head Details (twin eyes, crown dots & forked tongue)
    p0  = serpent_pos(0, x0, span, cy, amp, waves);
    p1  = serpent_pos(0.02, x0, span, cy, amp, waves);
    ang = atan2(p0[1] - p1[1], p0[0] - p1[0]);
    translate(p0)
        rotate([0, 0, ang]) {
            // Twin eyes with concentric ring
            for (sy = [-1, 1]) {
                translate([36, sy * 15]) {
                    stroke_ring_2d(radius = 7.5, width = 3.0);
                    circle(d = 5.5, $fn = 12);
                }
            }
            // Crown & snout dot markings
            translate([16,  0]) circle(d = 6.5, $fn = 12);
            translate([26,  0]) circle(d = 5.5, $fn = 12);
            translate([58,  0]) circle(d = 5.5, $fn = 12);
            translate([70,  0]) circle(d = 4.5, $fn = 10);

            // Graceful forked tongue extending forward
            tapered_limb_2d([88, 0], [112, 0], 2.4, 2.0);
            tapered_limb_2d([111, 0], [128,  10], 2.0, 1.6);
            tapered_limb_2d([111, 0], [128, -10], 2.0, 1.6);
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
