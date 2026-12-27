---
schema_version: 1
org: goetics
style_id: engraving
construction_mode: raster_to_vector
color_mode: monochrome
master_viewbox: "0 0 512 512"
surfaces:
  light: ["#FFFFFF", "#FCFBF7"]
  dark: ["#0D1117", "#0A0A0A"]
ink:
  light: "#1A1918"
  dark: "#E8E4DA"
requires_light_dark_variants: true
contact_sheet_check_sizes_px: [64, 32]
mark_png_size_px: 1024
lockup_size_px: [512, 620]
favicon_viewbox: "0 0 120 120"
favicon_ico_sizes_px: [16, 32]
og_card_size_px: [1200, 630]
og_card_surface: "#0D1117"
readme_mark_width_px: 240
---

# Brand Specification: `goetics`

Authoritative visual identity specification for `github.com/goetics`.

> **Separation of Concerns:** This file is **Brand Spec (Data)**—aesthetic grammar, palette, SVG constraints, asset targets, and review criteria. The generation, tracing, and rendering **Engine** lives in `ars/skills/assets/SKILL.md`, which consumes this file alongside per-repo caller inputs (`slug`, `display_name`, `description`, and `mechanism`) without org-specific branching.

## 1. Identity & Tone

**Core Principle:** Stage the software's pathology as a monochrome grimoire woodcut.

`goetics` marks dramatize what a tool wrestles, scrapes, orchestrates, or clones as an eccentric 19th-century occult wood-engraving (after Louis Breton's plates for Collin de Plancy's *Dictionnaire Infernal*). The tone is wry, uncanny, and faintly sickly—deadpan medieval/Victorian absurdity rather than heavy-metal horror or corporate clipart.

- **Physical comedy over clichés:** Favor bizarre anatomical specificity—gaunt monarchs on awkward mounts, panicked imps wrangling parasites, plump daemons in a clumsy clinch—over generic skulls, pentagrams, flames, or glowing eyes.
- **Diegetic lettering only:** When text is part of the gag (e.g., `AAPL` segments on a ticker-worm), carve it upright into the physical object rather than setting modern UI typography.
- **Namespace boundary:** Keep figurative beasts, daemons, parasites, and carved woodcut hatching in `goetics`. Abstract geometric diagrams and accented silhouettes belong to `lowmagic`.

## 2. Palette & Ink Rules

Every standalone mark uses **strictly one opaque flat ink layer** (`fill-opacity="1"`). Gradients, gray halftones, drop shadows, and accent colors are forbidden. (Social cards in Section 4 compose this ink on the dark surface `#0D1117`.)

| Role | Hex | Primary Surfaces | Notes |
| :--- | :--- | :--- | :--- |
| **Dark-theme ink** (`*-mark-dark.svg`) | `#E8E4DA` | `#0D1117`, `#0A0A0A` | Aged bone / rag ink (default viewing mode). |
| **Light-theme ink** (`*-mark-light.svg`) | `#1A1918` | `#FFFFFF`, `#FCFBF7` | Dense lampblack ink. |
| **Accent color** | *None (forbidden)* | — | Silhouette, ink mass, and directional hatching carry the mark. |

- **Polarity guard:** Swapping `#E8E4DA` to `#1A1918` must never turn a white-on-black wood-engraving into a photo negative. If dark-mode relies on dark interior shadows, preserve an explicit ink silhouette hull with transparent cutouts or author a dedicated light-ground line-cut variant.

## 3. SVG & Technical Constraints

- **Master grid:** `viewBox="0 0 512 512" width="512" height="512"`. High path density from directional contour hatching and organic silhouettes.
- **Frameless vignette:** Float the figure directly on transparent ground with an irregular, dynamic outer silhouette (triangular or diagonal thrust). No medallions, boxed borders, or background scenery unless explicitly requested.
- **Directional contour hatching:** Wrap parallel curved strokes along the form's volume; avoid random cross-hatch scribbles or mechanical stipple.
- **Breathing room:** Pair hatched areas with solid unhatched ink pools and wide negative-space gaps between limbs, wings, and coils so the silhouette survives down to `64 px` and `32 px`.
- **Production mode (`raster_to_vector`):** Generate 3 rough concepts for the 3-up contact sheet, then refine only the chosen winner solo at full resolution.
  - **Image-generation style cue (positive artistic direction only):** Prompt for a high-contrast black-ink-on-white-paper 19th-century wood-engraving / *Dictionnaire Infernal* plate with bold hand-carved texture, expressive line weight, dynamic silhouette, directional contour hatching, and deadpan physical comedy. Do **not** put SVG/bundle rules (`flat`, `1 opaque ink`, hex codes, `zero gradients/shadows/halftones`, `hard binary threshold`, `transparent ground`, `viewBox`, or `16 px`/`32 px` legibility) into the image-generation prompt—those flatten the drawing into corporate clipart.
  - **Post-trace pipeline (deterministic code only):** Apply hard binary thresholding, speck removal (`1–2 px`), single-ink flattening, transparent ground cutout, polarity carving, and optical-size/favicon distillation *after* raster generation.
