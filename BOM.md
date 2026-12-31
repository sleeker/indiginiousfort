# Bill of Materials (BOM) & Cut List — indiginiousfort

Complete Bill of Materials, LowRider v4 CNC sheet nesting schedule, structural timber cut list, play accessories, and outdoor finish schedule for **`indiginiousfort`** — a MakerSpace rework of `toddlers-fort-v1` (`1600 × 1600 mm` outer footprint, `1420 mm` inner span, `600 mm` deck height, `600 mm` upper toddler safety railing, `600 mm` post embedment) replacing all external decking slats and adding interior tunnel wall linings in **`18 mm` CNC V-carved Marine Plywood** with Indigenous-inspired motifs matching `Indigenous Kitchen`.

> **Calipers Check Before CAM:** Commercial `18 mm` Marine Plywood typically measures `17.2–18.1 mm`. Measure your physical sheets with digital calipers, update `sheet_thickness` in [`cad/params.scad`](cad/params.scad), and re-run `./scripts/export-cad.sh` before generating G-code.

---

## 1. 3D Printed Parts (Bambu Lab A1)

| Part | File | Qty | Material | Print Settings / Orientation |
| :--- | :--- | :---: | :--- | :--- |
| *None required for base fort* | — | 0 | — | All structural panels are CNC-routed `18 mm` Marine Plywood on the LowRider v4; optional future safety bolt caps or custom plaques can be added as `cad/print_*.scad`. |

---

## 2. CNC Sheet Parts (LowRider v4 CNC — `1200 × 2400 mm`)

- **Stock Required:** **4×** `1200 × 2400 × 18 mm` Marine Plywood full sheets (**Sheets 1–4**) + **1×** `1200 × 1500+ × 18 mm` Marine Plywood half-sheet or 5th full sheet (**Sheet 5**).
- **Why `565 mm` panel height (on `600 mm` timber frames)?**
  1. Keeps the marine ply bottom edge **`20 mm` off damp soil/grass** (prevents moisture wicking) with a crisp `15 mm` top timber reveal.
  2. Allows **two `1420 × 565 mm` panels to nest side-by-side** on a `1200 × 2400 mm` sheet (`15 + 565 + 24 + 565 + 15 = 1184 mm <= 1200 mm`), cutting total sheet requirement from **9 sheets down to 5 sheets**.
- **Two-Pass CNC Order (DO NOT MOVE STOCK BETWEEN PASSES):**
  1. **Pass 1 — V-Carve Artwork:** `90°` V-bit (`vbit-90deg`, `12.7 mm`), **`2.0 mm` depth** using `exports/dxf/cnc_sheet<N>_vcarve.dxf`.
  2. **Pass 2 — Through-Cut Profile & Pilots:** `6.35 mm` (`1/4"`) downcut or compression endmill (`10 × 3.5 mm` holding tabs) + `Ø 3.5 mm` peck/drill for screw pilots using `exports/dxf/cnc_sheet<N>_profile.dxf`.

### Sheet 1 (`1200 × 2400 × 18 mm` — Used: `1154 × 2009 mm`)
- **V-Carve DXF:** [`exports/dxf/cnc_sheet1_vcarve.dxf`](exports/dxf/cnc_sheet1_vcarve.dxf) (`90°` V-bit, `2.0 mm`)
- **Profile DXF:** [`exports/dxf/cnc_sheet1_profile.dxf`](exports/dxf/cnc_sheet1_profile.dxf) (`6.35 mm` downcut/compression)

