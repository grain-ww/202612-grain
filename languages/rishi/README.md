# Rishi -- Typed Shell & Witness Steward of the Grain Spine

**Language:** EN
**Stamp:** `20261202.230436` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- pure Rye implementation powering
`tasks.rish`, `publish-seed.rish`, `tools/witness_all.rish`, and the universal
`grain-ww` CLI)
**Front Doors:** [`../../README.md`](../../README.md) |
[`../../MAP.md`](../../MAP.md) | [`../../LEXICON.md`](../../LEXICON.md) |
[`../GEMINI.md`](../GEMINI.md) | [`../rye/README.md`](../rye/README.md) |
[`../glow/README.md`](../glow/README.md)

---

## 1. Role in the Native-6 Spine

**Rishi** (`.rish`) is Grain's typed scripting shell and witness orchestrator,
authored directly in **Rye** (`languages/rishi/src/main.rye`) and paired with
the universal **`grain-ww`** umbrella CLI
([`grain_ww_cli.rye`](grain_ww_cli.rye)). Rishi hears the steward cleanly,
executes bounded subprocesses (`run` & `run-bounded`), verifies assertions on
metal, and eliminates fragile ad-hoc scripting across all `16` semantic
[`../../tools/`](../../tools/) rooms.

---

## 2. Language Capabilities

- **Typed Values & Interpolation:** Strings (`"hello ${name}"`), integers,
  booleans, space-separated lists (`["a" "b"]`), and structured records
  (`{ ok: true, code: 0 }`).
- **Deterministic Assertions & Process Capture:** `run [...]` captures
  `.ok`, `.code`, `.out`, and `.err`; `run-bounded` enforces explicit
  `stdin-max`, `stdout-max`, and `stderr-max` walls; `assert <expr> else "why"`
  halts loudly on any red.
- **Built-In Collections, Files, & Locks:** `map`, `where`, `lines`,
  `starts-with`, `ends-with`, `contains`, `index-of`, `split`, `join`, `trim`,
  `slice`, `length`, `read-file`, `write-file`, `list-dir`, `env`, and
  `acquire-lock`.
- **Interactive REPL:** Bare `languages/rishi/bin/rishi` launches an
  in-process REPL with `:history`, `:recall <n>`, `:version`, and `:quit`.

---

## 3. Build & Live Metal Verification

```sh
# 1. Build languages/rishi/bin/rishi & languages/rishi/bin/grain-ww
mkdir -p languages/rishi/bin
languages/rye/bin/rye build languages/rishi/src/main.rye 
  -femit-bin=languages/rishi/bin/rishi
sh tools/fixtures/r/rye_build.sh languages/rishi/grain_ww_cli.rye 
  -femit-bin=languages/rishi/bin/grain-ww

# 2. Verify Rishi parity, tasks, & all live metal witnesses
languages/rishi/bin/rishi run tools/rishi/parity.rish
languages/rishi/bin/rishi run tasks.rish help
languages/rishi/bin/grain-ww witness-all
languages/rishi/bin/grain-ww doctor
```

---

## 4. How a Run Ends

Every witness of the lap is read through `rishi run`, so the way a run ends is
a contract. The bion
[`rishi_refuses_witness.rish`](../../tools/rishi/rishi_refuses_witness.rish)
proves each row in every lap, on small scripts that it writes into a pen, and
it stands first in the lap: the instrument is read before the proofs that
lean on it.

| The script | Status | What the caller reads |
|---|---|---|
| every assertion holds | `0` | the body runs to its last line |
| an assertion fails | `1` | `rishi: assertion failed -- <its sentence>` on stderr with the line beneath, and zero lines of the script after it |
| a line fails to parse, or a name is unknown | `1` | the fault by name (`LetNeedsName`, `UndefinedName`) with its line, once the run reaches that line |
| `run` names an absent program | `1` | `CommandFailed`, and the script stops there |
| the script file is absent | `1` | `could not read` with its path |
| an assertion reads a string, a number, or a record | `1` | `AssertNeedsCondition` |
| `exit N` | `N` | the status passes through |
| a command inside `run` fails, or a signal ends it | `0` | `.ok == false` in the script's own hands (`.code` holds the status, or `-1` after a signal), and the script goes on |
| the verb is unknown, or `run` names zero files | `2` | the usage refusal |

Three readings follow from the table.

- **The elder reads the status and leaves the words aside.** A script may say
  a GREEN line and then fail: the words stand on stdout, and the status reads
  `1`.
- **A small elder stops at its first failed step.** An elder of two steps
  whose first step fails ends at status `1`, names that step, says zero GREEN
  lines, and leaves the second step asleep.
- **An empty script ends at status `0` and says zero lines.** The GREEN line
  of a bion is therefore the proof that the bion spoke.

The bion carries its own teeth: a copy of itself with one expected status
flipped reads RED by the name of that leg.

---

*May Rishi hear cleanly, assert honestly on metal, and guide every movement
across the Native-6 spine.*
