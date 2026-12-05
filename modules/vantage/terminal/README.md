# Vantage Terminal -- A Calm Text Posture for Piers and Validators

**Language:** EN
**Stamp:** `20261205.125725` (EST)
**Voice:** Kyri / Reya / Ace (Teacher)
**Style:** Gauge + Teacher + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- the cell grid, all five panels `Wheel`,
`Gates`, `Ledgers`, `Seed`, and `Peers`, their SHA3-256 golden digests, and
the unified `--once` steward `terminal_steward.rye` are `checkable` on metal
today; interactive key loop and Glow panel twins are `vision`)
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
   with a Rye twin. All five panels (`Wheel`, `Gates`, `Ledgers`, `Seed`, and
   `Peers`) stand in Rye today with SHA3-256 golden digests; the Glow twins
   wait.
3. **Steward** -- a thin Rye shell ([`terminal_steward.rye`](terminal_steward.rye))
   that composes all five verified panels on one reused `cells.Grid`, renders
   calm ANSI frames via `--once` and `--panel all|wheel|gates|ledgers|seed|peers`,
   folds a deterministic composite SHA3-256 digest, and refuses unknown panels
   or narrow widths by name. *Stands today.*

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
- [`terminal_gates.rye`](terminal_gates.rye) &
  [`gates-golden.kyri`](gates-golden.kyri) -- the Gates panel (`16` by `60`,
  with `--once` ANSI rendering and `4` named refusals: `HubCountZero`,
  `DiskBelowFloor`, `FieldTooLong`, `GridTooSmall`).
- [`terminal_ledgers.rye`](terminal_ledgers.rye) &
  [`ledgers-golden.kyri`](ledgers-golden.kyri) -- the Ledgers panel (`16` by
  `60`, with `--once` ANSI rendering for the unified 6-token Mycelium ring
  `NALA`, `WOOD`, `WOV`, `AEGE`, `DAR`, `ORE`, retired `murr`/`MUR`/`MALA`
  alias line, `3` paired bridges, and `5` named refusals: `ConservationDrift`,
  `BridgeImbalance`, `BadGalaxyCount`, `SymbolTooLong`, `GridTooSmall`).
- [`terminal_seed.rye`](terminal_seed.rye) &
  [`seed-golden.kyri`](seed-golden.kyri) -- the Seed Cache panel (`16` by `60`,
  with `--once` ANSI rendering for Fusion incremental seed closure, parentless
  head, `MANIFEST_COVER_OK`, `IDENT_CLEAN`, `NO_PERSONAL`, and `4` named
  refusals: `WallNotClean`, `ParentsNonZero`, `FieldTooLong`, `GridTooSmall`).
- [`terminal_peers.rye`](terminal_peers.rye) &
  [`peers-golden.kyri`](peers-golden.kyri) -- the Peers panel (`16` by `60`,
  with `--once` ANSI rendering for the 5-pier Comlink constellation, quorum,
  ring seats, latency bounds, and `5` named refusals: `QuorumLost`,
  `LatencyOutOfBounds`, `HeightZeroOnline`, `NameTooLong`, `GridTooSmall`).

- [`terminal_steward.rye`](terminal_steward.rye) -- the unified calm SSH
  steward composing all five panels on one reused `cells.Grid` under `show`
  and `--once` (`--panel all|wheel|gates|ledgers|seed|peers`, `--width N`),
  proven by registered spindle `vantage_terminal_steward`
  (`tools/vantage/terminal_steward_witness.rish`, composite SHA3-256
  `c40cd34e...`, `3` named refusals: `UnknownPanel`, `WidthTooSmall`,
  `MissingPanelArg`).

The registered spindle `tools/vantage/terminal_cells_witness.rish` builds the cell
grid and all five panels (`Wheel`, `Gates`, `Ledgers`, `Seed`, and `Peers`),
runs every selftest, holds every frame to its golden digest, confirms each
digest with a second hash (the tree's own Keccak in
`modules/crypto/sha3_digest.rye`), and plants twenty-five faults in a pen,
reading each refusal by name.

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

Build with `tools/fixtures/r/rye_build.sh` (the spindle shows how), then run:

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

All five calm ASCII panels (`Wheel`, `Gates`, `Ledgers`, `Seed`, and `Peers`)
and the unified `--once` steward (`terminal_steward.rye`) now stand proven on
metal; the Glow panel twins with a bijection witness and interactive key loop
come next. The plan page lists each card with its gate.

---

*May the pier greet its steward with a calm page, and may the ledgers beneath it
read true at a glance.*
