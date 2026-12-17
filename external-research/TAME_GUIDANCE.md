# TAME Guidance -- Philosophy, Safety, Performance, and Craft

*The living coding philosophy of Grain -- safety, performance, and developer
experience, in that order.*

**Language:** EN
**Stamp:** `20261205.194800` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- the mechanical bounds are verified by
registered bions on metal; the order of design values is our living stance,
reimagined at the fund 870 behind walk-back nib `f5cba78a`)

---

## The Unified Five-Layer TAME Document Stack

One discipline flows cleanly across five coordinated layers (honoring
TigerBeetle's upstream craft held whole in
[`../gratitude/TIGER_STYLE.md`](../gratitude/TIGER_STYLE.md)):

- **Layer 0 -- Lineage Source:** [`../gratitude/TIGER_STYLE.md`](../gratitude/TIGER_STYLE.md)
  holds TigerBeetle's original style guide whole with gratitude.
- **Layer 1 -- Canonical Rule:** [`../context/TAME_CORE.md`](../context/TAME_CORE.md)
  states the eight aerospace and Tiger-rooted commitments plus Grain's two
  house commitments (`80`-column width and the Native-6 Spine).
- **Layer 2 -- Keyboard Law:** [`../context/TAME_GUIDANCE.md`](../context/TAME_GUIDANCE.md)
  gives concrete rules for **Rye**, **Glow**, **Husk**, **Brix**, **Kyri**,
  **Rishi**, and the standing metal censuses.
- **Layer 3 -- Voiced Essay:** this page speaks the *why* behind the craft in
  warm Teacher Reya voice.
- **Layer 4 -- Perpetuated Design Twin:**
  [`../active-designing-2/tame-guidance.md`](../active-designing-2/tame-guidance.md)
  distills five elder `active-designing/` TAME studies onto the living
  `language and runes` shelf.
- **Layer 5 -- Agent Doors:** [`../skills/grain-tame/SKILL.md`](../skills/grain-tame/SKILL.md)
  and the paired Fire rule cards carry TAME directly into every agent turn.

Read this essay for *why* TAME feels calm and joyful. Read
`context/TAME_GUIDANCE.md` at the keyboard for *what to prove*.

---

## 1. What TAME Guidance Is

TAME Guidance is how we write software across Grain's Native-6 Spine
(`languages/rye/`, `glow/`, `husk/`, `brix/`, `kyri/`, `rishi/`). It joins
aerospace precision with human warmth: limits, paired invariants, and explicit
bit widths keep their sharp edges because that sharpness keeps citizens safe.
Everything else leads with what stands true, in one clear voice.

Style is design all the way down. We hold three design goals in strict order:
**safety, performance, and developer experience**. All three harmonize. The
calming question for every change is simple: *does this make our system safer,
faster, and clearer to read?*

> We pursue understanding first, and style follows it home. Where understanding
> is full, clean style already stands there.

---

## 2. Correctness Ahead of Rescue

We build so entire classes of failure become unrepresentable up front, rather
than shipping fragile shortcuts and chasing fires later. Static gardens,
explicit integer widths, bounded loops, and explicit `FrameBudget` headers
all serve one quiet goal: state what must hold at the door, and let both
compiler and runtime refuse every invalid state by name.

An assertion is a promise we keep and check on real metal. When a surprise
appears, we meet it calmly under **Standfast**
([`../context/STANDFAST.md`](../context/STANDFAST.md)): name it a **`red`**,
cure the root cause in code and rules, and pair a welcome proof with a refusal
proof so that whole class of fault stays closed forever.

This order of thought pairs naturally with **Radiant Style**
([`../context/RADIANT_STYLE.md`](../context/RADIANT_STYLE.md)): our words
point care toward design, preparation, and verified invariants, right where
leverage lives.

---

## 3. Simplicity Earned Up Front

Simplicity is a prize we earn through patient revision. Spending an hour of
clear thinking at the whiteboard buys years of quiet, reliable operation in
production. We keep a **zero technical debt** posture: we ship smaller, solid
surfaces whose bounds hold on metal rather than wide, unverified surfaces.

---

## 4. Safety -- Bounds, Widths, and Paired Invariants

Good rules act like a pilot's checklist: snug at first, then second nature.

- **Keep control flow flat and linear.** Replace unbounded recursion with
  explicit iterative stacks and bounded loops (`while` in Rye, `|-` in Glow),
  so every step terminates inside a known ceiling.
- **Name a limit on everything.** Every array, queue, garden, buffer, and
  retry counter declares its static cap up front. Long-running event loops
  (`Caravan`, `Aurora`) declare their steady dispatch role plainly.
- **Use explicitly sized integers.** Pick `u8`, `u16`, `u32`, `u64`, and `i64`
  deliberately -- `u32` for bounded in-memory counts and geometry, `u64` for
  wire offsets, conserved ledgers, and live chronological stamps. Reserve
  `usize` solely at immediate Zig slice seams (`tools/rye/tame_usize_audit.rye`),
  pairing every `@intCast` with a narrow `assert`.
- **Place paired assertions everywhere.** Aim for two or more explicit
  `// invariant:` assertions per substantive function. Split compound checks
  into separate `assert(a); assert(b);` statements so any refusal pinpoints its
  exact half. Verify data ahead of writing and again on readback.
- **Fail loudly on bare metal.** On freestanding RISC-V targets (`terrarium/`,
  `blazepod/`, `modules/aurora/`), tripped assertions write `sifive_test`
  **`0x0001_3333`** (exit `1`), held across all `44/44` stages by
  `bion terrarium_fail_word`.

---

## 5. Performance -- Design at the Napkin First

Think about memory, disk, network, and CPU budgets during design rather than
after profiling. Batch work cleanly, allocate static gardens (`Tally`) up front
at startup, compute and validate variables right beside their use, and let
content-addressed receipts (`rye key`, `witness_seconds`, `Blaze`) skip
repeated unchanged work while keeping orbit-close laps complete.

---

## 6. Developer Experience -- 80 Columns, Single-Screen Craft, Native-6 Spine

Grain intentionally extends upstream Tiger Style with two house commitments:

1. **80-column hard width and pure 7-bit ASCII.** Every `.rye`, `.glow`,
   `.rish`, `.brix`, `.kyri`, and `.husk` file fits cleanly within `80`
   columns (with `.glow` inline `::` notes anchored at column `57`), enabling
   side-by-side splits on every terminal and held mechanically by
   `bion gate_table` and `bion code_ascii_census`.
2. **The Native-6 Spine with Rishi orchestration.** Author pure folds in
   **Glow** (48 runes unified on the `$` -> `buc` syllable: `fasbuc`, `lusbuc`,
   `buccen`, `buccol`), compact metal stewards in **Rye**, declarative data in
   **Brix** / **Kyri** (shared `+ <tail>` zero-space continuation), structural
   prose in **Husk**, and witness orchestration in **Rishi** (`.rish`), keeping
   supporting POSIX fixture scripts bounded under `bion orphan_meter_census`
   and `bion root_walk_census`.
3. **Single-screen functions and honest names.** Keep functions near `70` lines
   so one screen reveals the full transformation, use canonical Grain terms
   (`bion`, `red`/`reds`, `rung`/`rungs`, `garden`, `NALA`), and explain the
   human and physical *why* beside every bound.

---

*May clear bounds, honest metal proofs, and warm craft carry every tool we
build across decades.*
