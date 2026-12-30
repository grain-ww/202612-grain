# Active Designing, Twin -- The Room Where Designs Stay Alive

**Language:** EN
**Stamp:** `20261201.075825` (EST)
**Voice:** Kyri / Reya (Teacher at the Door)
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Opening (`Room: vision` for the shelves and pages named below;
`Room: checkable` for the ledger, which a witness reads row by row)
**Elder:** [`../active-designing/README.md`](../active-designing/README.md)
(the dated room, resting whole beside this twin)
**Plan:** the pulp project `active-designing-molt-twin-and-swap`, found
in the `active-pulp/` folder of the work tree
**Where this sits:** home is [`../README.md`](../README.md) -- the vocabulary is
[`../LEXICON.md`](../LEXICON.md) -- the sibling that thinks out loud is
[`../active-development/README.md`](../active-development/README.md)

---

## What This Room Is

A **twin** is a fresher room that grows beside an elder and keeps the elder
whole. The elder, `active-designing/`, holds 335 files, and 320 of them are
dated design sittings written between June and November 2026. Each sitting
teaches well on the day it lands, and the stack of them has grown past what one
reader can walk: arcs of dozens of micro-steps, repeated decisions, and links
that moved. This room perpetuates the **living** part of that design in one
page per topic, in the Radiant voice, with every claim tied back to the sittings
that earned it.

The working name bears a numeral for one season only. When the steward says
the word, the twin takes the plain name `active-designing/`, and the elder moves
to the archive or retires behind a signed nib.

---

## How the Molt Works

Four plain verbs shape the work (the lexicon names **Molt** and **Revive**
beside **Breach** and **Debride**).

- **Molt** grows this room beside the elder. The elder pages stay byte for
  byte as written, because dated testimony keeps every word.
- **Revive** writes each living page in the Kyri and Reya voice: affirmative
  sentences, measured claims, and plain words on first appearance.
- **Reimagine** changes the shape. The elder files designs by date, and this
  room files them by **shelf** (a topic) with one living page per topic.
- **Perpetuate** records where each elder page went, in the ledger below.

---

## The Perpetuate Ledger

[`perpetuate-ledger.kyri`](perpetuate-ledger.kyri) holds one row for every
elder file. A row names the page by stamp, pins its bytes by the first 12 hex
of its git blob id, and records its state:

| Fate | Meaning |
|---|---|
| `open` | the page awaits a decision |
| `perpetuated` | the living claims stand in the twin page named in the row |
| `kept` | the page stays dated testimony and holds zero living claims |
| `superseded` | a later design replaced it, and the row names that design |
| `retired` | the design ended, and the twin's decisions ledger says why |
| `private` | the seed manifest withholds it, and the twin leaves it alone |

Read the standing counts with two commands:

```sh
grep -c '^perpetuate ' active-designing-2/perpetuate-ledger.kyri
grep -c '^perpetuate .* open ' active-designing-2/perpetuate-ledger.kyri
```

A witness reads every row against the elder room, the twin pages, and the seed
manifest, and it refuses a repeated row, a wrong id, a missing file, a row that
lacks a shelf, and ten other drifts. It runs in the full tree, where the 7
private pages stand beside the public ones:

```sh
languages/rishi/bin/rishi run tools/fusion/perpetuate_ledger_witness.rish
```

On `20261201` the ledger holds 335 rows: 7 `private`, 46 `perpetuated`, and
282 `open`, and each `open` row names its shelf. Each perpetuated page moves
rows from `open` toward a fate, and the swap waits until zero rows stay `open`.

---

## The Index

[`index.md`](index.md) lists each living page once under its shelf, beside the
standing counts of the ledger, so a reader finds a topic by its shelf. A
program writes the page, and a witness holds its bytes to the folder:

```sh
sh tools/fixtures/r/rye_build.sh modules/fusion/twin_index.rye \
  -femit-bin=tools/.build/twin_index
tools/.build/twin_index emit
languages/rishi/bin/rishi run tools/fusion/twin_index_witness.rish
```

