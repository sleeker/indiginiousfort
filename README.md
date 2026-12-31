# indiginiousfort

Modular toddler play fort (`1600 × 1600 mm` footprint, `600 mm` deck height, `600 mm` upper safety railing) reworked under the [`MakerSpace`](https://github.com/sleeker/MakerSpace) / [`workshop`](https://github.com/sleeker/workshop) parametric OpenSCAD workflow.

Built on the exact structural footprint and play layout of `toddlers-fort-v1` (4× concreted `90 × 90 mm` H4 corner posts, 11 modular `90 × 45 mm` H3 frames, platform deck, slide, climbing ramp, and rope ladder), **`indiginiousfort`** replaces all external decking slats **and** lines the interior of the crawl-in under-deck tunnel with **`18 mm` CNC-cut Marine Plywood** featuring **`90°` V-carved Indigenous-inspired artwork** (gathering U-rings, concentric meeting-place circles, dot rings, and wavy bush-tucker songline tracks) matching `Indigenous Kitchen`.

---

## Views

### Assembled Model
![Assembled Model](renders/assembled.png)

### Assembled Model (Plain Panels, No V-Carve Artwork)
![Assembled Model Plain](renders/assembled_plain.png)

### Exploded View
![Exploded View](renders/exploded.png)

### Exploded View (Plain Panels, No V-Carve Artwork)
![Exploded View Plain](renders/exploded_plain.png)

### All Parts Laid Flat (5 LowRider v4 CNC Sheets)
![All Parts Laid Flat](renders/flat_layout.png)

### CNC Cut Profiles Only (No V-Carve Artwork)
![CNC Cut Profiles Only](renders/flat_layout_profiles.png)

---

## Key Design Highlights

- **Same Proven Fort Geometry (`1600 × 1600 mm`):** Identical `1420 mm` clear spans, `600 mm` lower tunnel, `600 mm` upper toddler safety railing, `600 mm` crawl-through doorway (split bottom plate, no trip bar, smooth `R55` arched ply cutout), `1800 × 400 mm` slide, `800 mm` slatted climbing ramp, and `600 mm` rope ladder.
- **81 mm Sandwich Tunnel Walls Inside 90 mm Posts:** Each lower wall (Panels 1–4) sandwiches the `45 mm` timber frame between `18 mm` exterior carved marine ply and `18 mm` interior tunnel carved marine ply (`18 + 45 + 18 = 81 mm <= 90 mm`), giving a crisp `4.5 mm` shadow-line reveal on both sides and a smooth, splinter-free, art-lined crawl-in tunnel.
- **Custom Story-Driven Tunnel Interior Murals (No Ceiling/Floor Carving):**
  - **Left Tunnel Wall (`Panel 3 Int`, Sheet 3):** Kimberley **Boab Grove** V-carve mural featuring 5 bottle-trunked boab trees at foreground/midground depth, concentric dot-art trunk whorls, gnarled spreading bare-limb crowns, dotted earth rows, and scattered fallen boab nut pods.
  - **Right Tunnel Wall (`Panel 4 Int`, Sheet 4):** Full-length **Rainbow Serpent** undulating across the `1420 mm` tunnel wall with sculpted head, eyes & forked tongue, inner dorsal rail, alternating spirit medallions, cross-bands & dot rows, and waterhole bays.
  - **Back & Doorway Interior Walls (`Panels 2 & 1 Int`):** Matching gathering U-ring and flowing songline motifs; deck ceiling underside and ground floor remain plain.
- **Smart 5-Sheet LowRider v4 Nesting:** Sizing marine ply panels to `565 mm` tall (`20 mm` rot-preventing ground clearance + `15 mm` top timber-rail reveal) lets two `1420 × 565 mm` panels nest side-by-side on each `1200 × 2400 mm` sheet (`1154 mm <= 1170 mm` safe width), cutting stock from **9 sheets down to 5 sheets**.
- **Two-Tone Indigenous V-Carve Finish:** Stain marine ply rich reddish-ochre + 1 sealing coat *before* CNC V-carving (`90°` V-bit, `2.0 mm` deep), flood-fill the carved grooves with cream/sand exterior acrylic, sand the face clean, round all edges (`3 mm` roundover bit), and seal with 2–3 coats of exterior marine spar varnish (especially all plywood end-grain).

---

## Build & Export

```bash
# Render all 6 static views (assembled, exploded, flat_layout + plain/profile variants)
./scripts/render-views.sh

# Export all 10 LowRider v4 CNC DXF files (Sheets 1–5 profile + V-carve)
./scripts/export-cad.sh

# Sync any workshop wiki/catalog updates back to origin/main
./scripts/sync-workshop.sh "Update workshop wiki from indiginiousfort"

# Create (if needed) and upload this project to GitHub
./scripts/publish-github.sh
```

See [BOM.md](BOM.md) for the complete Bill of Materials, 5-sheet CNC cut list, timber framing schedule, and Bunnings shopping list.
