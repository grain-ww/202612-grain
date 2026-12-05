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
  grain-stamp: "20261201.152503"
---

# Grain TAME -- Bounded, Deterministic, Human-Readable Code

TAME gives every program a memory footprint, an execution ceiling, and an error
boundary that a witness verifies on metal ahead of deployment to a citizen's
pocket, a pilot's seat, or a civic server. Full canon: `context/TAME_CORE.md`
and `context/TAME_GUIDANCE.md` in the Grain tree.

## The Eight Commitments

1. **Bounded loops.** Every loop, scanner, and recursion carries a ceiling such
   as `max_steps` or a frame budget. One top-level event loop drives dispatch.
2. **Static memory gardens.** Allocate fixed gardens up front at boot or
   module start, so hot, citizen, and kernel paths stay predictable. A garden
   is the bounded region that `LEXICON.md` defines once.
3. **Explicit bit widths.** Name exact widths (`u8`, `u16`, `u32`, `u64`,
   `i64`). Use `u32` for bounded in-memory indices and lengths, and `u64` for
   wire offsets, conserved ledgers, and clocks.
4. **Paired preconditions and postconditions.** Place at least two assertions in
   every substantive function, each with a short `// invariant:` reason, and
   prove the welcome path and the refusal path in selftests.
5. **Pure folds inside, thin stewards at the seam.** Express state machines,
   layouts, and ledgers as pure folds, and keep syscalls, crypto primitives, and
   hardware queues in compact stewards.
6. **80 columns and 7-bit ASCII.** Hold every source line within 80 columns of
   plain ASCII.
7. **Single-screen functions.** Keep a function near 70 lines so one reading
   covers the whole transformation, with calculation separate from I/O.
8. **Measured stamps.** Read every version and dated filename from the live
   clock (`grain-ww stamp`), so newer releases carry larger stamps.

## Reds First

Whenever a witness, compiler check, or review uncovers a fault, own it plainly,
cure the root cause in the code and the rules, and add a paired welcome and
refusal test so the whole class of fault stays solved. A red repairs before any
new surface lands. The standing posture is called Standfast
(`context/STANDFAST.md`).

## Nine Universal Habits

1. State invariants ahead of code: capacities, conservation laws, ownership.
2. Keep control flow flat, linear, and traceable from top to bottom.
3. Share the human and physical reason in a brief `// invariant:` comment.
4. Grow APIs additively (Evergrow): keep callers whole, add richer options
   beside defaults, and archive elders on the steward's word.
5. Share one value model across manifests, tables, and wire frames.
6. Phrase invariants affirmatively, as in
   `assert(len <= max_cap and seats_yes >= 243)`.
7. Declare each binding where it is computed, and keep mutable state local.
8. Pass capacities, policies, and keys visibly at the call site.
9. Generate or cross-verify reference tables from source, so code and
   documentation agree.

## By Language

- **Rye (`.rye`).** Choose widths deliberately and reserve `usize` for local
  slice indexing. Use snake_case functions and PascalCase types. Define focused
  `error{...}` sets so callers handle each refusal by name. Clear ephemeral
  keys with volatile byte writes verified before scope exit.
- **Glow (`.glow`).** Declare a frame budget (`/!`) at the head of every desk.
  Open inline `::` comments at column 57. Pair every `?>` guard with a `~|`
  refusal tag in kebab-case. Verify compiler desks by stage-1 and stage-2
  fixed-point parity.
- **Rishi (`.rish`).** Invoke processes as argument arrays (`run ["sh" rb src]`)
  so shell metacharacters stay inert, and inspect `.ok`, `.code`, `.out`, and
  `.err` with a clear `assert ... else "reason"`.
- **Brix and Kyri (`.brix`, `.kyri`).** Keep manifests flat, order-independent,
  and line-oriented (`key value`), within 80 columns. Ship clean defaults as
  templates and keep personal overrides local.
- **Ring-0 targets.** A tripped assertion writes the fail-stop code
  `0x0001_3333` (exit 1), and the pass code `0x5555` is reserved for success.

## Review Checklist

- Does each loop, queue, and garden name its ceiling?
- Does each integer name its width?
- Does each function hold two invariants with reasons?
- Does a refusal witness sit beside every welcome witness?
- Do all lines fit 80 columns of ASCII?
- Does each comment say why a bound stands where it does?
- Does a stamp measured from the live clock date each artifact?
- Does the change land additively (offer more, require less)?

## Commands in a Grain Tree

- `languages/rishi/bin/rishi run tools/witness_all.rish` runs every witness.
- `grain-ww preflight` checks cross-file integrity and 80 columns.
- `grain-ww stamp` prints the chronological stamp from the live clock.

---

*May every bound stand clear at the door, and may sound structure set creative
craft free.*