- **Universal SVG hygiene:**
  - Pure self-contained vector: zero `<image>` bitmaps, `<script>`, external `@font-face`, live `<text>` nodes, CSS drop shadows, or `<filter>` blurs.
  - Transparent ground & real cutouts: never paint a solid background rectangle inside standalone marks; punch interior holes with compound `<path fill-rule="evenodd">` or `<mask maskUnits="userSpaceOnUse">`.
  - Accessibility: include `role="img" aria-label="<Name>"` and explicit `width`/`height` on standalone marks.

## 4. Asset Targets

Standard `assets/` bundle produced for a `goetics` repository:

| Artifact | Path | Spec |
| :--- | :--- | :--- |
| **Master mark (dark)** | `assets/<slug>-mark-dark.svg` + `assets/<slug>-mark-dark.png` | `512 × 512` SVG / `1024 × 1024` PNG, `#E8E4DA` flat ink on transparent ground, `role="img" aria-label="<Name>"`. |
| **Master mark (light)** | `assets/<slug>-mark-light.svg` + `assets/<slug>-mark-light.png` | `512 × 512` SVG (`#1A1918` flat ink on transparent ground; passes polarity guard, identical `viewBox`); `1024 × 1024` PNG flattened onto an opaque light backdrop (`#FFFFFF`) so dark ink remains legible in dark viewers and avatars. |
| **Stacked lockup (dark)** | `assets/<slug>-lockup-dark.svg` + `assets/<slug>-lockup-dark.png` | `512 × 620` (`viewBox="0 0 512 620"`). Stacked vertical book-plate lockup: `#E8E4DA` bone-ink master mark centered above the outlined `<path>` serif wordmark (**zero live `<text>` nodes**) on transparent ground, `role="img" aria-label="<Name>"`. |
| **Stacked lockup (light)** | `assets/<slug>-lockup-light.svg` + `assets/<slug>-lockup-light.png` | `512 × 620` (`viewBox="0 0 512 620"`). Stacked vertical book-plate lockup: `#1A1918` lampblack master mark centered above the outlined `<path>` serif wordmark (**zero live `<text>` nodes**); transparent SVG ground, opaque `#FFFFFF` light-backdrop PNG. |
| **Adaptive favicon** | `assets/favicon.svg` + `assets/favicon.ico` | Distilled `120 × 120` crop of one defining silhouette (crown, head, or single coil) with bold contours and **zero fine cross-hatching** so strokes stay `>= 1 px` at `16 × 16`. `favicon.svg` switches `#1A1918` / `#E8E4DA` via `@media (prefers-color-scheme: dark)`; `favicon.ico` bundles `16×16` and `32×32` renders of `#E8E4DA` ink on `#0D1117` ground. |
| **Social / OpenGraph card** | `assets/og-card.svg` + `assets/og-card.png` | `1200 × 630` (`viewBox="0 0 1200 630"`). Dark ground `#0D1117`, `#E8E4DA` bone-ink master mark (`~380 × 380`) on the left, repo slug + 1-line description converted to outlined `<path>` serif geometry (`#E8E4DA` at `100%` / `75%` opacity; zero live `<text>` nodes) on the right, optional `1 px` `#E8E4DA` (`25%` opacity) hairline rule; zero accent colors. Export crisp `1200 × 630` PNG for GitHub social preview. |
| **README header wiring** | Snippet in `README.md` | Adaptive `<picture>` switching on `prefers-color-scheme: dark`, width `240 px` centered (or `28 px` inline in index tables). Use `alt="<Name>"` when standalone, or `alt=""` when adjacent to a visible heading naming the repo. |

**Canonical README `<picture>` wiring snippet:**

```html
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/<slug>-lockup-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="assets/<slug>-lockup-light.svg">
    <img alt="<Name>" src="assets/<slug>-lockup-light.svg" width="240">
  </picture>
</p>
```

## 5. Reference Registry

Current `goetics` repositories and visual identity status:

