---
name: grain-tame
description: Guides bounded, deterministic, readable code the TAME way.
  Use when writing or reviewing code in Rye, Glow, Rishi, Brix, Husk, Kyri, or
  any language that needs fixed capacities, explicit bit widths, paired
  invariants, and witnesses that prove both the welcome path and the refusal
  path.
license: CC-BY-4.0
metadata:
  grain-voice: kyri-reya
  grain-style: gauge
  grain-room: checkable
  grain-tame: bounded
  grain-stamp: "20261205.194800"
---

# Grain TAME -- Bounded, Deterministic, Human-Readable Code

TAME gives every program a memory footprint, an execution ceiling, and a named
refusal boundary that a registered bion verifies on metal ahead of
deployment to a citizen's pocket, a pilot's seat, or a civic server.

Unified five-layer canon in the Grain tree:
- `gratitude/TIGER_STYLE.md` (upstream source held whole)
- `context/TAME_CORE.md` (eight foundational commitments)
- `context/TAME_GUIDANCE.md` (Native-6 + other-kinds operational law)
- `external-research/TAME_GUIDANCE.md` (Teacher Reya philosophy)
- `active-designing-2/tame-guidance.md` (perpetuated design synthesis)

## The Eight Commitments

1. **Bounded loops.** Every loop, scanner, and recursion carries a ceiling such
   as `max_steps` or a frame budget. One top-level event loop drives dispatch.
2. **Static memory gardens.** Allocate fixed gardens up front at boot or
   module start, so hot, citizen, and kernel paths stay predictable. A garden
   is the bounded region that `LEXICON.md` defines once.
3. **Explicit bit widths.** Name exact widths (`u8`, `u16`, `u32`, `u64`,
   `i64`). Use `u32` for bounded in-memory indices and lengths, and `u64` for
   wire offsets, conserved ledgers, and clocks.
4. **Paired preconditions and postconditions.** Place at least two assertions
   in every substantive function, each with a short `// invariant:` reason, and
   prove the welcome path and the refusal path in registered bions.
5. **Pure folds inside, thin stewards at the seam.** Express state machines,
   layouts, and ledgers as pure folds, and keep syscalls, crypto primitives,
   and hardware queues in compact stewards.
6. **80 columns and pure 7-bit ASCII.** Hold every source line within 80
   columns of plain 7-bit ASCII (`bion gate_table`, `code_ascii_census`).
7. **Single-screen functions.** Keep a function near 70 lines so one reading
   covers the whole transformation, with calculation separate from I/O.
8. **Measured stamps and canonical words.** Read every version and dated
   filename from the live clock (`grain-ww stamp`), and use canonical terms
   (`bion`, `red`/`reds`, `rung`/`rungs`, `garden`, `buc`, `NALA`).

## Reds First (*Standfast*)

Whenever a bion, compiler check, or review uncovers a fault, own it plainly
as a **`red`**, cure the root cause in code and rules, and add a paired welcome
and refusal proof so that class of fault stays solved (`context/STANDFAST.md`).

## By Language Across the Native-6 Spine

- **Rye (`.rye`).** Choose explicit integer widths and reserve `usize` for
  local slice seams. Use snake_case functions and PascalCase types. Define
  focused `error{...}` unions. Declare `-lc` only where host libc is called.
  Clear ephemeral keys with volatile byte writes verified before scope exit.
- **Glow (`.glow`).** Declare a frame budget (`/!`) at the head of every desk.
  Open inline `::` comments at column 57. Spell the `$` syllable as `buc`
  (`fasbuc`, `lusbuc`, `buccen`, `buccol`). Pair every `?>` guard with a `~|`
  refusal tag in kebab-case. Prove compiler desks at Stage-1 == Stage-2 parity.
- **Rishi (`.rish`).** Invoke processes as argument arrays (`run ["sh" rb src]`)
  so shell metacharacters stay inert, and inspect `.ok`, `.code`, `.out`, and
  `.err` with clear `assert ... else "reason"` messages.
- **Brix, Kyri, and Husk (`.brix`, `.kyri`, `.husk`).** Keep manifests flat,
  order-independent, pure 7-bit ASCII, and within 80 columns using the shared
  `+ <tail>` zero-space continuation rule; lower `.husk` deterministically.
- **Ring-0 targets.** A tripped assertion writes `sifive_test` fail-stop
  `0x0001_3333` (exit 1); `0x5555` (exit 0) stays reserved for welcome paths.

## Review Checklist

- Does each loop, queue, and garden name its ceiling?
- Does each integer name its explicit width?
- Does each function hold two `// invariant:` assertions with reasons?
- Does a refusal witness sit beside every welcome witness in a bion?
- Do all lines fit 80 columns of pure 7-bit ASCII?
- Does a live-clock stamp date each artifact, and does change land additively?

## Commands in a Grain Tree

- `languages/rishi/bin/rishi run tools/witness_all.rish` runs all bions.
- `languages/rishi/bin/rishi run tools/witness/witness_seconds_witness.rish`
  verifies per-bion timing coverage and SHA3-256 skip receipts.
- `grain-ww preflight` checks cross-file integrity and 80 columns.
- `grain-ww stamp` prints the chronological stamp from the live clock.

---

*May every bound stand clear at the door, and may sound structure set creative
craft free.*