Run `twin_index emit` in the same commit that adds a page or flips a ledger row,
because the index reads both. The witness refuses a page that the index lacks, a
page listed twice, a listing that names a missing file, and any count that
drifted from the ledger. The index stands beside the README as a second door for
the twin gates: it meets width, ASCII, Radiant, and the 400-line bound, and it
stays outside the page count.

---

## The Gates

Six gates guard every page and the room around it, and one command runs them
all:

```sh
sh tools/fixtures/r/rye_build.sh modules/fusion/twin_gates.rye \
  -femit-bin=tools/.build/twin_gates
tools/.build/twin_gates
```

| Gate | What holds |
|---|---|
| width | every line within 80 columns |
| ASCII | plain 7-bit ASCII |
| Radiant | `0.0%` prose negation, read by the shared Radiant checker |
| bounds | at most 400 lines in a page and 64 pages in the room |
| header | a title, six fields, a dated stamp, a listed shelf, a Room mark |
| flat | zero folders inside the room |

The two doors (the README and the index) meet width, ASCII, Radiant, and the
400-line bound, and they stand outside the page count. The six header fields
are Language, Stamp, Voice, Style, Status, and Shelf. A sample page that
follows the template sits in
[`twin_page_sample.md`](../tools/fixtures/t/twin_page_sample.md), and the room
stands on the enforced roster of the room-bound scan, so a dated file that
piles up at the top level reads red at 256. Two witnesses hold the gates and
the roster, each with a planted refusal for every gate:

```sh
languages/rishi/bin/rishi run tools/fusion/twin_gates_witness.rish
languages/rishi/bin/rishi run tools/fusion/room_bound_witness.rish
```

Run `twin_gates` before each commit that perpetuates a page, so the page lands
with every gate green.

---

## The Shape Ahead

The ledger header lists eleven shelves, and each row outside `private` names
one (`lang`, `mem`, `money`, `seats`, `surf`, `voice`, `mesh`, `docs`, `boot`,
`prod`, `moon`). A page writes the full name in its Shelf field:

1. language and runes
2. memory and facts
3. money and ledgers
4. seats and custody
5. surfaces and studio
6. voices and inference
7. transport and mesh
8. docs and rooms
9. hardware and boot
10. product contracts
11. moonshots and measures

The ledger counts each shelf with one command (`awk '$1 == "perpetuate" {
n[$5]++ } END { for (k in n) print n[k], k }'`), and the molt plan holds the
table of rows, arcs, and expected pages for each shelf. The room expects about
52 living pages.
Each shelf holds a few living pages, and the whole room stays within **64
pages** of at most **400 lines** each, in plain 7-bit ASCII within 80 columns.
A living page opens with what the design is, states the shape today with its
room marks, lists the decisions as dated one-liners, keeps the open questions,
and ends with a **Perpetuated from** list of the elder stamps it folds.

---

## Rules This Room Keeps From the Elder

- **The silo law.** Pages name only our own modules and one fixed external
  boundary. Outside ideas arrive as concepts that have shed their origin, and
  thanks go to the gratitude room.
- **One clock.** Dated records bear `YYYYMMDD-HHMMSS` stamps measured from the
  clock, and living pages bear the stamp of their last update.
- **The room at the door.** Every page's Status line names its room:
  `checkable`, `vision`, or `mixed`.
- **A bound from birth.** The room is born bounded and stands on the enforced
  roster of the room-bound scan, which keeps it readable in a browser and calm
  to walk.

---

## What Comes Next

The first living page stands: [`open-image-module.md`](open-image-module.md)
folds the 46 pages of the `hunk-` arc (shelf: surfaces and studio), and one
hub builds each module that its table names. The board names the cards in
order from here: the generated index and the shelf passes. The ledger witness
reads every row, and the room bound and the twin gates stand GREEN. The swap
and the archive-or-debride choice wait for the steward's word, and each
keeps a rollback through a signed nib.

---

*May every design here stay as alive as the day it was first drawn, and may
each reader leave with one clear shape in hand.*
