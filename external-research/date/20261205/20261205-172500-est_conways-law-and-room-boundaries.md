# Conway's Law and Room Boundaries -- Own-Voice Summary

**Language:** EN
**Stamp:** `20261205.172500` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant)
**Style:** `0.0%` prose negation (`radiant_zero_neg_check`), pure 7-bit ASCII,
`<= 80` columns, public-seed-safe
**Status:** Landed, research for understanding -- own-voice synthesis naming
its published source with zero quoted copyrighted passages
([`TWO_ROOMS`](../../../context/TWO_ROOMS.md))
**Source:** Melvin E. Conway, *"How Do Committees Invent?"*, *Datamation*,
Vol. 14, Issue 4 (April 1968), pp. 28-31

---

## Why This Exploration Stands Here

Whenever a codebase splits into modules, rings, or parallel agent lanes, the
social shape of the team quietly writes itself into the dependency graph.
This summary states Melvin Conway's core observation in Grain's own voice and
connects it to the mechanical boundaries already running on Oregon metal.

---

## Core Observation (Own-Voice Synthesis)

In April 1968, Melvin Conway observed a structural homomorphism between any
design organization and the artifact it builds: **an organization produces
designs whose interface boundaries mirror the organization's own communication
lines.**

Three practical consequences follow directly from Conway's argument:

1. **Every module boundary reflects a handoff.** When two teams or two agent
   lanes coordinate across an explicit contract, the software develops a clean
   seam at that exact boundary. When one group shares everything informally,
   modules tangle across layers.
2. **Splitting or merging rooms reshapes software.** Re-seating a folder or
   changing who owns a file changes which dependencies stay effortless and
   which dependencies stand visible at the door.
3. **Deliberate Inverse Architecture works.** Choosing clear room ownership,
   one-way ring rules, and narrow data formats ahead of writing code steers
   the software graph toward simplicity before entanglement begins.

---

## How Grain Applies Conway's Insight on Metal

| Conway Principle | Concrete Grain Mechanism | Standing Witness |
| --- | --- | --- |
| Explicit interface seams | Six-language Spine (`languages/`) beneath five numbered Rings (`modules/README.md`) | `spindle ring_census` (`0` climbing links across `34` rooms) |
| One room, one body of work | Split `modules/pond/` (Ring 1 sandbox) from `modules/pond/apps/` (Ring 4 shells) and gave each room one home `README.md` | `spindle link_census` & `spindle ring_doors_hub` |
| Disjoint lane ownership | Parallel Calfive lanes lease disjoint path masks before editing; overlapping ownership refuses by name | `spindle lane_fold` (`13,502` verified states) |
| One-way vocabulary & data | Immutable `.kyri` boundary records separate registry data (`tools/witness/registry.kyri`) from runner code | `spindle registry_parity` (`280` spindles) |

---

## Companion Readings on This Shelf

- [`../../TAME_GUIDANCE.md`](../../TAME_GUIDANCE.md) -- voiced TAME style
  canon linking directly to [`../../../context/TAME_CORE.md`](../../../context/TAME_CORE.md)
- [`../../../gratitude/Systemantics.md`](../../../gratitude/Systemantics.md) --
  John Gall's law of growing complex systems from simpler working ones
- [`../../../gratitude/SimpleMadeEasy.md`](../../../gratitude/SimpleMadeEasy.md)
  -- Rich Hickey on single-stranded simplicity over braided convenience

---

*Design the rooms with care, and the architecture follows them home.*
