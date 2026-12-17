# Glow Rune `~|` (`sigbar`) -- Static refusal trail

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `45/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `sig`](families/sig.md) -> [`~|` `sigbar`](sigbar.md)
**Rune Ring (45/48):** Prev: [`~&` `sigpam`](sigpam.md) | Next: [`~%` `sigcen`](sigcen.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `~\|` |
| Spoken Name | `sigbar` |
| Parent Family | [`~` `sig`](families/sig.md) (pure traces & intrinsics) |
| Status | **live** |
| Arity / Shape | `cord expr` |
| Summary | Static refusal trail |
| TAME Rye Lowering | `refusal_trail(cord)` |
| Parser Stage | [`trace_trail`](../../../languages/glow/front/trace_trail.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`glow_to_rye_emitter`](../../../languages/glow/mill/glow_to_rye_emitter.rye) |

---

## 2. Purpose & TAME Semantics

Attaches a static cord breadcrumb to the refusal trail if the body triggers a
guard failure (`?>`, `?<`, or `!!`), lowering to a zero-allocation
`refusal_trail(cord)` annotation.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  n=@u32
^-  @u32
~|  'nonzero-bound'
?>  (gt n 0)
n
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`~|` (`sigbar`)](sigbar.md), [`?>` (`wutgar`)](wutgar.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `refusal_trail(cord)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`sig`)

- **Parent Family:** [`~` `sig` -- pure traces & intrinsics](families/sig.md)
- **Same-Family Siblings (2):** [`~&` (`sigpam`)](sigpam.md), [`~%` (`sigcen`)](sigcen.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |
| [`?<`](wutgal.md) | [`wutgal`](wutgal.md) | [`wut`](families/wut.md) | Negative assertion guard |
| [`!:`](zapcol.md) | [`zapcol`](zapcol.md) | [`zap`](families/zap.md) | Enable line:col trail |
| [`!!`](zapzap.md) | [`zapzap`](zapzap.md) | [`zap`](families/zap.md) | Unreachable refusal |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/front/trace_trail.rye`](../../../languages/glow/front/trace_trail.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/glow_to_rye_emitter.rye`](../../../languages/glow/mill/glow_to_rye_emitter.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`~|` `sigbar`)

Spell every `~|` refusal cord as a plain kebab-case diagnosis
(`'zero-shards'`, `'session-expired'`, `'ring-full-backpressure'`) so every
refusal teaches the reader what rule held firm
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `sig`](families/sig.md) -> [`~|` `sigbar`](sigbar.md)
**Rune Ring (45/48):** Prev: [`~&` `sigpam`](sigpam.md) | Next: [`~%` `sigcen`](sigcen.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
