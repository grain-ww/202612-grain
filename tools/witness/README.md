# Witness Registry -- The Bions of the Witness Runner, Written as Data

**Language:** EN
**Stamp:** `20261213.172315` (EST)
**Voice:** Kyri / Reya (Gauge)
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` for the registry, its parity witness,
the wall-clock timing ledger `seconds.kyri`, and the SHA3-256 input-receipt
skip law, all of which read GREEN on metal; `Room: vision` for promoting the
registry runner into the default lap, where the closing lap stays full)
**Front Doors:** [`../../README.md`](../../README.md) |
[`../../LEXICON.md`](../../LEXICON.md)

---

## What This Folder Holds

The witness runner, `tools/witness_all.rish`, is a hand-ordered sequence of
builds and runs. This folder keeps the same sequence as **data**, so a reader
takes the list of bions from one place and a witness compares it with the
runner row for row.

| File | Role |
|---|---|
| `registry.kyri` | one record per bion, in the order the runner runs them |
| `seconds.kyri` | measured wall-clock milliseconds for every registered bion |
| `registry_parity_witness.rish` | builds the Rye program, runs it, and plants twelve drifts in a pen |
| `witness_seconds_witness.rish` | proves 1-to-1 timing coverage, top-5 README alignment, 5 drifts, and SHA3-256 skip receipts |
| [`../../modules/fusion/witness_registry.rye`](../../modules/fusion/witness_registry.rye) | reads both files with two separate parsers and compares them |
| [`../../modules/fusion/witness_seconds.rye`](../../modules/fusion/witness_seconds.rye) | verifies `seconds.kyri`, prints the five slowest bions, and plans SHA3-256 receipt skips |

---

## How to Read a Record

A record opens with `bion` and carries plain key-value lines to the next
blank line. Four kinds of bion cover the runner:

- **build-run** builds one Rye program and runs it, once or many times.
- **rishi** runs one Rishi witness script.
- **run** runs a binary that an earlier bion built.
- **cmd** runs any other command (the `grain-ww` call).

```text
bion puddle_cli_session
kind build-run
source modules/pond/puddle/puddle_cli_session.rye
bin puddle_cli_session
build puddle_cli_session build
run puddle_ex
arg selftest
```

A `run` line names the failure label of one step, and each `arg` line beneath it
adds one argument. A dash stands for a step that lacks a label. A line that
opens with `+` appends its text directly to the line above it, so a long path
breaks after a dash, slash, or dot and every line stays within 80 columns.

---

## The Measured Counts

A **bion** is one program or script together with its runs, and a
**confirmation** is one checked step of the runner (the `mkdir` prelude stands
outside the count -- humble empirical metal verification inspired by Alexander
Grothendieck's house of clear rooms, reserving *proof* for formal mathematics).
Read the bion count with `grep -c '^bion ' tools/witness/registry.kyri`,
and read both counts on the closing line of the runner. That line once carried
typed counts of 68 entries and 265 confirmations, and the measurement showed that the
runner had grown past them. The parity witness now holds the typed line to the
measured counts, so the number printed at the end always matches the evidence
behind it.

---

## The Accrete Rule

A new witness appends one bion to the runner and one record to the registry in
the same commit, then updates the typed closing line to the new measured
counts. The parity witness reads red when either side moves alone, and the
runner keeps its place until a steward chooses to let the registry take over.

```sh
languages/rishi/bin/rishi run tools/witness/registry_parity_witness.rish
```

---

## Five Slowest Bions (Measured Live on Oregon Metal)

Measured across all `653` registered bions under safe-group execution
(`modules/fusion/lap_groups.kyri`, sum `1,828.63 s`, 4-lane wall `455.04 s`,
recorded in `seconds.kyri`):

| Rank | Bion | Kind | Measured Time |
|---|---|---|---|
| 1 | `cold_seed_bootstrap` | `rishi` | `165.16 s` (`165,157 ms`) |
| 2 | `open_image_family` | `rishi` | `67.30 s` (`67,304 ms`) |
| 3 | `aurora_stage_hub` | `rishi` | `41.01 s` (`41,006 ms`) |
| 4 | `fusion_delta_equivalence` | `rishi` | `28.51 s` (`28,513 ms`) |
| 5 | `tally_marks` | `rishi` | `23.10 s` (`23,099 ms`) |

```sh
languages/rishi/bin/rishi run tools/witness/witness_seconds_witness.rish
```

---

## What Comes Next

The closing lap of `tools/witness_all.rish` stays full by steward decision,
while `modules/fusion/witness_seconds.rye` proves the SHA3-256 input-receipt
skip law (`receipt-emit` / `receipt-plan`, skipping every bion over an
unchanged tree and re-running only a mutated bion). One step stays
`Room: vision` until a shadow quest confirms it:

- promoting a staged registry runner that folds safe-group lanes with cached
  input receipts during mid-orbit runs while keeping the orbit-close lap full.

---

*May the list of witnesses write itself from the witnesses, and may every count
match the evidence behind it.*
