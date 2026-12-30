# `011` -- Bions on Metal: Registry, Laps, Receipts, and Confirmations

**Nav:** [<- Previous: `010` Walking One Lane Lease](010-walking-one-lane-lease-on-metal.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Continue to Operations ->](../operations/README.md)

**Language:** EN
**Stamp:** `20261214.145000` (EST) -- reimagined for **Bions & Confirmations**
with gratitude to [Wilhelm Reich](../../gratitude/wilhelm-reich.md) and
[Alexander Grothendieck](../../gratitude/alexander-grothendieck.md)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight)
**Style:** Teacher + Radiant + Twilight (`0.0%` prose negation, pure 7-bit
ASCII, `<= 80` cols, public-seed-safe)
**Status:** Living (`Room: checkable` -- every count, file path, record field,
and command on this page runs live against `tools/witness/registry.kyri`,
`tools/witness_all.rish`, `tools/witness/seconds.kyri`, and
`modules/fusion/lap_groups.kyri`)
**Related:** [`002` The First Hour](002-the-first-hour.md) |
[`004` Calfive Rhythm](004-the-third-hour-calfive-rhythm-and-movement.md) |
[`010` Walking One Lane Lease](010-walking-one-lane-lease-on-metal.md) |
[`tools/witness/README.md`](../../tools/witness/README.md) |
[`reading-the-build-census.md`](../operations/reading-the-build-census.md) |
[`tame-and-civic-ring-audit.md`](../architecture/tame-and-civic-ring-audit.md)

---

## In This Guide