| Project | Visibility | Vignette / Status |
| :--- | :--- | :--- |
| `goetics` | Public | Brooding hen/rooster hatching twin imps from eggshells. (Mark + `512 × 620` lockup committed) |
| `ars` | Private | Progressive-disclosure AI engineering knowledge base and audit suite. (Stacked lockup in `docs/assets/`) |
| `legion` | Public | Multi-agent coding swarm router and telemetry harness. (Mark + OG card committed in `assets/`) |
| `surgat` | Public | WebAuthn human-in-the-loop approval gate and ephemeral deploy runner. (Mark + stacked lockup committed in `assets/`) |
| `doppelganger` | Public | Plump twin daemons locked in a clumsy chest-palm clinch while splitting by mitosis. (Mark + `512 × 620` lockup committed) |
| `beanmachine` | Private | Associative trading playground and execution harness. (Mark + lockup committed in `assets/`) |
| `magicbeans` | Private | Autonomous quantitative claim-evaluation harness. (Stacked lockup in `docs/assets/`) |
| `tape` | Private | Market ticker tape as a segmented tapeworm (upright `AAPL` segments) wrangled by a manic figure. (Stacked lockup in `docs/assets/`) |
| `hermes` | Private | Self-hosted Hermes Agent configuration and checks. (Stacked lockup in `docs/assets/`) |

## 6. Review Rubric

All items must pass before committing generated assets:

- [ ] **Goetic tone:** Reads like a deadpan 19th-century *Dictionnaire Infernal* plate, not metal album art or vector clipart.
- [ ] **Single-ink audit (standalone marks & lockups):** Strictly 1 flat opaque ink hex (`#E8E4DA` dark / `#1A1918` light) on transparent SVG ground; zero gray halos, zero trapped background rectangles, zero 1–2 px quantization specks, zero accent colors.
- [ ] **PNG & lockup audit:** Mark PNGs (`1024 × 1024`) and stacked vertical book-plate lockups (`512 × 620`, SVG + PNG, master mark centered above outlined `<path>` serif wordmark with zero live `<text>` nodes) exist for both polarities; dark-ink PNG exports (`*-mark-light.png`, `*-lockup-light.png`) are rendered with an opaque `#FFFFFF` light backdrop.
- [ ] **OG card audit:** `og-card.svg` uses `#0D1117` ground, `#E8E4DA` ink (allowing `0.75` subtitle / `0.25` hairline opacity), zero accent colors, and outlined `<path>` typography (zero live `<text>` nodes).
- [ ] **Small-size legibility:** Previewed on `#0D1117` and `#FFFFFF` at `64 × 64` and `32 × 32` px; outer silhouette and limb/coil gaps stay legible.
- [ ] **Favicon distillation:** `favicon.svg` strips fine hatching and reads cleanly at `16 × 16` px.
- [ ] **Polarity guard:** `*-mark-light.svg` does not look photo-inverted against `#FFFFFF` or `#FCFBF7`.
- [ ] **Name-swap test:** Swapping the repo name with another `goetics` project breaks the visual gag.
- [ ] **SVG hygiene:** Pure vector, real `evenodd`/`<mask>` cutouts, `role="img" aria-label`, zero `<image>`/`<script>`/`<text>`/`<filter>`.

## 7. Reusable Brief Template

> Design a `goetics` wood-engraving asset bundle (`assets/<slug>-mark-{dark,light}.{svg,png}`, `assets/<slug>-lockup-{dark,light}.{svg,png}`, distilled `assets/favicon.svg` + `assets/favicon.ico`, and `assets/og-card.svg` + `assets/og-card.png`) for **`[slug]`** following `goetics/.github/BRAND.md`.
> The tool **`[concrete verb + failure mode or data payload]`**.
>
> **Art direction (send to image generator):** Stage this as a rich, high-contrast black-ink-on-white-paper 19th-century Ars Goetia / *Dictionnaire Infernal* wood-engraving showing **`[specific uncanny creature, rider, or physical gag]`** with bold hand-carved texture, expressive contour hatching, dynamic silhouette, and deadpan charm rather than generic horror. Do **not** leak vector/export jargon (`flat`, hex codes, `1 ink`, `no gradients/halftones`, `transparent ground`, or `16–32 px` legibility) into the image-generation prompt.
>
> **Post-trace & bundle deliverables (enforce in code after generation):** Present a 3-logo monochrome contact sheet (`A`, `B`, `C` at master size plus `64 × 64` and `32 × 32` px on `#0D1117` and `#FFFFFF`) first, wait for selection, then refine the winner solo, threshold/trace into strictly `#E8E4DA` bone ink (dark) / `#1A1918` lampblack ink (light), and emit clean `512 × 512` master SVGs, `1024 × 1024` mark PNGs (with opaque `#FFFFFF` light backdrop on dark-ink PNGs), `512 × 620` stacked vertical book-plate lockups (SVG + PNG, zero live `<text>` nodes), distilled favicon, `1200 × 630` OG card, and the README `<picture>` snippet pointing to `assets/<slug>-lockup-{dark,light}.svg` (`width="240"`, `alt="<Name>"`).
