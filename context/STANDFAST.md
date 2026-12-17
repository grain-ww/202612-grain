# Standfast -- Holding Steady Until the Reds Close

**Language:** EN
**Stamp:** `20261203.191747` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- every rule below names the witness,
the ledger row, or the checkpoint that proves it today; the ledger and the
checkpoints stand in the maintainer's construction room)
**Canon:**
[`../foundations/20260729-224828_reds-first-and-the-allocation.md`](../foundations/20260729-224828_reds-first-and-the-allocation.md)
**Front Doors:** [`../LEXICON.md`](../LEXICON.md) |
[`../.gemini/rules/fire-tame-and-reds-first.md`](../.gemini/rules/fire-tame-and-reds-first.md) |
[`README.md`](README.md)

---

## What a Standfast Is

A **Standfast** is the working posture of holding the line while a red stands
open. New surface waits, repair comes first, and the whole crew pulls in one
direction until a witness on metal reads GREEN. The word comes from the Fire
card of the Rota (*what must stop?*): the answer is always the next feature,
and the gift is a tree that stays whole while it grows.

Three kinds of Standfast keep the tree steady, each at its own scale.

| Kind | Scale | Where it is declared | How it closes |
|---|---|---|---|
| **Wake Standfast** | One loop wake | The loop prompt, at the head of every wake | `witness_all` reads GREEN, then the wake takes its one bounded step |
| **Day Standfast** | A stretch of days | A checkpoint row that names the day (for example `20260821.203501`) | The named reds close and a checkpoint nib records the close |
| **Register Standfast** | A whole tree, for a standing rule | The Five Elemental Cards in [`.gemini/rules/`](../.gemini/rules/README.md) | A tree-wide scan holds at zero (for example `0.0%` prose negation, `<= 80` columns, 7-bit ASCII) |

---

## The Four Words

Four plain words keep the ledger honest:

- **Red** -- something wrong. A red takes a ledger row with three fields: what
  went wrong, what caught it, and what it taught.
- **Ratchet** -- something that has yet to become uniform. A ratchet turns when
  a file is touched and rests off the ledger.
- **BOOKED** -- the instances stand repaired and the remainder is a ratchet, a
  seat, or a booked lap. A BOOKED row may fold to a shelf.
- **OPEN** -- the red still stands. An OPEN row stays on the pin.

A fix closes by a **witness on metal**, and the ledger row names that witness.
A claim from conversation records the memory; a green witness records the proof.

---

## The Wake Standfast in Practice

Every loop wake opens the same way:

1. Run `witness_all` and read the closing line.
2. When any gate reads red, repair that gate and continue with that task alone.
3. When two consecutive wakes open on red, the loop rests until a steward
   speaks, and the second red takes its ledger row.
4. When the gates read GREEN, take the one bounded step the board names and
   close with the `Recommend` line.

The same rule scales upward. A red found near a boundary books the remainder of
the journey to repair before new work opens, and each crossing of an orbit,
quest, journey, section, or chapter boundary is named in the waymark.

---

## How Reds Are Named and Counted

The ledger keeps one clear naming law, and a decision page on the active pulp
board records the reasons.

- **Identity is the stamp.** A row is born with its one-clock stamp
  (`YYYYMMDD.HHMMSS`), and the stamp names it for good. Two rows that share a
  stamp to the second take their order from the commit hash.
- **Counts are measured.** The rung of a row (how many rows came before it,
  with the first row of the ledger standing at `0`) is a view derived from the
  stamps, shown beside the row and kept out of every file name.
- **Published `%N` numbers stay frozen.** Every `%N` that reached the shared
  spine keeps its place and stays citable, because commit bodies hold hundreds
  of citations that history keeps unchanged.
- **Cite by stamp until a row is shared,** and by `%N` or rung once it has
  landed upstream.

---

## Ratchets by Measurement

Four ratchets turn by measurement, and each holds a ceiling that only falls. A
drift reads by name, and a gain waits for its `emit` before the ceiling moves.

- **Broken links.** [`modules/fusion/link_census.kyri`](../modules/fusion/link_census.kyri)
  records the broken relative links of the living pages for each room, and
  `link_census check` holds the count (a room that gains links reads
  `LinksRotted`).
