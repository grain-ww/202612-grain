# `008` -- Grain Surfaces: `Vantage`, `Carry`, Terminal, & `Terrarium`

**Nav:** [<- Previous: `007` Civic Glasswall & Power-User Guide](007-civic-glasswall-husk-tablecloth-and-puddle.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `009` Resonance Station DAW ->](009-resonance-station-daw.md)

**Language:** EN
**Stamp:** `20261205.121223` (EST)
**Voice:** Teacher Reya / Ace / Kyri
**Style:** Teacher + Radiant + Twilight (`0.0%` prose negation, pure 7-bit
ASCII, public-seed-safe)
**Status:** Living (`Room: mixed` -- `Vantage` Terminal Wheel + Gates panels
and `Terrarium` bare-metal `tally_garden` / `aurora_console` QEMU wakes are
`checkable` on metal today; mobile/RLCD host hardware shells remain `vision`
as thin display glass)
**Related:** [`001` Living Garden](001-glow-rye-riscv-and-the-living-garden.md)
| [`009` Resonance DAW](009-resonance-station-daw.md) |
[`../architecture/realidream-agentic-weave.md`](../architecture/realidream-agentic-weave.md)
| [`../../terrarium/README.md`](../../terrarium/README.md)

---

## In This Guide

- [1. One Brain (`Vantage`), Many Honest Surfaces](#1-one-brain-vantage-many-honest-surfaces)
- [2. Navigating the Six Vantage Rooms](#2-navigating-the-six-vantage-rooms)
- [3. Vantage Terminal on Live Metal (`--once`)](#3-vantage-terminal-on-live-metal---once)
- [4. Touch, Stylus, & Keyboard Controls](#4-touch-stylus--keyboard-controls)
- [Kirtan](#kirtan)

---

## 1. One Brain (`Vantage`), Many Honest Surfaces

In Grain, **100% of application logic** lives once inside
[`../../modules/vantage/`](../../modules/vantage/terminal/README.md)
(`carry.rye`, `vantage_app.rye`, `bloom.rye`, `dimeroll.rye`,
`surf_social_grid.rye`, and `terminal/`). Every visual shell stays thin display
glass forwarding pointer, key, or stylus events into `Vantage` and painting
the returned bounded frame:

| Posture | Target Surface | Layout | Host Shell |
|---|---|---|---|
| **Station** (`>= 960dp`) | Blazepod + RLCD / macOS | Three-column desk | [`../../terrarium/app/`](../../terrarium/README.md) (Swift) |
| **Carry Tablet** (`600..959dp`) | 60Hz reflective RLCD carry tablet | Split-pane + EMR stylus ink | [`../../terrarium/carry-tablet/`](../../terrarium/README.md) (Kotlin JNI) |
| **Carry Mobile** (`< 600dp`) | Pocket Blazepod | Single-thumb bottom deck | `vantage_app.wasm` / RLCD |
| **Vantage Terminal** (SSH / `tmux`) | Any ANSI terminal (`80x24`+) | Live Wheel & Gates cell grid | `modules/vantage/terminal/vantage_terminal.rye` |

---

## 2. Navigating the Six Vantage Rooms

1. **Bloom (Tab 0):** Browse all 7 learning galaxies (`Curriculum`, `Guides`,
   `Ecology`, `Lineage`, `Essays`, `Terrarium Lessons`, `Demos`) plus the
   four-year *Shastra* spiral.
2. **Dimeroll (Tab 1):** Inspect `Dashboard`, `Transactions`, `Inventory`,
   `Cash Flow`, `Ledger`, `Seal`, and `Price` with `sum(nets) == 0` conserved
   in plain daylight.
3. **Resonance (Tab 2):** Trigger 48 kHz lock-free `Dawn Tanpura`,
   `Tiruppavai Bell`, and hardware-gated `Glasswall` voice notes (walk
   [`009` Resonance Station DAW](009-resonance-station-daw.md) next).
4. **Scribe (Tab 3):** Author col-57 `Glow` code and `Gopala-champu`
   prose+verse articles.
5. **Blaze (Tab 4):** Inspect append-only SHA3 weaves, `ConflictBead` merges,
   and 3-tier `Harness` review gates.
6. **Surf (Tab 5):** Read calm, chronological peer posts rendered in a 40x8
   `FrameGrid` with zero infinite-scroll feeds or ad SDKs.

---

## 3. Vantage Terminal on Live Metal (`--once`)

When working over SSH or `tmux` on a headless NixOS pier, `Vantage Terminal`
renders the live **Calfive Wheel** and **Gates** panels directly onto a
deterministic cell grid verified by Keccak golden digests
(`tools/vantage/terminal_cells_witness.rish`):

```sh
languages/rishi/bin/rishi run tools/vantage/terminal_cells_witness.rish
```

Every `Terrarium` bare-metal stage beneath the glass wakes through one shared
QEMU runner (`tools/aurora/aurora_run.rish`) at both 32 and 64 bits:

```sh
languages/rishi/bin/rishi run tools/terrarium/terrarium_fail_word_witness.rish
languages/rishi/bin/rishi run tools/terrarium/terrarium_aurora_console_witness.rish
```

---

## 4. Touch, Stylus, & Keyboard Controls

- **Tap top 64px header bar** or **Cmd+1..6**: jump straight to any room.
- **Horizontal finger swipe**: step smoothly to the next or previous room
  (contacts wider than `28 px` trigger automatic palm rejection).
- **Two-finger pinch**: scale monospace reading size cleanly between `12 pt`
  and `32 pt`.
- **EMR stylus (reflective RLCD tablet)**: capture 4096-level pressure margin
  ink directly beside your text.

---

**Nav:** [<- Previous: `007` Civic Glasswall & Power-User Guide](007-civic-glasswall-husk-tablecloth-and-puddle.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `009` Resonance Station DAW ->](009-resonance-station-daw.md)

## Kirtan

One Vantage mind paints glass of every size,
From pocket RLCD to terminal cell grid;
Each frame holds true beneath the waking skies,
Where zero trackers hide what eyes are bid.