- [1. What a Bion Is (In One Living Image)](#1-what-a-bion-is-in-one-living-image)
- [2. Bions, Witnesses, and Confirmations: Grothendieck's House of Rooms](#2-bions-witnesses-and-confirmations-grothendiecks-house-of-rooms)
- [3. The Three Living Ledgers Behind Every Lap](#3-the-three-living-ledgers-behind-every-lap)
- [4. The Four Kinds of Bion](#4-the-four-kinds-of-bion)
- [5. Build Receipts, Zero-Libc Parity, and 4-Lane Laps](#5-build-receipts-zero-libc-parity-and-4-lane-laps)
- [6. Anatomy of an 8-Core `375` Mula Bion](#6-anatomy-of-an-8-core-375-mula-bion)
- [7. Zero-Vendor Cold Seed (`84` Flagship Bions)](#7-zero-vendor-cold-seed-84-flagship-bions)
- [8. Hands-On: Inspect and Run Bions on Metal](#8-hands-on-inspect-and-run-bions-on-metal)
- [9. Six Steps to Author and Register a New Bion](#9-six-steps-to-author-and-register-a-new-bion)
- [Kirtan](#kirtan)

---

## 1. What a Bion Is (In One Living Image)

Pause at a sunlit microscope bench for a moment. With gratitude to
**[Wilhelm Reich (1897-1957)](../../gratitude/wilhelm-reich.md)** (*Die
Bione*, 1938), a **bion** is a small, luminous, self-contained, pulsating
vesicle standing right at the threshold where quiet mineral matter awakens into
coherent living form. Its membrane is clear, its energy is bounded, and its
pulse is directly observable right on the glass.

In Grain, a **bion** plays that exact role for bare-metal software.

Every program, compiler pass, ledger law, bare-metal QEMU wake, and terminal
panel enters our living organism through a registered **bion**: one named,
self-contained station that builds real zero-`-lc` code, executes it on real
silicon, checks its positive welcome paths, proves planted faults read `RED` by
exact error name, and seals an Ed25519 receipt. Grain speaks one coherent
living-systems vocabulary -- **Bions**, **Myofascia**, **Mycelium**, **Garden**,
**Sprig**, **Linengrow**, **Glow**, and **Rye** -- recorded in
[`spindle-to-bion-molt-breach-debride.md`](../architecture/spindle-to-bion-molt-breach-debride.md).

---

## 2. Bions, Witnesses, and Confirmations: Grothendieck's House of Rooms

With gratitude to
**[Alexander Grothendieck (1928-2014)](../../gratitude/alexander-grothendieck.md)**
-- who taught us to build a calm house of clear rooms and step back to see the
whole forest through the trees -- Grain uses the relaxed, humble, accurate word
**confirmation** (plural **confirmations**) rather than mathematical *proof*
for every check a witness executes on real silicon. Formal theorem provers own
universal mathematical proofs; a bare-metal bion delivers repeatable,
Ed25519-signed empirical **confirmations** right on your desk.

When a full lap finishes on Oregon metal, the closing line prints two clear
numbers:

```text
GREEN: witness_all -- 646 bions & 822 confirmations on metal!
```

Each number names one clear room in the house:

| Term | Plain Meaning | How You Measure It Live |
|---|---|---|
| **Bion** | One named station in [`registry.kyri`](../../tools/witness/registry.kyri) (a program or Rishi script plus all of its runs) | `grep -c '^bion ' tools/witness/registry.kyri` (`646`) |
| **Confirmation** | One checked execution step inside [`witness_all.rish`](../../tools/witness_all.rish) (a single bion may drive several confirmations) | Checked row-for-row by [`registry_parity_witness.rish`](../../tools/witness/registry_parity_witness.rish) (`822`) |

Think of a **bion** as one luminous computational vesicle on the bench and a
**confirmation** as one stamped observation verified at its membrane. One
`build-run` bion may build a zero-`-lc` binary once and run it across three
subcommands (`selftest`, `trace`, and a refusal flag), contributing `1` bion
and `4` confirmations. Standing back from individual bions to read `registry.kyri`
whole lets any steward see the forest through the trees at a single glance.

---

## 3. The Three Living Ledgers Behind Every Lap

Grain keeps three plain-ASCII ledgers locked together by mechanical witnesses so
documentation, execution, and wall-clock timing stay in exact agreement:

1. **Data ledger -- [`tools/witness/registry.kyri`](../../tools/witness/registry.kyri):**
   One Kyri stanza per bion in exact runner order. Each stanza starts with
   `bion <name>` and carries key-value lines (`kind`, `source`, `bin`,
   `build`, `flag`, `run`, `arg`) down to the next blank line. A leading `+`
   line appends cleanly to the line above it so long paths wrap cleanly inside
   `80` columns.
2. **Executable lap -- [`tools/witness_all.rish`](../../tools/witness_all.rish):**
   The hand-ordered Rishi script executed by `grain-ww witness-all`. Every edit
   that adds a bion updates both `registry.kyri` and `witness_all.rish` in
   the same commit; [`modules/fusion/witness_registry.rye`](../../modules/fusion/witness_registry.rye)
   parses both files with two separate parsers and halts `RED` if a single name,
   flag, argument, or closing count drifts apart.
3. **Timing ledger -- [`tools/witness/seconds.kyri`](../../tools/witness/seconds.kyri):**
   Records measured wall-clock milliseconds for every single bion (`450`
   rows: `1,541.64 s` cumulative metal sum, `413.32 s` across `4` parallel
   lanes). [`modules/fusion/witness_seconds.rye`](../../modules/fusion/witness_seconds.rye)
   verifies 1-to-1 coverage against `registry.kyri`, checks the Top 5 slowest
   table inside [`tools/witness/README.md`](../../tools/witness/README.md), and
   proves the SHA3-256 input-receipt skip law (`receipt-emit` / `receipt-plan`).

Alongside those three ledgers,
[`modules/fusion/witness_census.kyri`](../../modules/fusion/witness_census.kyri)
counts every Rye program (`pub fn main`) across all `33` rooms of the
repository (`1,718` tracked programs, **`753` proven live**, and **`25/33`
rooms sealed at `100%` live** including `modules/caravan` `121/121`,
`modules/crypto` `97/97`, `modules/fusion` `51/51`, `modules/blaze` `44/44`,
`modules/market` `32/32`, `modules/tally` `17/17`, and `terrarium` `11/11`).

---

## 4. The Four Kinds of Bion

Every record in `tools/witness/registry.kyri` declares one of four `kind`
values. On live metal (`450` registered bions), the roster breaks down cleanly:

| Kind | Live Count | What It Runs | Example Stanza |
|---|---:|---|---|
| `rishi` | `308` | Runs one `.rish` witness script via `languages/rishi/bin/rishi run` | `bion roster_375_mula` |
| `build-run` | `140` | Compiles one `.rye` program via `rye_build.sh` and runs it one or more times | `bion puddle_cli_session` |
| `run` | `1` | Runs a binary already built by an earlier bion | shared-binary step |
| `cmd` | `1` | Runs a top-level command directly (`grain-ww`) | CLI self-check |

Here is a real `build-run` stanza beside a real `rishi` stanza straight from
[`tools/witness/registry.kyri`](../../tools/witness/registry.kyri):

```text
bion puddle_cli_session
kind build-run
source modules/pond/puddle/puddle_cli_session.rye
bin puddle_cli_session
build puddle_cli_session build
run puddle_ex
arg selftest

bion roster_375_mula
kind rishi
source tools/caravan/roster_375_mula_witness.rish
run roster_375_mula
```

Notice how legible both records stay: a newcomer or an automated tool reads the
exact source file, build flags, and execution target in four to seven lines of
plain ASCII.

---

## 5. Build Receipts, Zero-Libc Parity, and 4-Lane Laps

Three quiet engineering invariants keep `450` bions fast, clean, and
reproducible across repeated laps:

1. **Zero default `-lc` (`flag -lc` explicit parity):**
   [`tools/fixtures/r/rye_build.sh`](../../tools/fixtures/r/rye_build.sh)
   compiles pure freestanding-style Rye binaries cleanly by default. Only **`8`**
   bions across all `450` declare `flag -lc`, and `registry_parity_witness`
   enforces that every `-lc` flag in `witness_all.rish` matches `registry.kyri`
   row for row.
2. **Atomic `.ryekey` build receipts (`10x` warm speedup):**
   Each compiled binary in `tools/.build/` sits beside a tiny `.ryekey` file
   holding the SHA3-256 fingerprint of its compiler, source, imports, and flags.
   When inputs stay identical, `rye_build.sh` hits the receipt in milliseconds
   (`2,501 ms` cold -> `250 ms` warm across a `6`-build control bench). Heavy
   compute or cryptographic programs can also pass `-OReleaseSafe`, which caches
   cleanly in `.ryekey` and runs up to `27x` faster.
3. **Safe-group 4-lane parallelism (`modules/fusion/lap_groups.kyri`):**
   [`modules/fusion/lap_groups.kyri`](../../modules/fusion/lap_groups.kyri)
   splits the registry into a **serial group** (opening gates, `6` fixed-port
   localhost delivery bions on ports `38478..38491`, shared `seed_cache`
   bions, `_census` suffix gates, and shared-binary Vantage/Husk bions)
   and **four disjoint parallel lanes** (`lanes 4`) for independent bions.
   `bion lap_groups` verifies exact parity between serial and 4-lane runs.

---

## 6. Anatomy of an 8-Core `375` Mula Bion

Starting in Quest 16, Grain pairs our `8`-vCPU Oregon pier with our **375**
Calfive topology (`15` signs x `25` sky cells = `375` lanes) inside Ring-down
walled soak bions such as Milestone `#450`
[`modules/caravan/roster_375_mula_soak.rye`](../../modules/caravan/roster_375_mula_soak.rye)
+ [`tools/caravan/roster_375_mula_witness.rish`](../../tools/caravan/roster_375_mula_witness.rish).

Every `375` Mula bion upholds six concrete invariants on metal:

1. **Ring-down discipline (zero climbs):** A Ring `1..4` module imports downward
   to Ring `0` (`tally_region.rye -> ../tally/region.rye`) and packs all `15`
   desks plus `375` lane states inside one fixed-capacity `131,072 B` Tally
   `Region` (`16,560 / 131,072 B` used, zero heap surprises).
2. **True 8-core parallelism with deterministic receipts:** Eight OS threads
   process disjoint slices (`0..2`, `2..4`, ..., `14..15`) across `8` and `16`
   rounds (`6,000` operations), then prove `parallel_fwd == parallel_rev ==
   serial_fwd` bit-for-bit on the final SHA3-256 + Ed25519 root.
3. **Exact conservation (`drift=0`):** Pool and reserve balances conserve exact
   total supply (`78,750,000`, `drift=0`) and full `quorum=375/375`.
4. **Live guard & named refusals (`8 + 3`):** Periodic malformed operations fire
   live inside the soak (`1,200` guard refusals at `16` rounds), plus `8` unit
   refusals and `3` CLI refusals (`--rounds 0`, `--rounds 999`, `--rounds bad`)
   each print their exact named error.
5. **Isolated scratch pen:** When a witness also sweeps companion room programs
   (as `#450` proved the final `22` Caravan programs to seal `modules/caravan`
   at `121/121` = `100%` live), it creates a clean pen under `tools/.build/`,
   symlinks read-only fixtures, executes inside the pen, and deletes the pen on
   exit so the tracked module tree stays spotless.
6. **Clean 80-column ASCII:** Both the `.rye` soak and `.rish` witness stay
   strictly within `80` columns and pure 7-bit ASCII.

---

## 7. Zero-Vendor Cold Seed (`84` Flagship Bions)

Rank `#1` in [`tools/witness/seconds.kyri`](../../tools/witness/seconds.kyri) is
[`tools/fusion/cold_seed_bootstrap_witness.rish`](../../tools/fusion/cold_seed_bootstrap_witness.rish)
(`101.46 s`, `101,455 ms`).

Why does that bion hold the top slot with pride? Because it extracts our
public scrubbed `seed_cache` into a fresh empty directory containing **zero
`vendor/` files**, compiles `rye` and `rishi` from the seed alone, and runs
**`84` flagship bions** end-to-end inside that cold pen. Whenever a builder
wonders whether our public seed truly stands on its own feet, `cold_seed_bootstrap`
answers with live metal confirmation.

---

## 8. Hands-On: Inspect and Run Bions on Metal

Open a terminal at the repository root and try these four safe, read-only or
self-contained commands right now:

```sh
# 1. Count every registered bion and inspect the breakdown by kind
grep -c '^bion ' tools/witness/registry.kyri
grep '^kind ' tools/witness/registry.kyri | sort | uniq -c

# 2. Confirm registry <-> witness_all.rish parity (646 bions & 822 confirmations)
languages/rishi/bin/rishi run tools/witness/registry_parity_witness.rish

# 3. Confirm 1-to-1 wall-clock timing & SHA3-256 skip receipts
languages/rishi/bin/rishi run tools/witness/witness_seconds_witness.rish

# 4. Run Milestone Bion #450 (8-core 375 soak + 22 Caravan confirmations)
languages/rishi/bin/rishi run tools/caravan/roster_375_mula_witness.rish
```

Every command prints a plain-English `GREEN:` summary line and exits `0` when
all assertions and planted refusals hold.

---

## 9. Six Steps to Author and Register a New Bion

Ready to spin your own verified thread into the weave? Follow these six crisp
steps in order:

1. **Write the bounded module (`.rye`, `<= 80` cols, pure 7-bit ASCII):**
   Keep Ring dependencies pointing downward (`ring_census_witness`), hold
   explicit invariants, and prove named refusals on planted faults.
2. **Write the Rishi witness (`tools/<room>/<name>_witness.rish`):**
   Build with `sh tools/fixtures/r/rye_build.sh`, assert exact welcome strings,
   assert repeatability (`run1 == run2`), assert CLI/unit refusals exit `1` with
   their exact error names, and clean up any pen under `tools/.build/`.
3. **Run and time the witness twice on metal:**
   First cold (builds `.ryekey` receipts), then warm (`WARM_MS`) so your timing
   entry reflects real repeatable execution.
4. **Register atomically in all three ledgers:**
   Append your `bion <name>` stanza to `tools/witness/registry.kyri`, append
   the matching invocation and updated closing counts to `tools/witness_all.rish`,
   and append `sec <name> <warm_ms> rishi` (updating `bions`, `total_ms`, and
   `wall_ms`) in `tools/witness/seconds.kyri`.
5. **Update coverage if new programs went live:**
   Lower the room's `unrun` ceiling and raise its `programs` count in
   `modules/fusion/witness_census.kyri` (the unrun ceiling only falls!).
6. **Stage new files and prove the standing gates `GREEN`:**
   Run `registry_parity_witness`, `witness_seconds_witness`,
   `witness_census_witness`, `build_census_witness`, `ring_census_witness`,
   `spindle_census_witness`, `red_census_witness`, `rung_census_witness`,
   `sprig_census_witness`, `garden_census_witness`, `link_census_witness`,
   `code_ascii_census_witness`, and `grain-ww stamp-ratchet`, then GPG-sign your
   commit (`git commit -S`).

---

**Nav:** [<- Previous: `010` Walking One Lane Lease](010-walking-one-lane-lease-on-metal.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Continue to Operations ->](../operations/README.md)

## Kirtan

Each luminous bion pulses calm inside its well-lit room,
And humble confirmations ring across our bare-metal loom;
We see the whole green forest clear through every standing tree,
So every promise checked on stone stays honest, warm, and free.
