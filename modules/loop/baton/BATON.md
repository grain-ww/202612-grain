# Loop Wake Baton (Public Sample)

**Stamp:** `20261205.113600` -- **Edition:** `20261205.113600` -- **Voice:** Reya
**Carrier:** the wake of the autonomous Calfive loop -- **Crosses:** wake to wake, whole
**Status:** sample checked on metal against hall wake
**Room:** checkable: templates, pages, ceilings, and plants hold under hub batons

---

## Where the Loop Stands

- **Position:** Journey 3, Quest 11, public sample reading on the 15-sign
  wheel
- **Nib:** signed commit on the default branch, verified fast-forward on
  origin
- **Closing lap:** GREEN: witness_all -- measured hubs and proofs hold on
  metal
- **Consecutive reds:** 0 consecutive red opens
- **Ground:** public tree on its default branch, zero private host keys
  present

## The Next Step

- **Next card:** Execute the front unchecked card of the active movement board
  (Floor lane)
- **Gate:** Every affected witness, census, and Radiant gate prints GREEN
- **Read first:** modules/loop/LOOP_PROMPT.md and the front unchecked
  checklist card

## The Rite

### 1. Read and Measure

Open the living loop prompt, confirm a clean tree, and read the live clock.

```sh
git status --short
TZ=America/New_York date +%Y%m%d.%H%M%S
```

### 2. Prove on Metal

Build and execute every affected witness and census gate on live hardware.

```sh
languages/rishi/bin/rishi run tools/fusion/batons_witness.rish
languages/rishi/bin/rishi run tools/fusion/gate_table_witness.rish
```

### 3. Sign, Refresh, and Pass

Refresh the living loop prompt, sign the commit, and push fast-forward.

```sh
git commit -S -m "Sign N: plain summary"
git push origin HEAD:gemini-4-neon
```

## The Laws

### Floor Laws

Standing invariants that keep every wake bounded and truthful.

- **Page byte ceilings** *(cover)* -- Every Husk page states its byte ceiling
  and stays inside it on build. Both check and build refuse oversize pages
  ahead of any write. Home: modules/flare/husk/husk_pages.rye; held by
  tools/fusion/husk_pages_witness.rish.
- **Eighty columns and ASCII** *(cover)* -- Living code, tables, and templates
  stay at or below 80 cols in ASCII. Home: modules/fusion/gates.kyri; held by
  tools/fusion/gate_table_witness.rish.
### Steward Boundaries

Actions reserved strictly for explicit steward confirmation.

- **Public seed privacy** *(cover)* -- Private host overlays stay withheld via
  template-manifest sub_exclude. Home: template-manifest.kyri; held by
  tools/fusion/withhold_rows_witness.rish.
- **Stand fast on red** -- Any red gate repairs first ahead of opening a fresh
  card. Home: modules/loop/LOOP_PROMPT.md; held by tools/witness_all.rish.
## Traps

- **Stale census index.** When: A new or moved file stays unstaged while a
  census reads git ls-files. Move: Stage every new, moved, or swapped file
  ahead of running census emits. Note: Prevents false drift counts in
  ring_census and witness_census.
- **Wide template expansion.** When: A long prose line crosses 80 columns
  inside a Husk template. Move: Break the line with an empty Husk comment so
  emitted bytes stay clean.

## Watch

- **Quest capstone** (due every 75th movement (the fund)) -- Run grain-ww capstone
  write and complete every pending section on metal. See:

## Meters

- **Baton page size:** within 20,480 byte ceiling (by grain-ww brix pages
  check, taken 20261205.113600 on America/New_York).
- **Cover page size:** within 3,072 byte ceiling (by grain-ww brix pages
  check, taken 20261205.113600 on America/New_York).

## Doors

- **Living loop prompt** (`modules/loop/LOOP_PROMPT.md`) -- Self-reading and
  self-updating score fused at every wake
- **Baton halls** (`context/batons/README.md`) -- The grammar, fourteen halls,
  and 50 limbs of hall wake

---

**Recommend (Next Movement -- Cardinal Sky):** Execute the front unchecked
card of the active movement board -- Run one bounded movement, prove on metal,
and pass the baton whole

Thank you to every steward, craftsperson, and watershed holding this work