| Panel | Location | Qty | Stock & Thickness | Dimensions (`X × Y mm`) | Endmill | V-Carve Artwork |
| :--- | :--- | :-: | :--- | :--- | :--- | :--- |
| **Panel 1 Ext** | Front Lower Doorway (Exterior) | 1 | `18 mm` Marine Ply | `1420 × 565` (`600 × 490` R55 arch) | `6.35 mm` + `90°` V-bit | Twin pillar gathering circles + wavy lintel track |
| **Panel 1 Int** | Front Lower Doorway (Tunnel Interior) | 1 | `18 mm` Marine Ply | `1420 × 565` (`600 × 490` R55 arch) | `6.35 mm` + `90°` V-bit | Twin pillar gathering circles + wavy lintel track |
| **Panel 10 Ext** | Right Upper Slide Mini-Panel A | 1 | `18 mm` Marine Ply | `485 × 565` | `6.35 mm` + `90°` V-bit | Gathering U-ring motif + top/bottom wavy tracks |
| **Panel 11 Ext** | Right Upper Slide Mini-Panel B | 1 | `18 mm` Marine Ply | `485 × 565` | `6.35 mm` + `90°` V-bit | Gathering U-ring motif + top/bottom wavy tracks |

### Sheet 2 (`1200 × 2400 × 18 mm` — Used: `1154 × 2009 mm`)
- **V-Carve DXF:** [`exports/dxf/cnc_sheet2_vcarve.dxf`](exports/dxf/cnc_sheet2_vcarve.dxf) (`90°` V-bit, `2.0 mm`)
- **Profile DXF:** [`exports/dxf/cnc_sheet2_profile.dxf`](exports/dxf/cnc_sheet2_profile.dxf) (`6.35 mm` downcut/compression)

| Panel | Location | Qty | Stock & Thickness | Dimensions (`X × Y mm`) | Endmill | V-Carve Artwork |
| :--- | :--- | :-: | :--- | :--- | :--- | :--- |
| **Panel 2 Ext** | Back Lower Solid (Exterior, under ramp) | 1 | `18 mm` Marine Ply | `1420 × 565` | `6.35 mm` + `90°` V-bit | Central gathering U-ring + flanking waterholes + songlines |
| **Panel 2 Int** | Back Lower Solid (Tunnel Interior) | 1 | `18 mm` Marine Ply | `1420 × 565` | `6.35 mm` + `90°` V-bit | Triple connected gathering journey + double river tracks |
| **Panel 8 Ext** | Left Upper Ladder Mini-Panel A | 1 | `18 mm` Marine Ply | `385 × 565` | `6.35 mm` + `90°` V-bit | Gathering U-ring motif + top/bottom wavy tracks |
| **Panel 9 Ext** | Left Upper Ladder Mini-Panel B | 1 | `18 mm` Marine Ply | `385 × 565` | `6.35 mm` + `90°` V-bit | Gathering U-ring motif + top/bottom wavy tracks |
| **Panel 6 Ext** | Back Upper Ramp Mini-Panel A | 1 | `18 mm` Marine Ply | `285 × 565` | `6.35 mm` + `90°` V-bit | Concentric waterhole motif + top/bottom wavy tracks |

### Sheet 3 (`1200 × 2400 × 18 mm` — Used: `1154 × 2009 mm`)
- **V-Carve DXF:** [`exports/dxf/cnc_sheet3_vcarve.dxf`](exports/dxf/cnc_sheet3_vcarve.dxf) (`90°` V-bit, `2.0 mm`)
- **Profile DXF:** [`exports/dxf/cnc_sheet3_profile.dxf`](exports/dxf/cnc_sheet3_profile.dxf) (`6.35 mm` downcut/compression)

| Panel | Location | Qty | Stock & Thickness | Dimensions (`X × Y mm`) | Endmill | V-Carve Artwork |
| :--- | :--- | :-: | :--- | :--- | :--- | :--- |
| **Panel 3 Ext** | Left Lower Solid (Exterior, under ladder) | 1 | `18 mm` Marine Ply | `1420 × 565` | `6.35 mm` + `90°` V-bit | Central gathering U-ring + flanking waterholes + songlines |
| **Panel 3 Int** | Left Lower Solid (Tunnel Interior — Boab Wall) | 1 | `18 mm` Marine Ply | `1420 × 565` | `6.35 mm` + `90°` V-bit | Kimberley Boab grove (5 bulbous dot-whorl trees, gnarled crowns, dotted earth & fallen boab pods) |
| **Panel 7 Ext** | Back Upper Ramp Mini-Panel B | 1 | `18 mm` Marine Ply | `285 × 565` | `6.35 mm` + `90°` V-bit | Concentric waterhole motif + top/bottom wavy tracks |

