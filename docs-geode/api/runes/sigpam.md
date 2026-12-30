# Glow Rune `~&` (`sigpam`) -- Pure Basin debug trace

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `44/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `sig`](families/sig.md) -> [`~&` `sigpam`](sigpam.md)
**Rune Ring (44/48):** Prev: [`;;` `micmic`](micmic.md) | Next: [`~|` `sigbar`](sigbar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `~&` |
| Spoken Name | `sigpam` |
| Parent Family | [`~` `sig`](families/sig.md) (pure traces & intrinsics) |
| Status | **live** |
| Arity / Shape | `label expr` |
| Summary | Pure Basin debug trace |
| TAME Rye Lowering | `basin_trace(label, val)` |
| Parser Stage | [`trace_trail`](../../../languages/glow/front/trace_trail.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Emits a pure structured diagnostic trace record `(label, expr)` to the Basin
trace sink while returning `expr` unchanged. Keeps observability deterministic
and pure during assay and debugging.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  n=@u64
^-  @u64
~&  %step-count
(add n 1)
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`~&` (`sigpam`)](sigpam.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `basin_trace(label, val)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`sig`)

- **Parent Family:** [`~` `sig` -- pure traces & intrinsics](families/sig.md)
- **Same-Family Siblings (2):** [`~|` (`sigbar`)](sigbar.md), [`~%` (`sigcen`)](sigcen.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`!:`](zapcol.md) | [`zapcol`](zapcol.md) | [`zap`](families/zap.md) | Enable line:col trail |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/front/trace_trail.rye`](../../../languages/glow/front/trace_trail.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`~&` `sigpam`)

Give every `~&` Basin debug trace a plain-English label (`'shard-after-split'`,
`'ring-depth'`) so Bloom eighth-graders follow live values like a gentle study
notebook ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `sig`](families/sig.md) -> [`~&` `sigpam`](sigpam.md)
**Rune Ring (44/48):** Prev: [`;;` `micmic`](micmic.md) | Next: [`~|` `sigbar`](sigbar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