- **Files that fail to build.** [`modules/fusion/build_census.kyri`](../modules/fusion/build_census.kyri)
  records each candidate and each library that fails to build, by path and
  kind (a candidate has a `main`; a library builds through a generated root
  that references each public declaration), and `build_census check` holds the
  rows (a new failure reads `BuildRotted`). The census of every target,
  `tools/fusion/build_census_run.rish`, takes about 25 minutes and suits a
  daily posture. The bion in `witness_all` rebuilds the targets that a
  movement's changes reach, so a change reads its own effect at once.
- **Retired slugs.** [`modules/fusion/slug_census.kyri`](../modules/fusion/slug_census.kyri)
  records each living file that still holds a hit of a retired slug (the old
  council shape), with a fate for each row, and `slug_census check` holds the
  ledger to the tree (a hit in a file that lacks a row reads `SlugUnlogged`,
  and a file with more hit lines than recorded reads `SlugRotted`). The bion in
  `witness_all` reads the live tree, so a new hit reads at once.
- **The old word for a garden.** [`modules/fusion/garden_census.kyri`](../modules/fusion/garden_census.kyri)
  records each living file that still uses the old word, with a fate for each
  row. A garden is Grain's name for the arena allocator of Zig's standard
  library, and the declaration `const garden = init.arena.allocator();` stands
  outside the count, as does the sentence that says so. The reader of the slug
  census serves this table too (`slug_census check`), so a use in a file that
  lacks a row reads `SlugUnlogged`, and a file with more lines than recorded
  reads `SlugRotted`. The bion `garden_census_witness` reads the live tree, and
  the ceiling falls toward zero, where it stands as a wall.
  The wall of the [inherited-names spec](specs/inherited-names.md) stands in
  `witness_all` too: the bion `chapter_allocator_witness` reads every tracked
  Rye source for the inherited allocator type and for its rename, and holds
  both counts at 0.
- **The word that sprig retired.** [`modules/fusion/sprig_census.kyri`](../modules/fusion/sprig_census.kyri)
  records each living file that still uses the newspaper word that the
  lexicon retired when it named *sprig* for the words of a name, with a fate
  for each row. The reader of the census serves this table too, so a use in a
  file that lacks a row reads the refusal that ends in `Unlogged`, and a file
  with more hit lines than recorded reads the one that ends in `Rotted`. The
  table spells the word on zero lines of its own and holds itself and its bion
  at zero; the bion `sprig_census_witness` reads the live tree and the dated
  records, so a new hit line reads at once, a done line or a promoted card
  included.
- **The word that red retired.** [`modules/fusion/red_census.kyri`](../modules/fusion/red_census.kyri)
  holds every living non-dated tracked file at a hard ceiling of zero for the
  retired three-letter insect defect word and all prefixed derivatives (while
  keeping inherited `std.debug.assert`, `debug`, `debugger`, and `debugging`
  welcome). Grain speaks **`red`** and **`reds`** everywhere; registered
  `bion red_census` (`tools/fusion/red_census_witness.rish`) and
  `tools/fixtures/r/retired_word_scan.sh` refuse any new occurrence by name.
- **The word that rung retired.** [`modules/fusion/rung_census.kyri`](../modules/fusion/rung_census.kyri)
  holds every living non-dated tracked file at a hard ceiling of zero for the
  retired seven-letter position word (colliding with the Bitcoin inscription
  program Grain declines to support) and every plural or compound form. Grain
  speaks **`rung`** and **`rungs`** everywhere (including `bion reds_rung`);
  registered `bion rung_census` (`tools/fusion/rung_census_witness.rish`) and
  `tools/fixtures/r/retired_word_scan.sh` refuse any new occurrence by name.

---

## What Lifts a Standfast

A Standfast lifts when three things hold together: the witness named in the
ledger row reads GREEN in the current session, the row records its three fields
with the close, and the checkpoint row that declared a Day Standfast records
its lift. The close then enters the checkpoints with its nib, so every earlier
state stays one `git show <nib>:<path>` away.

---

*May every red teach its lesson once, may every witness stand clear at the
door, and may the tree grow on a floor that holds.*
