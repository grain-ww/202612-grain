# `010` -- Walking One Lane Lease on Metal (`lane-open` to `merge-seal`)

**Nav:** [<- Previous: `009` Resonance Desktop DAW](009-resonance-station-daw.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `011` Bions on Metal ->](011-bions-on-metal-registry-laps-and-confirmations.md)

**Language:** EN
**Stamp:** `20261205.174710` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight)
**Style:** Teacher + Radiant + Twilight (`0.0%` prose negation, pure 7-bit
ASCII, public-seed-safe)
**Status:** Living (`Room: checkable` -- every command, digest, state count,
and refusal on this page runs live against `modules/loop/lane_fold.rye`,
`modules/loop/lane_facts_reader.rye`, and `modules/loop/lane-facts.kyri`)
**Related:** [`005` Parallel Agents & Skills](005-the-fourth-hour-parallel-agents-and-skills.md)
| [`004` Calfive Rhythm](004-the-third-hour-calfive-rhythm-and-movement.md) |
[`../../modules/loop/README.md`](../../modules/loop/README.md) |
[`../../context/STANDFAST.md`](../../context/STANDFAST.md)

---

## In This Walkthrough

- [1. Meet the Garden Beds and the Five Facts](#1-meet-the-garden-beds-and-the-five-facts)
- [2. Build the Fold and the Kyri Reader](#2-build-the-fold-and-the-kyri-reader)
- [3. Read the Living Kyri Ledger](#3-read-the-living-kyri-ledger)
- [4. Trace Every Step and Read the First Refusal Aloud](#4-trace-every-step-and-read-the-first-refusal-aloud)
- [5. Replay in Any Order and Watch Standfast Hold the Seal](#5-replay-in-any-order-and-watch-standfast-hold-the-seal)
- [6. Run Both Metal Bions](#6-run-both-metal-bions)
- [Kirtan](#kirtan)

---

## 1. Meet the Garden Beds and the Five Facts

Picture a community orchard with two rows of seedlings (`card 0` and `card 1`)
and two neighbours who arrive at dawn with pruning shears (`lane 1` and
`lane 2`). A calm captain (`lane 0`) holds the wooden chalkboard at the gate.

When two helpers prune the same branch at once, tools clash. Grain coordinates
many hands through a tiny, bounded, pure fold called
[`modules/loop/lane_fold.rye`](../../modules/loop/lane_fold.rye). Every helper
writes plain 7-bit ASCII lines in Kyri format, and the fold keeps seven
mathematical laws over every line:

1. **Disjoint ownership:** active leases hold disjoint path prefixes (`a`
   covers `a/b`, while `c` stands clear).
2. **Conservation of cards:** `open + leased + sealed` always equals the total
   board size.
3. **Bounded tree:** depth, lane count, fan-out, cards per lane, and paths per
   lane stay inside explicit bounds.
4. **One seal writer:** only captain `lane 0` seals finished cards into a
   commit.
5. **Termination:** every lease carries an expiry tick, so forgotten claims
   return to the open pool automatically.
6. **Determinism:** the same set of facts folds to the exact same 64-bit state
   digest regardless of arrival order.
7. **Standfast:** an open `red` naming any leased path halts `merge-seal` with
   `RedOpen` until the red closes.

Every event is one of five facts:

| Fact | Writer | Plain Meaning |
|---|---|---|
| `lane-open` | helper lane | Opens a new lane under a parent lane (`0` is captain) |
| `lease-grant` | captain `0` | Assigns an open card, path set, and expiry tick to a lane |
| `lease-renew` | helper lane | Extends a live lease within `lease_ticks` |
| `result-submit` | helper lane | Marks a leased card ready for the captain's seal |
| `merge-seal` | captain `0` | Seals submitted lanes into the commit log in order |

---

## 2. Build the Fold and the Kyri Reader

From the repository root, build both standalone native binaries with `rye`:

```sh
sh tools/fixtures/r/rye_build.sh modules/loop/lane_fold.rye \
  -femit-bin=tools/.build/lane_fold
sh tools/fixtures/r/rye_build.sh modules/loop/lane_facts_reader.rye \
  -femit-bin=tools/.build/lane_facts_reader
```

Ask `lane_fold` to print the real-tree bounds alongside the small proof
universe:

```sh
tools/.build/lane_fold show
```

Measured output on Oregon metal:

```text
real bounds: depth 3, lanes 20, fan-out 5, cards per lane 6, paths per lane 64, lease 120 ticks, 128 cards
universe: depth 1, lanes 3, fan-out 2, cards per lane 1, paths per lane 1, lease 2 ticks, 2 cards, 243 facts
```

---

## 3. Read the Living Kyri Ledger

Open [`modules/loop/lane-facts.kyri`](../../modules/loop/lane-facts.kyri) right
in your terminal:

```sh
cat modules/loop/lane-facts.kyri
```

Below the header comment, you see the board geometry (`bounds`, three `path`
names `a`, `a/b`, `c`, and `red clear`) followed by ten fact records:

```text
bounds 1 3 2 1 1 2 2
path a
path a/b
path c
red clear

lane-open 1 1 1 0
lane-open 1 2 2 0
lease-grant 2 0 1 0 a 4
lease-grant 2 0 2 1 a/b 4
lease-grant 2 0 2 1 c 4
lease-renew 3 1 1 0 5
lease-renew 3 2 2 1 5
result-submit 3 1 1 0
result-submit 3 2 2 1
merge-seal 4 0 1,2
```

Notice step 4 (`lease-grant 2 0 2 1 a/b 4`): lane `2` asks for `a/b` right
after lane `1` receives `a`. Because `a` is a parent directory of `a/b`, their
path prefixes overlap! Watch how `lane_fold` responds live.

---

## 4. Trace Every Step and Read the First Refusal Aloud

Run the live step-by-step trace command:

```sh
tools/.build/lane_facts_reader trace modules/loop/lane-facts.kyri
```

Measured output on Oregon metal:

```text
TRACE start now=0 lanes=1 open=2 leased=0 sealed=0
  step=1 t=1 lane-open -> ACCEPTED (lanes=2 open=2 leased=0 sealed=0)
  step=2 t=1 lane-open -> ACCEPTED (lanes=3 open=2 leased=0 sealed=0)
  step=3 t=2 lease-grant -> ACCEPTED (lanes=3 open=1 leased=1 sealed=0)
  step=4 t=2 lease-grant -> REFUSED PathsOverlap (open=1 leased=1 sealed=0)
  step=5 t=2 lease-grant -> ACCEPTED (lanes=3 open=0 leased=2 sealed=0)
  step=6 t=3 lease-renew -> ACCEPTED (lanes=3 open=0 leased=2 sealed=0)
  step=7 t=3 lease-renew -> ACCEPTED (lanes=3 open=0 leased=2 sealed=0)
  step=8 t=3 result-submit -> ACCEPTED (lanes=3 open=0 leased=2 sealed=0)
  step=9 t=3 result-submit -> ACCEPTED (lanes=3 open=0 leased=2 sealed=0)
  step=10 t=4 merge-seal -> ACCEPTED (lanes=3 open=0 leased=0 sealed=2)
TRACE done digest=0xa1c6693671196cbb sealed=2 laws=ok
```

Read every beat of that output aloud:

- **Start:** Captain `lane 0` stands alone (`lanes=1`) with two open cards
  (`open=2 leased=0 sealed=0`).
- **Steps 1-2 (`t=1`):** Lanes `1` and `2` open under captain `0`
  (`lanes=3`).
- **Step 3 (`t=2`):** Captain `0` grants `card 0` on path `a` to lane `1`
  until tick `4` (`open=1 leased=1`).
- **Step 4 (`t=2`) -- The First Refusal:** Captain `0` attempts to grant
  `card 1` on `a/b` to lane `2`. The fold checks the `PathTable` overlap mask,
  sees `a` already held by lane `1`, and answers **`REFUSED PathsOverlap`**!
  The state counters stay completely untouched (`open=1 leased=1 sealed=0`).
- **Step 5 (`t=2`):** Lane `2` takes `card 1` on clean path `c` instead
  (`open=0 leased=2`).
- **Steps 6-7 (`t=3`):** Both helpers renew their leases from tick `4` to
  tick `5`, staying live past tick `4`.
- **Steps 8-9 (`t=3`):** Both helpers submit their finished work
  (`result-submit`).
- **Step 10 (`t=4`):** Captain `0` runs `merge-seal` for lanes `1,2`. Both
  cards move from `leased` to `sealed` (`open=0 leased=0 sealed=2`), every
  invariant checks clean (`laws=ok`), and the final 64-bit state digest lands
  at `0xa1c6693671196cbb`.

---

## 5. Replay in Any Order and Watch Standfast Hold the Seal

First, run the full order-independent replay verb on the living ledger:

```sh
tools/.build/lane_facts_reader replay modules/loop/lane-facts.kyri
```

Measured output:

```text
LANE_FACTS_OK digest=0xa1c6693671196cbb rdigest=0x0c1302a05c4b7d01 sealed=2 refused=1 laws=ok
```

The digest `0xa1c6693671196cbb` matches the traced run bit for bit, and
`lane_facts_reader selftest` proves that shuffling all ten lines into an
arbitrary order yields the exact same digest.

Next, test Law 7 (**Standfast**) in a scratch file by marking path `a` as an
open `red` (`red a` instead of `red clear`):

```sh
sed 's/^red clear$/red a/' modules/loop/lane-facts.kyri > /tmp/red-lease.kyri
tools/.build/lane_facts_reader trace /tmp/red-lease.kyri
rm -f /tmp/red-lease.kyri
```

Look at the final two lines printed on metal:

```text
  step=10 t=4 merge-seal -> REFUSED RedOpen (open=0 leased=2 sealed=0)
TRACE done digest=0x90301c6d100b2297 sealed=0 laws=ok
```

Steps 1 through 9 succeed identically, and at step 10 the fold refuses
`merge-seal` by name (`REFUSED RedOpen`) because path `a` carries an open red.
Zero cards seal (`sealed=0`) until the red closes.

---

## 6. Run Both Metal Bions

Close your walkthrough by running both registered Loop bions:

```sh
languages/rishi/bin/rishi run tools/loop/loop_lane_facts_witness.rish
languages/rishi/bin/rishi run tools/loop/lane_fold_witness.rish
```

Both report `GREEN`: `loop_lane_facts` verifies Kyri digest parity, tracing,
Standfast red blocking, and malformed-line refusals (`UnknownRecord`,
`UnknownPathName`, `BadArity`); `lane_fold` explores all `13,502` reachable
states, `95,283` arrival multisets, all `25` refusals, and `7` planted law
mutations.

---

**Nav:** [<- Previous: `009` Resonance Desktop DAW](009-resonance-station-daw.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `011` Bions on Metal ->](011-bions-on-metal-registry-laps-and-confirmations.md)

## Kirtan

Two neighbours open lanes at dawn while captain holds the chalk,
One overlapping path halts clean before two shears can knock;
Each lease renews, submits, and seals in order clear and true,
While Standfast reds keep every gate awake for me and you.
