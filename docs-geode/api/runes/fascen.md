# Glow Rune `/%` (`fascen`) -- Pin .brix course

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `35/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/%` `fascen`](fascen.md)
**Rune Ring (35/48):** Prev: [`/$` `fasbuc`](fasbuc.md) | Next: [`/~` `fassig`](fassig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `/%` |
| Spoken Name | `fascen` |
| Parent Family | [`/` `fas`](families/fas.md) (Sheaf imports & pins) |
| Status | **live** |
| Arity / Shape | `course-name` |
| Summary | Pin .brix course |
| TAME Rye Lowering | `brix_pin_course(name)` |
| Parser Stage | [`sheaf_resolve`](../../../languages/glow/sheaf/sheaf_resolve.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Pins a named `.brix` dependency course in the module header so Sheaf locks the
exact build closure and chronological stamp contract ahead of lowering.

---

## 3. Idiomatic Glow Example & Runes Used

```text
/%  tally-core
/+  tally-fold
++  run  |=  n=@u64  ^-  @u64  %-  tally-fold  n
```

**Runes linked in this example:** [`/%` (`fascen`)](fascen.md), [`/+` (`faslus`)](faslus.md), [`++` (`luslus`)](luslus.md), [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`%-` (`cenhep`)](cenhep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `brix_pin_course(name)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`fas`)

- **Parent Family:** [`/` `fas` -- Sheaf imports & pins](families/fas.md)
- **Same-Family Siblings (6):** [`/+` (`faslus`)](faslus.md), [`/-` (`fashep`)](fashep.md), [`/=` (`fastis`)](fastis.md), [`/*` (`fastar`)](fastar.md), [`/$` (`fasbuc`)](fasbuc.md), [`/~` (`fassig`)](fassig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`\|%`](barcen.md) | [`barcen`](barcen.md) | [`bar`](families/bar.md) | Multi-arm module core |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/sheaf/sheaf_resolve.rye`](../../../languages/glow/sheaf/sheaf_resolve.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Companion Geode doc (Chronological `.brix` stamps (`YYYYMMDD.HHMMSS`)): [`docs-geode/api/chronological-versioning.md`](../../../docs-geode/api/chronological-versioning.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`/%` `fascen`)

Group `/%` course pins right beneath `/!` frame budgets and add a short `::`
note stating which `.brix` course provides the module's verified dependencies
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/%` `fascen`](fascen.md)
**Rune Ring (35/48):** Prev: [`/$` `fasbuc`](fasbuc.md) | Next: [`/~` `fassig`](fassig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
