# Reading the Glow Mill by Measurement -- Runes, Passes, and Ring-0 Gates

**Language:** EN
**Stamp:** `20261201.154447` (EST)
**Voice:** Kyri / Reya (Teacher)
**Style:** Teacher at the Door setting, with Radiant warmth and Gauge numbers
(`0.0%` prose negation, verified by `grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- both tables, the two programs that
write them, and every command below read GREEN on metal as of
`20261201.034112`; the closures that the gaps name stay `Room: vision` until
their cells read GREEN)
**Tables:**
[`rune-matrix.kyri`](../../languages/glow/rune-matrix.kyri) |
[`pass-table.kyri`](../../languages/glow/pass-table.kyri)
**Front Doors:** [Tree Root](../../README.md) -> [`../README.md`](../README.md) ->
[`Glow Rune Atlas`](../api/runes/README.md) |
[`../../languages/glow/README.md`](../../languages/glow/README.md)

---

## Welcome

The **Glow Mill** is the compiler that lowers Glow desks into Rye and silicon.
Three questions tell you how far it has grown:

- How far does each of the 48 runes travel through the Mill?
- How much of each of the six passes does Glow already hold?
- Does each Ring-0 gate desk say what its Rye twin says?

Small programs answer by measurement. Each writes or reads a Kyri table, and a
witness holds each table to the tree, so the numbers on this page come from
commands you can run in a minute.

---

## Run the Two Readings

Open a terminal at the Grain root. Build the rune program and read the matrix:

```sh
sh tools/fixtures/r/rye_build.sh languages/glow/rune_matrix.rye \
  -femit-bin=tools/.build/rune_matrix
tools/.build/rune_matrix show
```

Forty-eight rows scroll by and a last line sums them up. Each row starts with a
rune ([`|=`](../api/runes/bartis.md)), its spoken name ([`bartis`](../api/runes/bartis.md)), and seven cells. Now build the pass
program and read the six passes:

```sh
sh tools/fixtures/r/rye_build.sh languages/glow/driver/glow_pass_table.rye \
  -femit-bin=tools/.build/glow_pass_table
tools/.build/glow_pass_table check
```

One witness builds both, reads both live tables against the tree, and plants
eighteen drifts in a pen to watch each one turn red by name:

```sh
languages/rishi/bin/rishi run tools/glow/glow_matrix_and_pass_table_witness.rish
```

---

## The Seven Stages

A **stage** is one place along the road from a rune in the book to a rune that
runs. Each cell of the matrix comes from one **probe**, and the probe says what
the cell proves.

| Stage | The probe | A filled cell proves |
|---|---|---|
| `book` | the rune has a live row in `front/rune_book.rye` | the one truth table lists it |
| `lexer` | `tokens.tokenize` reads the digraph as one `rune2` token | the lexer recognizes the head |
| `parser` | a parser file names the rune in code | a file holds a branch for the head |
| `assay` | a file of `assay/` names the rune in code | the prover holds a branch for it |
| `pith` | `rune_48_lower` returns a Rye pattern | a lowering rule exists |
| `mill` | a file of `mill/` or the compile driver names the rune | the emitter holds a branch |
| `witness` | a registered bion runs a file that names the rune | that branch runs in every `witness_all` |

A file **names** a rune when its code (comments left out) holds one of three
shapes: a string that opens a line with the digraph, an identifier that carries
the spoken name as one underscore segment (`bartis_gate` names [`|=`](../api/runes/bartis.md)), or the
pair of character tests `x[0] == '?' and x[1] == '>'` ([`?>`](../api/runes/wutgar.md)). The parser stage reads
the head parsers (the `rune_*.rye` files that expose `pub fn parse`), the Sheaf
resolver, the `front/` helpers, Trellis, and Thresh. When several files name
one rune, the file whose header owns the digraph holds the proof.

---

## Reading One Row

Pick the cast rune from the matrix:

```text
rune ^- kethep ok ok cast - ok glow_compile_cli ok
```

Read it left to right. The book lists [`^-`](../api/runes/kethep.md) (`ok`). The lexer reads it (`ok`).
The parser file `rune_cast.rye` holds the proof (`cast`). The assay column
holds a dash, so that stage has a **gap**. The lowering table covers it (`ok`).
The compile driver holds the Mill proof (`glow_compile_cli`), and a registered
bion runs it (`ok`).

A dash always means a gap. A name always means the file that holds the proof.
The word `ok` marks a probe that ran on metal.

---

## What the Matrix Shows

Run `rune_matrix show` and read the last line. At the stamp above it reads 48
rows with 120 gaps:

- **book, lexer, pith:** all 48 runes stand in each of these three stages.
- **parser:** 44 of 48. The four gaps are [`/$`](../api/runes/fasbuc.md) and [`/%`](../api/runes/fascen.md) (the Sheaf resolver
  lists seven [`/`](../api/runes/families/fas.md) headers and these two are outside the seven), [`~%`](../api/runes/sigcen.md) (the
  intrinsic bridge), and [`!!`](../api/runes/zapzap.md) (the unreachable trap).
- **assay:** 0 of 48. Assay proves loop ceilings, switch tag coverage, and frame
  budgets on tables of its own, and its code names zero runes. Its header
  speaks of [`|-`](../api/runes/barhep.md) and [`?-`](../api/runes/wuthep.md), so a first card feeds those two runes to the prover.
- **mill:** 10 of 48 ([`^-`](../api/runes/kethep.md) [`=/`](../api/runes/tisfas.md) [`|%`](../api/runes/barcen.md) [`|=`](../api/runes/bartis.md) [`++`](../api/runes/luslus.md) [`--`](../api/runes/hephep.md) [`?:`](../api/runes/wutcol.md) [`?>`](../api/runes/wutgar.md) [`%+`](../api/runes/cenlus.md) [`~|`](../api/runes/sigbar.md)). The compile driver and
  the Rye emitters carry these.
- **witness:** 18 of 48. The head parsers have twenty witness twins
  (`rune_*_witness.rye`), and every one of them waits outside the registry, so
  the witness cell of a rune that only a head parser names stays a gap. One
  bion that builds and runs the twenty twins closes 15 of the 30 gaps in a
  single card. The other 15 name files that lack a twin (11) or lack a parser
  (4).

---

## Reading the Pass Table

Now open `languages/glow/pass-table.kyri`. Each `pass` line reads

```text
pass NAME RYE GLOW SHARE STAGE1 STAGE2 SAME MAKER
```

`RYE` counts the Rye lines that carry the pass and `GLOW` counts the lines of
its Glow desks. `SHARE` is the Glow part in whole percent, so it tells you how
much of the pass Glow holds. At the stamp above the shares run from 1 percent
(Thresh) to 14 percent (Trellis). The `file` lines beneath list each file and
its line count, and the `bundle` line seals the eight distinct desks together.

`STAGE1` and `STAGE2` are the first twelve hex digits of two images that
`driver/glow_self_host.rye` builds from the desks, and `SAME yes` marks equal
images. `MAKER rye` names the program that makes the second image.

---

## What Equal Stages Say

The seal hashes each desk's path, its `/!` budget, and its code lines. The two
seed names, `stage0-rye` and `stage1-glow`, label the stages and stay out of the
hash. Equal images therefore show two things: every desk of the pass passes the
desk audit, and the seal gives one answer on every run.

The closure that the plan names is larger. A pass is **closed** on the day its
second image comes from a pass written in Glow, which the row records as `MAKER
glow` beside `SAME yes`. Until then `MAKER rye` keeps the reading honest: the
Rye seed still makes both images.

---

## The Desk Census

Citizen desks live under `modules/`. Run the census to see how many keep the
desk bounds today:

```sh
tools/.build/glow_pass_table census
```

At the stamp above the last line reads 154 desks, 51 passing the desk audit,
and 103 refused: 90 lack a `/!` budget header, 9 open an inline `::` comment off
column 57, and 4 run past 80 columns. Each refusal prints its desk path first.
The desk bounds stay the rule, and the census is the honest list of the desks
that still owe it.

---

## The Ring-0 Bijection

The four Ring-0 gates are tiny pure laws: the headroom of a Tally garden, the
epochs left on a Caravan key lease, the strict step of a Blaze weave, and the
boot pins of the Aurora blazepod. Each gate has a Glow **desk** and a Rye
**twin**, and a **bijection** is the proof that the two say the same thing in
both directions. Build the comparator and read it:

```sh
sh tools/fixtures/r/rye_build.sh languages/glow/ring0_bijection.rye \
  -femit-bin=tools/.build/ring0_bijection
tools/.build/ring0_bijection show
tools/.build/ring0_bijection check
```

`show` prints every vector with the answer of the desk, which the reference
evaluator `gate_eval.rye` reads, beside the answer of the twin in
`ring0_twins.rye`. `check` holds four legs against the grid
[`ring0-gates.kyri`](../../languages/glow/ring0-gates.kyri):

| Leg | What holds |
|---|---|
| surface | desk and twin carry the arm, the names, and the reasons the grid declares |
| behavior | both sides give one answer on every vector, the one the grid records |
| mill | the elder lowering keeps the parameters and reasons the grid records |
| images | the silicon images carry the bytes the grid records |

At the stamp above the desks and the twins agree on 43 vectors, 22 of them
refusals that each name their reason. The mill and the images read as gaps,
and the grid records both readings:

- **The lowering keeps the name and the budget.** `glow_to_rye_emitter.rye`
  reads the arm name and the frame budget of a desk and stamps one template, a
  function of two parameters that returns `a - b` and refuses with the single
  error `GlowGateRefused` when `b == 0 or a < b`. Each gate keeps 2 parameters
  (the Aurora desk takes 3) and 0 of its reasons.
- **The images hold a stub.** Each image is 16 bytes: the frame budget in KiB,
  a constant that `ring0_dual_silicon.rye` hard-codes for the gate, an add, and
  `ret`. The bytes pin the stub today, and a lowering that carries the law
  changes them on purpose.
- **The Aurora desk models three pins.** The Rye original
  `evaluate_hart0_pins` in `blazepod/rv64_glasswall_boot.rye` checks five pins,
  and the desk leaves out the two Glasswall pins (the mic VDD and the bystander
  lamp).

One witness plants twelve drifts (a moved constant, a flipped comparison, a
changed pass word, a renamed arm or name, a reworded reason, a moved twin, a
wrong product, a moved mill reading, a changed image, a gate left out of the
grid, and a reason that every vector skips) and reads each red by name.

---

## Closing a Gap

Pick one dash from the matrix and walk it to a name:

1. Write the proof at its stage: code that names the rune, or a registered
   bion that runs a witness.
2. Regenerate the table with a stamp from the clock:

   ```sh
   tools/.build/rune_matrix emit languages/glow/rune-matrix.kyri \
     $(TZ=America/New_York date +%Y%m%d.%H%M%S)
   ```

3. Run the witness, and commit the code and the table together.

The witness names every way the table can disagree with the tree. `StageLost`
means the table claims a proof that the sources lack. `StaleGap` means a proof
stands and the table still shows a dash. `EvidenceMoved` means another file now
holds the proof. `UncoveredRune` and `DuplicateRow` guard the 48 rows, and
`GapCountDrift` guards the footer sums. The pass table answers with `PassDrift`,
`FileDrift`, `BundleDrift`, and `RowsDrift`, and a desk that breaks the audit
turns the seal red by its own error name.

---

## Where to Go Next

- **[The Glow home](../../languages/glow/README.md)** -- the six passes and the
  Ring-0 kernels
- **[The Rune Book](../api/glow-runes.md)** -- the 48 runes in plain words
- **[The witness registry](../../tools/witness/README.md)** -- how a witness
  joins `witness_all`
- **The Glow plan** -- the pulp project
  `tame-parallel-loop-skills-and-glow-rings` holds the cards that close these
  gaps, and the rings that follow

---

*May every dash become a name, may each pass grow toward its Glow twin, and may
every number on the page stay one command away.*
