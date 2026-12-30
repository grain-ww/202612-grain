# Tally Region, Named Gardens, and Bounded Memory Accounting

**Language:** EN
**Stamp:** `20261206.010609` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`Room: checkable` -- `modules/tally/region.rye`,
`modules/tally/gardens.rye`, `modules/tally/seed.rye`,
`modules/tally/tally_375_garden_soak.rye`,
`modules/tally/region_originals_comparator.rye`,
`terrarium/src/tally_garden.rye`, and `modules/caravan/{bounded,chain,twin}`
all stand proven live on metal across `bion tally_375_garden` (Proof #500!),
`bion tally_marks`, `bion tally_originals_leg`, `bion
tally_vn_wal_replay`, and `bion terrarium_fail_word`; kernel-enforced
physical page placement in Caravan `address_space.rye` stays vision until its
witness lands)
**Shelf:** memory and facts

---

## What It Is

**Tally** is Grain's Ring-0 home of bounded memory. Every allocation carves
disjoint bytes from one fixed backing buffer (`Region`), advancing a `u32`
cursor forward and refusing `error.OutOfBounds` by name at the edge, then
clearing whole in one constant-time step. Higher layers compose `Region` into
named `Gardens` (`modules/tally/gardens.rye`), per-dependent supervision
allowances (`modules/caravan/allowances.rye`), and page-rounded address-space
plans (`modules/caravan/address_space.rye`).

This living page perpetuates Tally's `20260825..20260827` region-fold lineage
alongside three elder `memory and facts` design studies from
`active-designing/` (`20260909-084736`, `20261001-122725`, and
`20261128-185916`) as the first living page on the `memory and facts` shelf.

---

## 1. One Bounded Region (`modules/tally/region.rye`)

On `20260825.010500`, three Caravan modules (`bounded.rye`, `chain.rye`, and
`twin.rye`) held identical copies of the bump region; on `20260827.031249`,
they joined `modules/tally/seed.rye` and `modules/tally/gardens.rye` into one
single-stranded Ring-0 body at `modules/tally/region.rye` (revived at Cancer
874 behind walk-back nib `7000bf80`, with `modules/caravan/region.rye` linked
directly to `../tally/region.rye`).

Three invariants govern every `Region`:

1. **Positive opening bound:** `Region.init(buf)` asserts `buf.len > 0` and
   `divide(n)` asserts `n > 0`; `bion tally_marks` runs both refuse modes
   (`refuse-init-empty` and `refuse-divide-zero`) and verifies each trips its
   assertion directly.
2. **Exact conservation:** `capacity()`, `used()`, and `remaining()` hold
   `used() + remaining() == capacity()` at every step, and `divide(n)` carves
   a disjoint child region whose bytes stay strictly outside subsequent parent
   allocations.
3. **Zero-dependency symlink hygiene:** `region.rye` imports only `std` (the
   same rule held by `languages/rye/src/copy.rye`), so every room symlinking
   into `modules/tally/` adds zero transitive symlink sprawl and keeps
   `bion ring_census` sealed at `0` climbs across all `34` rooms.

---

## 2. Named Gardens, Caravan Allowances, and Page Extents

- **Named gardens (`modules/tally/gardens.rye`):** Holds up to `8` named
  `Region` entries (`max_name_len = 32`), refusing `NameEmpty`,
  `NameTooLong`, `Full`, and `DuplicateName` ahead of mutation, while
  `divisions_test.rye` and `total_capacity_test.rye` prove whole-garden
  conservation across divisions and `clear_all()`.
- **Glow Ring-0 bijection (`modules/tally/region_originals_comparator.rye`):**
  Proves all `12` vectors of `modules/tally/glow/gate-tally-garden-bump.glow`
  against live `Region` allocations (`bion tally_originals_leg`).
- **Caravan domain bounds (`modules/caravan/allowances.rye` &
  `address_space.rye`):** Compares Caravan's `4` live domain bounds (`32`
  cspace slots, `32` capabilities, `16` channels, `48`-byte names) directly
  against seL4 Microkit's verified ceilings (`64`, `128`, `62`, `64`) and
  bridges byte-sized declarations to page-aligned placements via `page_extent`.

---

## 3. Retained Budgets, Compacting Snapshots, and Five Data Shapes

Distilling the three perpetuated `memory and facts` design studies:

- **Retained-answer budgets (`20260909-084736`):** A reply kept by a caller
  outlives the scratch garden of its request. Admission accounting counts
  both per-request scratch bytes and retained-reply capacity separately so
  scratch reuse stays deterministic while kept answers hold their own cap.
- **Bounded snapshot history (`20261001-122725`):** A snapshot that retains
  unbounded historical deltas grows past fixed RAM ceilings. Snapshots pair
  monotonic revision counters with explicit compaction floors and bounded
  WAL replay (`bion tally_vn_wal_replay`).
- **Five canonical data shapes (`20261128-185916`):** Grain separates storage
  into five crisp bounded structures -- **Tally** (static bump regions and
  named gardens), **Blaze** (content-addressed SHA3-256 blobs and weaves),
  **Tablecloth** (relational FK + KV snapshots), **Canopy** (bounded ordered
  treap maps), and **Chipring** (fixed-capacity lock-free ring buffers) --
  each owning one clear invariant and one bounded memory cap.

---

## 4. Standing Witnesses on Oregon Metal

- `tools/aurora-tally/tally_375_garden_witness.rish` (Ring-0 `8`-core
  `375`-garden `Region` conservation soak, Proof `#500`!)
- `tools/aurora-tally/tally_marks_witness.rish` (`15` Tally & spine-linked
  programs plus `4` intentional assertion refusals)
- `tools/aurora-tally/tally_originals_leg_witness.rish` (`12` Ring-0 Glow
  bijection vectors)
- `tools/terrarium/terrarium_fail_word_witness.rish` (bare-metal RV32/RV64
  QEMU `tally_garden` wake with `0x0001_3333` fail-stop)
- `blazepod/tally_vn_wal_replay.rye` (`bion tally_vn_wal_replay`)

---

*May every byte carry a stated edge, and may every garden clear whole when
its season ends.*
