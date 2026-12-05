# Witness Registry -- The Spindles of the Witness Runner, Written as Data

**Language:** EN
**Stamp:** `20261205.144330` (EST)
**Voice:** Kyri / Reya (Gauge)
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` for the registry and its parity witness,
which read GREEN on metal; `Room: vision` for the runner, the cache, and the
lanes named under *What Comes Next*)
**Front Doors:** [`../../README.md`](../../README.md) |
[`../../LEXICON.md`](../../LEXICON.md)

---

## What This Folder Holds

The witness runner, `tools/witness_all.rish`, is a hand-ordered sequence of
builds and runs. This folder keeps the same sequence as **data**, so a reader
takes the list of spindles from one place and a witness compares it with the
runner row for row.

| File | Role |
|---|---|
| `registry.kyri` | one record per spindle, in the order the runner runs them |
| `registry_parity_witness.rish` | builds the Rye program, runs it, and plants twelve drifts in a pen |
| [`../../modules/fusion/witness_registry.rye`](../../modules/fusion/witness_registry.rye) | reads both files with two separate parsers and compares them |

---

## How to Read a Record

A record opens with `spindle` and carries plain key-value lines to the next
blank line. Four kinds of spindle cover the runner:

- **build-run** builds one Rye program and runs it, once or many times.
- **rishi** runs one Rishi witness script.
- **run** runs a binary that an earlier spindle built.
- **cmd** runs any other command (the `grain-ww` call).

```text
spindle puddle_cli_session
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

A **spindle** is one program or script together with its runs, and a **proof**
is one checked step of the runner (the `mkdir` prelude stands outside the
count). Read the spindle count with `grep -c '^spindle ' tools/witness/registry.kyri`,
and read both counts on the closing line of the runner. That line once carried
typed counts of 68 entries and 265 proofs, and the measurement showed that the
runner had grown past them. The parity witness now holds the typed line to the
measured counts, so the number printed at the end always matches the evidence
behind it.

---

## The Accrete Rule

A new witness appends one spindle to the runner and one record to the registry in
the same commit, then updates the typed closing line to the new measured
counts. The parity witness reads red when either side moves alone, and the
runner keeps its place until a steward chooses to let the registry take over.

```sh
languages/rishi/bin/rishi run tools/witness/registry_parity_witness.rish
```

---

## What Comes Next

These steps stay `Room: vision` until their cards read GREEN:

- a **runner** that reads the registry and prints counts from the rows it ran,
- a **cache** keyed by the digests of each spindle's inputs, so a second run
  skips unchanged spindles,
- **lanes** that run independent spindles side by side and fold the results in
  registry order.

---

*May the list of witnesses write itself from the witnesses, and may every count
match the evidence behind it.*
