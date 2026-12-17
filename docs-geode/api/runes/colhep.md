# Glow Rune `:-` (`colhep`) -- Construct 2-tuple (pair)

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `23/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `col`](families/col.md) -> [`:-` `colhep`](colhep.md)
**Rune Ring (23/48):** Prev: [`?|` `wutbar`](wutbar.md) | Next: [`:+` `collus`](collus.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `:-` |
| Spoken Name | `colhep` |
| Parent Family | [`:` `col`](families/col.md) (tuple / cell constructors) |
| Status | **live** |
| Arity / Shape | `a b` |
| Summary | Construct 2-tuple (pair) |
| TAME Rye Lowering | `Pair{ .p = a, .q = b }` |
| Parser Stage | [`cell`](../../../languages/glow/rune_cell.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Constructs a static 2-tuple (pair) `[a b]`. Serves as the foundational cell
constructor across Glow records, `[product next-state]` door returns, and
2-argument gate samples.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  [k=@u64 v=@u64]
^-  [@u64 @u64]
:-  k  v
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`:-` (`colhep`)](colhep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `Pair{ .p = a, .q = b }`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`col`)

- **Parent Family:** [`:` `col` -- tuple / cell constructors](families/col.md)
- **Same-Family Siblings (3):** [`:+` (`collus`)](collus.md), [`:^` (`colket`)](colket.md), [`:~` (`colsig`)](colsig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`=^`](tisket.md) | [`tisket`](tisket.md) | [`tis`](families/tis.md) | Thread [prod next_st] |
| [`%+`](cenlus.md) | [`cenlus`](cenlus.md) | [`cen`](families/cen.md) | Call gate with 2-tuple |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_cell.rye`](../../../languages/glow/rune_cell.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`:-` `colhep`)

Use `:-` pairs for tight two-value returns such as `[product next-state]` and
document the pair order in the arm's one-line `::` Teacher-at-the-Door header
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#185`](../../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `col`](families/col.md) -> [`:-` `colhep`](colhep.md)
**Rune Ring (23/48):** Prev: [`?|` `wutbar`](wutbar.md) | Next: [`:+` `collus`](collus.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
