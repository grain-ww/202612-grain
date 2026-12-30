# Clear-Written Glow -- The Living Standard for Human-Readable Code

**Language:** EN
**Stamp:** `20261215.132807` (EST -- Quest `29` Dawn, Orbit `144`, Watch `incense`)
**Voice:** Kyri (Exact Structure) + Reya (Warm Care)
**Style:** Hybrid Canon -- uniting
[TAME Guidance](TAME_GUIDANCE.md),
[`tidyup`](../modules/tidyup/README.md),
[Teacher Style](TEACHER_STYLE.md),
[Radiant Style](RADIANT_STYLE.md), and
[Outreach Style](OUTREACH_STYLE.md)
(`0.0%` prose negation, pure 7-bit ASCII, `<= 80` columns)
**Synced Rule:** Write Clear-Written Glow (context/CLEAR_WRITING.md): plain English kebab-case names, Teacher-at-the-Door :: headers on every file, struct, & ++ arm, <=80 cols, breathing :: lines, & clear refusal sentences.
**Rota Compass:** Run Rota compass audits across Aether, Air, Fire, Water, Earth, and Clear-Written.
**Myofascia Home:** [Tree Root](../README.md) ->
[Context Canons](README.md) ->
[Glow Language](../languages/glow/README.md) ->
[Glow Rune Atlas](../docs-geode/api/runes/README.md) ->
[Quest 29 Reformation](../active-pulp-ww/projects/quest29-clear-written-glow-and-bloom-readability-reformation.md)

---

## 1. Why Clear-Written Glow Exists

Grain's front door promises a computer every citizen can read all the way down
-- from an eighth-grader opening Bloom for the first time to a principal
systems engineer auditing bare-metal silicon. Correctness alone leaves a reader
outside a locked gate when identifiers shrink into cryptic consonant clusters.
**Clear-Written Glow** brings five beloved Grain disciplines into one sunlit
craft:

| Pillar | Gift Brought to Clear-Written Glow |
|---|---|
| **[TAME Guidance](TAME_GUIDANCE.md)** | Explicit compile-time ceilings, pure total folds, bounded loops, and honest units on every value. |
| **[`modules/tidyup/`](../modules/tidyup/README.md)** | `<= 80`-column vertical rhythm, breathing `::` separators, zero trailing spaces, and calm *KonMari* order. |
| **[Teacher Style](TEACHER_STYLE.md)** | Warm *Teacher-at-the-Door* `::` prose explaining what each module guards and why each bound protects real people. |
| **[Radiant Style](RADIANT_STYLE.md)** | `0.0%` prose negation, affirmative phrasing, and names that state what stays true rather than what breaks. |
| **[Outreach Style](OUTREACH_STYLE.md)** | Inviting, plain English words welcoming curious newcomers and veteran craftspeople into one shared room. |

---

## 2. The Six Laws of Clear-Written Glow

1. **Speak Real English Words.** Name structs, fields, parameters, and local
   bindings with clear English words (`report`, `score`, `notes`, `cols`,
   `arms`, `hash`, `bridge`, `rate`, `stems`, `tiles`, `frames`). Retire
   cryptic consonant clusters (`bnc-st`, `msb`, `stm`, `til`, `ndg`, `pbn`).
2. **Keep Structs Crisp (`<= 5` Real Words Inside `80` Columns).** Cohesive
   `4`-to-`5`-field structs fit cleanly inside `80` columns using whole English
   words everywhere, eliminating the temptation to crush names into shorthand.
3. **Place a Teacher at Every Door (`::` Headers).** Open every `.glow` file
   with a warm plain-English header stating its real-world job. Place a clear
   `::` guide above every `+$` struct (naming field units) and every `++` arm
   (explaining inputs, invariants, and return value).
4. **Write Kind, Self-Explaining Refusal Tags.** Every `~|` refusal label reads
   like a clear sentence a student immediately understands
   (`'sample-rate-must-equal-48000-hz'`, `'handle-must-stay-under-15-chars'`).
5. **Name Intermediate Steps Gently & Keep Byte-Exact Mirror-Rye Parity.** Give
   clear names to multi-step expressions (`=/ total-refusals=@ud ...`) inside
   `80` columns so both `.glow` and lowered Mirror-Rye (`rye/*.rye`) stay joyful
   to read with identical zero-heap bare-metal speed.
6. **Verify Through the Rota Compass (`Clear-Written`).** Every Fixed Sky and
   movement review checks all six Rota Compass bearings: **Aether**, **Air**,
   **Fire**, **Water**, **Earth**, and **`Clear-Written`**.

---

## 3. Side-by-Side Example: Cryptic Shorthand vs Clear-Written Glow

Before (terse consonant-cluster shorthand that hides meaning from a Bloom learner):

```glow
+$ rlcd-br [hz=@ud fps=@ud shm=@ud stm=@ud til=@ud frm=@ud d=@ud]
++ step-frame
|= [b=rlcd-br stm=@ud samp=@ud til=@ud]
~| 'frame-stems-over-64'
?> (lte stm 64)
```

After (**Clear-Written Glow** -- welcoming both an eighth-grader and a kernel
architect inside `<= 80` columns while lowering to the exact same machine code):

```glow
:: Carry RLCD studio bridge state:
::   rate  : studio audio sample rate locked at 48,000 Hz
::   stems : active Resonance studio tracks [1..64]
::   tiles : active Conifer tiling slots [1..16]
::   frame : total paced 60 Hz frames delivered so far
::   hash  : deterministic rolling integrity digest
+$ studio [rate=@ud stems=@ud tiles=@ud frame=@ud hash=@ud]
::
:: Advance one 800-sample studio frame while holding track and tile ceilings.
++ step-studio-frame
|= [state=studio stems=@ud samples=@ud tiles=@ud]
~| 'audio-stems-exceed-64-track-ceiling'
?> (lte stems 64)
```

---

## 4. The Six-Point Rota Compass Checklist (With `Clear-Written`)

Every Orbit audit and Fixed Sky self-check-in verifies six bearings:

1. **Aether (Purpose):** One shared value model, pure folds, citizen custody.
2. **Air (Naming):** Plain functional Comlink filenames, chronological stamps.
3. **Fire (Metal & TAME):** Explicit bounds, zero climbs, red gates healed first.
4. **Water (Voice & Hospitality):** Radiant `0.0%` negation, 7-bit ASCII, Civic Glasswall.
5. **Earth (Rooms & Seed):** Clean `ww` separation, `0` broken links, `15`-beat harvest.
6. **Clear-Written (Readability):** Real English Glow identifiers, cohesive structs, Teacher-at-the-Door `::` headers, self-explaining refusal sentences, and synchronized Geode/Bloom guides (`modules/tidyup/`).

---

## 5. Return Home & Related Canons

- [Tree Root (`README.md`)](../README.md) &middot; [Context Canons](README.md) &middot; [TAME Guidance](TAME_GUIDANCE.md) &middot; [Teacher Style](TEACHER_STYLE.md)
- [Radiant Style](RADIANT_STYLE.md) &middot; [Outreach Style](OUTREACH_STYLE.md) &middot; [`modules/tidyup/`](../modules/tidyup/README.md) &middot; [Glow Rune Atlas](../docs-geode/api/runes/README.md)
