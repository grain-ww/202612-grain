# Vantage Terminal -- A Calm Text Posture for Piers and Validators

**Language:** EN
**Stamp:** `20261201.073145` (EST)
**Voice:** Kyri / Reya (Teacher)
**Style:** Gauge + Teacher + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- the cell grid, the Wheel frame, and the
golden digest of that frame are `checkable` on metal today; the other four
panels and the steward are `vision`)
**Front Doors:** [`../../../README.md`](../../../README.md) |
[`../../../LEXICON.md`](../../../LEXICON.md)

---

## What This Module Will Be

Vantage owns every screen in Grain. `Station` serves the desktop, `Carry` serves
the tablet and the phone, and the **Terminal** posture serves the machines that
run the network: the Dallas pier and the piers that will validate Mycelium
ledgers. A steward who connects over SSH meets one calm page of plain 7-bit
ASCII that answers five questions at a glance: where the Calfive wheel stands,
whether the witnesses read GREEN, whether the seed cache is current, whether the
ledgers conserve, and which peers answer.

---

## Three Layers

1. **Cells** -- a pure grid of at most 60 rows and 120 columns, with drawing
   functions and a digest that a witness can check. *Stands today.*
2. **Panels** -- pure folds from state and event to cells, written once in Glow
   with a Rye twin. The Wheel panel stands in Rye today; the Glow twin and the
   other four panels wait.
3. **Steward** -- a thin Rye shell that reads the terminal size and the keys and
   writes frames to standard output, with a `--once` mode for reproducible
   frames. *Waits.*

---

## What Stands Today

- [`terminal_cells.rye`](terminal_cells.rye) -- the grid. A cell holds one
  printable 7-bit ASCII glyph and one style index from 0 to 7. `put`, `fill`,
  and `box` clip at the right and bottom edges and report how many cells they
  wrote. Six refusals carry names (`EmptyGrid`, `GridTooLarge`,
  `StartOutOfRange`, `BadStyle`, `BadGlyph`, `BoxTooSmall`), and a refusal
  leaves every cell as it was. The digest is SHA3-256 over the canonical bytes
  of the grid: a tag, the two counts, and the glyph and style of each cell.
  The selftest holds 6 welcome and 6 refusal witnesses.
- [`terminal_wheel.rye`](terminal_wheel.rye) -- the Wheel panel. It takes the
  fields that `grain-ww movement` prints and draws a frame of 15 rows by 60
  columns: a title, five facts, and one bar for each of the five scales of the
  wheel. Three refusals carry names (`MovementZero`, `FieldTooLong`,
  `GridTooSmall`).
- [`wheel-golden.kyri`](wheel-golden.kyri) -- the golden line. The digest of
  the Wheel frame of the Cancer movement lives here once, and `check` reads it.

The registered hub `tools/vantage/terminal_cells_witness.rish` builds both
programs, runs both selftests, holds the frame to its golden line, confirms the
digest with a second hash (the tree's own Keccak in
`modules/crypto/sha3_digest.rye`), and then plants seventeen faults in a pen
and reads each by name: each of the seven laws of the grid deleted from a copy
of the source, the three refusals of the panel deleted, two lines of the frame
deleted, four faulty golden files, and an absent one.

---

## The Wheel Frame

The frame below is the output of `terminal_wheel show` for the Cancer movement
(634 movements, position 4 of 15). Each bar holds 20 cells, filled by
`position * 20 / scale`, and a scale reads full at its last movement.

```
+----------------------------------------------------------+
| WHEEL  Calfive [15 75 375 1875 9375]                     |
+----------------------------------------------------------+
| movement  634                                            |
| sign      Cancer  4/15                                   |
| quality   cardinal                                       |
| element   water                                          |
| goal      aesthetics                                     |
+----------------------------------------------------------+
| orbit     [#####...............] 4/15                    |
| quest     [#########...........] 34/75                   |
| journey   [#############.......] 259/375                 |
| section   [######..............] 634/1875                |
| chapter   [#...................] 634/9375                |
+----------------------------------------------------------+
```

---

## Try It

Build with `tools/fixtures/r/rye_build.sh` (the hub shows how), then run:

```
tools/.build/terminal_wheel show
tools/.build/terminal_wheel check modules/vantage/terminal/wheel-golden.kyri
```

`show` prints the frame and its digest, and `check` reads GREEN while the frame
holds its golden digest. A frame that drifts by one cell reads
`REFUSED DigestDiffers`.

---

## Neighbors Already in the Tree

- The terminal family in [`../../pond/apps/`](../../pond/apps/):
  `conifer_line.rye`, `conifer_history.rye`, `conifer_key.rye`,
  `conifer_prompt.rye`, `conifer_shell.rye`, `conifer_terminal.rye`, and
  `drawn_terminal.rye`.
- The harness console in
  [`../../brushstroke/skate/vantage_harness_console.rye`](../../brushstroke/skate/vantage_harness_console.rye).
- The CLI commands `grain-ww status`, `grain-ww calfive`, and
  `grain-ww conifer`.

---

## Next Cards

The Gates panel with a fixture comes next (a golden frame digest beside the
Wheel), then the `--once` steward and the `grain-ww pier` command, the Ledgers
and Peers panels, the Glow twins with a bijection witness, and the pier install
note. The plan page lists each card with its gate.

---

*May the pier greet its steward with a calm page, and may the ledgers beneath it
read true at a glance.*
