# Vortex (`modules/vortex/`) -- Five-Rank Sky Ecological Civic Engine

**Language:** EN
**Stamp:** `20261205.220001` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight)
**Style:** `0.0%` prose negation (`radiant_zero_neg_check`), pure 7-bit ASCII,
`<= 80` columns
**Status:** Living (`Room: checkable` -- Ring 3 room, walled to `80` columns,
verified on Oregon metal by four live registry bions across the complete
Five-Rank Sky `375 -> 1,875 -> 9,375`)
**Parent:** [`../README.md`](../README.md)

---

## Purpose & Ring Discipline

`modules/vortex/` sits at **Ring 3** alongside `modules/skislope/` and reaches
strictly downward to Ring 0 (`tally_region.rye -> ../tally/region.rye`, zero
climbs under `bion ring_census`). Every engine compiles cleanly under pure
TAME with zero `-lc`, deterministic `8`-core Oregon thread execution, and
byte-identical `serial == parallel` Ed25519 + SHA3-256 receipts.

---

## Core Invariants Across All Five Sky Ranks

- **Bounded Ring-0 Tally Clay:** Each scale reserves one fixed Ring-0 Tally
  `Region` (`65536 B` for `375` watersheds, `131072 B` for `375` tri-engine,
  `262144 B` for Rank-4 `1,875` planets, and `1048576 B` `1 MiB` for Rank-5
  `9,375` moons) conserving `used() + remaining() == capacity()`.
- **Water Mass Conservation:** Every micro-watershed splits incoming rainfall
  strictly into infiltration (`rain_retained_mm`) plus runoff (`runoff_mm`),
  holding `retained + runoff == rainfall` and `inf + runoff_permille == 1000`.
- **Six-Token & Civic Conservation (`drift == 0`):** Every transfer and basin
  stewardship dividend holds `treasury + disbursed == genesis` across all six
  Mycelium tokens (`NALA`, `WOOD`, `WOV`, `AEGE`, `DAR`, `ORE`).
- **8-Core Order Independence & Signed Receipt:** Parallel `8`-lane Oregon runs
  match the `1`-thread serial SHA3-256 root byte-for-byte and verify an Ed25519
  signature inside every witness.

---

## Four Live Registry Bions (`375 -> 1,875 -> 9,375`)

1. **`bion vortex_375_watershed`** (`watershed_375_sim.rye`,
   `tools/vortex/vortex_375_watershed_witness.rish`) -- `375` micro-watersheds
   inside `64 KiB` (`65536 B`) Tally clay: `455,908 mm` retained over `12`
   seasons, `13,500,000` `WOOD`/`DAR`/`NALA` conserved (`drift=0`), `8 + 3`
   named refusals.
2. **`bion vortex_375_constellation`** (`constellation_375_benchmark.rye`,
   `tools/vortex/vortex_375_constellation_witness.rish`) -- `375` tri-engine
   inside `128 KiB` (`131072 B`) Tally clay uniting SkiSlope `22.5M`
   (`tok_drift=0`), Vortex `357,900 mm` hydrology, and Linengrow/Dimeroll
   `150M` (`civic_drift=0`), `quorum=375/375`, `sha3=8a7c18d24a2c7abf`, `6 + 3`
   refusals.
3. **`bion vortex_1875_scale`** (`rank4_1875_scale_soak.rye`,
   `tools/vortex/vortex_1875_scale_witness.rish`) -- Rank-4 `1,875` planets
   (`15 x 125`) inside `256 KiB` (`262144 B`) Tally clay: `300k` transfers,
   `112,500,000` six-token units (`tok_drift=0`), `1,184,987 mm` retained,
   `quorum=1875/1875`, `sha3=2bbbd3215cb7434e`, `6 + 3` refusals.
4. **`bion vortex_9375_full_sky`** (`rank5_9375_full_sky_soak.rye`,
   `tools/vortex/vortex_9375_full_sky_witness.rish`) -- Rank-5 `9,375` moons
   (`15 x 625`, complete Five-Rank Sky!) inside `1 MiB` (`1048576 B`) Tally
   clay: `900k` transfers, `562,500,000` six-token units (`tok_drift=0`),
   `5,928,461 mm` retained, `quorum=9375/9375`, `sha3=bbd97fc0eefc7941`,
   `6 + 3` refusals.

### Running Any Bion Directly

Run each witness from repo root with `languages/rishi/bin/rishi run`:

- `tools/vortex/vortex_375_watershed_witness.rish`
- `tools/vortex/vortex_375_constellation_witness.rish`
- `tools/vortex/vortex_1875_scale_witness.rish`
- `tools/vortex/vortex_9375_full_sky_witness.rish`

### Clean-Room Ecological Gratitude

The name **Vortex** and our reverence for shaded, living watersheds honor
Austrian forester and river observer
**[Viktor Schauberger](../../gratitude/viktor-schauberger.md)** alongside our
[hydrology and biotic forest teachers](../../gratitude/hydrology-and-biotic-forest-teachers.md),
while every calculation inside `modules/vortex/` runs on transparent,
machine-verified integer conservation laws.

---

*May every drop of rain find living soil, and may every watershed dividend stay
strictly conserved across all nine thousand three hundred seventy-five moons.*
