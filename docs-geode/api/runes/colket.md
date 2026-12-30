# Glow Rune `:^` (`colket`) -- Construct 4-tuple (quad)

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `25/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `col`](families/col.md) -> [`:^` `colket`](colket.md)
**Rune Ring (25/48):** Prev: [`:+` `collus`](collus.md) | Next: [`:~` `colsig`](colsig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `:^` |
| Spoken Name | `colket` |
| Parent Family | [`:` `col`](families/col.md) (tuple / cell constructors) |
| Status | **live** |
| Arity / Shape | `a b c d` |
| Summary | Construct 4-tuple (quad) |
| TAME Rye Lowering | `Quad{ a, b, c, d }` |
| Parser Stage | [`quad`](../../../languages/glow/rune_quad.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Constructs a static 4-tuple (quad) `[a b c d]` for compact four-field
coordinates, bounds rectangles, or RGBA cells.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  [x=@u32 y=@u32 w=@u32 h=@u32]
^-  [@u32 @u32 @u32 @u32]
:^  x  y  w  h
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`:^` (`colket`)](colket.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `Quad{ a, b, c, d }`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`col`)

- **Parent Family:** [`:` `col` -- tuple / cell constructors](families/col.md)
- **Same-Family Siblings (3):** [`:-` (`colhep`)](colhep.md), [`:+` (`collus`)](collus.md), [`:~` (`colsig`)](colsig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`%*`](centar.md) | [`centar`](centar.md) | [`cen`](families/cen.md) | Update record fields |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_quad.rye`](../../../languages/glow/rune_quad.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`:^` `colket`)

When four values belong together across multiple arms, consider a named `+$`
struct with plain-English fields alongside `:^` quads so Bloom readers see each
field's meaning directly by name
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#184`](../../architecture/clear-written-glow-zero-cryptic-repo-wide.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `col`](families/col.md) -> [`:^` `colket`](colket.md)
**Rune Ring (25/48):** Prev: [`:+` `collus`](collus.md) | Next: [`:~` `colsig`](colsig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