### Sheet 4 (`1200 × 2400 × 18 mm` — Used: `1154 × 1420 mm`)
- **V-Carve DXF:** [`exports/dxf/cnc_sheet4_vcarve.dxf`](exports/dxf/cnc_sheet4_vcarve.dxf) (`90°` V-bit, `2.0 mm`)
- **Profile DXF:** [`exports/dxf/cnc_sheet4_profile.dxf`](exports/dxf/cnc_sheet4_profile.dxf) (`6.35 mm` downcut/compression)

| Panel | Location | Qty | Stock & Thickness | Dimensions (`X × Y mm`) | Endmill | V-Carve Artwork |
| :--- | :--- | :-: | :--- | :--- | :--- | :--- |
| **Panel 4 Ext** | Right Lower Solid (Exterior, under slide) | 1 | `18 mm` Marine Ply | `1420 × 565` | `6.35 mm` + `90°` V-bit | Central gathering U-ring + flanking waterholes + songlines |
| **Panel 4 Int** | Right Lower Solid (Tunnel Interior — Serpent Wall) | 1 | `18 mm` Marine Ply | `1420 × 565` | `6.35 mm` + `90°` V-bit | Full-length Rainbow Serpent (tapered undulating body, dorsal medallions/bands, eyes & forked tongue, waterholes) |

### Sheet 5 (`1200 × 1500+ × 18 mm` Half-Sheet or Full Sheet — Used: `565 × 1420 mm`)
- **V-Carve DXF:** [`exports/dxf/cnc_sheet5_vcarve.dxf`](exports/dxf/cnc_sheet5_vcarve.dxf) (`90°` V-bit, `2.0 mm`)
- **Profile DXF:** [`exports/dxf/cnc_sheet5_profile.dxf`](exports/dxf/cnc_sheet5_profile.dxf) (`6.35 mm` downcut/compression)

| Panel | Location | Qty | Stock & Thickness | Dimensions (`X × Y mm`) | Endmill | V-Carve Artwork |
| :--- | :--- | :-: | :--- | :--- | :--- | :--- |
| **Panel 5 Ext** | Front Upper Solid Railing (Exterior) | 1 | `18 mm` Marine Ply | `1420 × 565` | `6.35 mm` + `90°` V-bit | Central gathering U-ring + flanking waterholes + songlines |

---

## 3. Structural Timber, Decking & Play Accessories

*Prefer Non-Arsenic (LOSP / Copper Azole / MicroPro) H3/H4 treated pine for toddler play structures.*

