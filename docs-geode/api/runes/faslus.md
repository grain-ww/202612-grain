# Glow Rune `/+` (`faslus`) -- Import pure gate or fold

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `15/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/+` `faslus`](faslus.md)
**Rune Ring (15/48):** Prev: [`--` `hephep`](hephep.md) | Next: [`?:` `wutcol`](wutcol.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `/+` |
| Spoken Name | `faslus` |
| Parent Family | [`/` `fas`](families/fas.md) (Sheaf imports & pins) |
| Status | **live** |
| Arity / Shape | `gate-name+` |
| Summary | Import pure gate or fold |
| TAME Rye Lowering | `const gate = @import(...)` |
| Parser Stage | [`sheaf_resolve`](../../../languages/glow/sheaf/sheaf_resolve.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Imports one or more pure Glow gates or folds from the Sheaf library graph at
compile time. Sheaf resolves the exact module path and pins its content digest
before Mill emits `@import(...)`.

---

## 3. Idiomatic Glow Example & Runes Used

```text
/+  tally-fold, math-bounds
|=
  n=@u64
^-  @u64
%-  tally-fold  n
```

**Runes linked in this example:** [`/+` (`faslus`)](faslus.md), [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`%-` (`cenhep`)](cenhep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `const gate = @import(...)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`fas`)

- **Parent Family:** [`/` `fas` -- Sheaf imports & pins](families/fas.md)
- **Same-Family Siblings (6):** [`/-` (`fashep`)](fashep.md), [`/=` (`fastis`)](fastis.md), [`/*` (`fastar`)](fastar.md), [`/$` (`fasbuc`)](fasbuc.md), [`/%` (`fascen`)](fascen.md), [`/~` (`fassig`)](fassig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`%-`](cenhep.md) | [`cenhep`](cenhep.md) | [`cen`](families/cen.md) | Call gate with 1 sample |
| [`%+`](cenlus.md) | [`cenlus`](cenlus.md) | [`cen`](families/cen.md) | Call gate with 2-tuple |
| [`\|%`](barcen.md) | [`barcen`](barcen.md) | [`bar`](families/bar.md) | Multi-arm module core |
| [`++`](luslus.md) | [`luslus`](luslus.md) | [`lus`](families/lus.md) | Named computation arm |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/sheaf/sheaf_resolve.rye`](../../../languages/glow/sheaf/sheaf_resolve.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Companion Geode doc (Chronological module contracts and Sheaf verification): [`docs-geode/api/chronological-versioning.md`](../../../docs-geode/api/chronological-versioning.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`/+` `faslus`)

List `/+` pure gate imports directly at the top of the file right beside `/-`
shape imports so every reader immediately sees the full dependency map of the
module ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/+` `faslus`](faslus.md)
**Rune Ring (15/48):** Prev: [`--` `hephep`](hephep.md) | Next: [`?:` `wutcol`](wutcol.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
