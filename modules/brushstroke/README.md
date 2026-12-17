# Brushstroke (`modules/brushstroke/`) -- FrameGrid, Skate & Open Image

**Language:** EN
**Stamp:** `20261205.171330` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant)
**Status:** Living (`Room: checkable` -- Ring 4 immediate-mode visual surface,
Skate canvas & almanac, Open Image codecs, and touch/editor primitives)
**Where this sits:** Modules ring map [`../README.md`](../README.md) --
Repository home [`../../README.md`](../../README.md) -- Skate room
[`skate/README.md`](skate/README.md) -- Open Image room
[`image/README.md`](image/README.md)

---

## What This Room Holds

`modules/brushstroke/` seats Grain's Ring 4 visual and drawing layer:
immediate-mode `FrameGrid` UI (`skate_grid.rye`, `brush_parse.rye`,
`tokens.rye`), deterministic Skate canvas scenes and Twilight Almanac art
(`skate/`), pure-function Open Image codecs and editors (`image/`), and
touch/filmstrip interaction shells. Every surface draws into bounded pixel
buffers with explicit dimensions and deterministic checksums.

## Inventory (`git ls-files`, 374 Tracked Files)

| Path | Count | Role |
| --- | ---: | --- |
| Top-level `.rye`, `.brush`, C/H files | 86 | Core FrameGrid (`skate_grid.rye`), brush parser (`brush_parse.rye`), photo/crop/filter/filmstrip editors, sprite shelves, and styling tokens |
| [`image/`](image/README.md) | 233 | Open Image decoders, encoders, pure transforms, and [`MODULES.md`](image/MODULES.md) roster |
| [`glow/`](glow/) | 27 | Glow visual surface desks and pure layout expressions |
| [`skate/`](skate/README.md) | 23 | Deterministic Skate canvases (watershed, Twilight Almanac, studio triptych, Vantage harness console) |
| [`blaze/`](blaze/) | 2 | Blaze log bridges for visual surface state |
| [`touch/`](touch/) | 2 | Bounded touch gesture state machines |
| [`README.md`](README.md) | 1 | This room home page |

## Standing Witnesses

- `bion open_image_family` -- proves the Open Image codec family under
  `modules/brushstroke/image/`.
- `bion canopy_watershed_canvas` -- proves the deterministic Canopy
  watershed Skate canvas.
- `bion twilight_almanac_art` -- proves the deterministic Twilight Almanac
  art surface.
- `bion studio_triptych_canvas` -- proves the three-panel studio triptych
  Skate canvas.
- `bion vantage_harness_console` -- proves the Vantage harness console
  visual layout.

---

*Every pixel rests in a bounded grid you own and verify from end to end.*
