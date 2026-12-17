# Glow Rune `:+` (`collus`) -- Construct 3-tuple (triple)

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `24/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `col`](families/col.md) -> [`:+` `collus`](collus.md)
**Rune Ring (24/48):** Prev: [`:-` `colhep`](colhep.md) | Next: [`:^` `colket`](colket.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `:+` |
| Spoken Name | `collus` |
| Parent Family | [`:` `col`](families/col.md) (tuple / cell constructors) |
| Status | **live** |
| Arity / Shape | `a b c` |
| Summary | Construct 3-tuple (triple) |
| TAME Rye Lowering | `Triple{ a, b, c }` |
| Parser Stage | [`triple`](../../../languages/glow/rune_triple.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Constructs a static 3-tuple (triple) `[a b c]` in a single flat layout,
lowering directly to `Triple{ a, b, c }` in Rye.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  [x=@u32 y=@u32 z=@u32]
^-  [@u32 @u32 @u32]
:+  x  y  z
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`:+` (`collus`)](collus.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `Triple{ a, b, c }`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`col`)

- **Parent Family:** [`:` `col` -- tuple / cell constructors](families/col.md)
- **Same-Family Siblings (3):** [`:-` (`colhep`)](colhep.md), [`:^` (`colket`)](colket.md), [`:~` (`colsig`)](colsig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`%^`](cenket.md) | [`cenket`](cenket.md) | [`cen`](families/cen.md) | Call gate with 3-tuple |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_triple.rye`](../../../languages/glow/rune_triple.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`:+` `collus`)

Keep `:+` triples crisp and self-evident (`:+ start stop hash`), naming each
component in the arm's `::` header so Bloom learners read every tuple position
with full confidence ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `col`](families/col.md) -> [`:+` `collus`](collus.md)
**Rune Ring (24/48):** Prev: [`:-` `colhep`](colhep.md) | Next: [`:^` `colket`](colket.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