| Item | Spec | Qty | Preferred Supplier | Cut Yield & Notes |
| :--- | :--- | :---: | :--- | :--- |
| **Marine Plywood (Full Sheets)** | `2400 × 1200 × 18 mm` Marine / Exterior Hardwood Ply (A/B or B/C) | **4 sheets** | Bunnings / Timber Merchant | Sheets 1–4 (14 panels) |
| **Marine Plywood (5th Sheet / Half)** | `2400 × 1200 × 18 mm` (or `>= 1500 × 1200 mm` half-sheet) | **1 sheet** | Bunnings / Timber Merchant | Sheet 5 (Panel 5 Ext + large spare offcut) |
| **Main Corner Posts** | `90 × 90 mm`, `1800 mm` (`1.8 m`) H4 Treated Pine Post | **4 lengths** | Bunnings | `600 mm` concreted in-ground + `600 mm` lower + `600 mm` upper |
| **Panel Framing Timber** | `90 × 45 mm`, `1800 mm` (`1.8 m`) H3 Treated Pine Framing | **20 lengths** | Bunnings | `9× 1420`, `2× 410`, `4× 285`, `4× 385`, `4× 485`, `24× 510 mm` (identical 11-panel framing schedule as `toddlers-fort-v1`) |
| **Platform Subframe Joists** | `90 × 45 mm`, `1800 mm` (`1.8 m`) H3 Treated Pine | **7 lengths** | Bunnings | `7 × 1420 mm` (`2` outer ledgers + `5` internal joists on hangers) |
| **Deck Floor & Ramp Treads (Pine)** | `90 × 22 mm`, `3000 mm` (`3.0 m`) H3 Treated Pine Decking | **12 lengths** | Bunnings | `17 × 1600 mm` deck boards + `8 × 800 mm` ramp treads from offcuts *(or substitute 4–5× `5.4 m` Ekodeck `137 × 23 mm`, Bunnings `p0650065`)* |
| **Slatted Ramp Stringers** | `90 × 45 mm`, `3000 mm` (`3.0 m`) H3 Treated Pine | **1 length** | Bunnings | Cut into `2 × 1166 mm` angled stringers (`~31°` over `1000 mm` base) |
| **Rope Ladder Rungs** | `30 mm × 1200 mm` Porta Tasmanian Oak Dowel | **2 lengths** | Bunnings | Cut into `4 × 600 mm` rungs; seal with marine varnish |
| **Rope Ladder Side Ropes** | `12 mm × 10 m` Grunt Braided Polyester Rope | **1 pack** | Bunnings | Cut in half; figure-eight stopper knots under each rung (`~180 mm` spacing) |
| **Toddler Slide** | `1800 mm` long × `400 mm` wide (`600 mm` drop, `~19.5°`) | **1 unit** | Existing (Owner-Supplied) | Mounts in Right upper `450 mm` opening |

---

## 4. Purchased Hardware, Fasteners & Finishes

| Item | Spec | Qty | Preferred Supplier | Notes |
| :--- | :--- | :---: | :--- | :--- |
| **Marine Ply Cladding Screws** | `10G × 45 mm` or `10G × 50 mm` 304/316 SS Countersunk Decking Screws | **1 box (300–500 pk)** | Bunnings | ~220 screws across all 15 CNC marine ply panels (pre-drilled `Ø 3.5 mm` CNC pilots) |
| **Frame Assembly Screws** | `14G × 75 mm` Zenith Galvanised Hex Head Timber Screws | **1 box (100 pk)** | Bunnings | `~96` screws (`8` per panel frame); pre-drill `4 mm` pilots |
| **Post-to-Panel Batten Screws** | `14G × 100 mm` Zenith Galvanised Bugle Head Batten Screws | **1 box (100 pk)** | Bunnings | `~60` screws anchoring panels to `90 × 90` corner posts & deck ledgers |
| **Joist Hangers & Nails** | Pryda `45 × 90 mm` Timber Joist Hangers + `35 mm` Connector Nails | **10 hangers + 1 box** | Bunnings | Supports the `5` internal platform deck joists |
| **Rope Ladder Anchors** | `M10 × 120 mm` Galvanised Eye Bolts (with nuts & large washers) | **2 bolts** | Bunnings | Bolted through left upper framing to anchor rope ladder |
| **Rapid Set Concrete** | `20 kg` Bastion or Dunlop Rapid Set Concrete | **8 bags** | Bunnings | `2` bags per post hole (`600 mm` deep × `300 mm` wide) |
| **Exterior Wood Glue** | Waterproof Exterior PVA (Titebond III / Type 3) | **1 bottle** | Bunnings | Optional bead on frame-to-ply joints |
| **Base Ochre Stain** | Exterior Timber Stain / Decking Oil (Merbau / Terracotta Ochre) | **2 L** | Bunnings | Matches `Indigenous Kitchen` warm Bush Tucker tone |
| **V-Carve Contrast Paint** | Exterior Acrylic Paint (Cream / Sand / Ochre-White) | **250 mL** | Bunnings | Flood-fill `2.0 mm` V-carved grooves, then sand surface lightly |
| **Outdoor Topcoat** | Exterior Marine Spar Varnish or UV Outdoor Polyurethane (Satin/Matte) | **2 L** | Bunnings | 2–3 coats over all faces and **heavily seal all exposed plywood end-grain** |
