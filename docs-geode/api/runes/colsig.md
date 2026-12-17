# Glow Rune `:~` (`colsig`) -- Null-terminated tuple list

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `26/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `col`](families/col.md) -> [`:~` `colsig`](colsig.md)
**Rune Ring (26/48):** Prev: [`:^` `colket`](colket.md) | Next: [`%-` `cenhep`](cenhep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `:~` |
| Spoken Name | `colsig` |
| Parent Family | [`:` `col`](families/col.md) (tuple / cell constructors) |
| Status | **live** |
| Arity / Shape | `elem+ ==` |
| Summary | Null-terminated tuple list |
| TAME Rye Lowering | `[_]Elem{ ... }` |
| Parser Stage | [`list`](../../../languages/glow/rune_list.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Constructs a static null-terminated tuple list closed by `==`, lowering to a
fixed-size Rye array `[_]Elem{ ... }` with compile-time length bounds.

---

## 3. Idiomatic Glow Example & Runes Used

```text
++  seeds
  ^-  (list @u32)
  :~  15  75  375
  ==
```

**Runes linked in this example:** [`++` (`luslus`)](luslus.md), [`^-` (`kethep`)](kethep.md), [`:~` (`colsig`)](colsig.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `[_]Elem{ ... }`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`col`)

- **Parent Family:** [`:` `col` -- tuple / cell constructors](families/col.md)
- **Same-Family Siblings (3):** [`:-` (`colhep`)](colhep.md), [`:+` (`collus`)](collus.md), [`:^` (`colket`)](colket.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`?~`](wutsig.md) | [`wutsig`](wutsig.md) | [`wut`](families/wut.md) | Unit / optional branch |
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_list.rye`](../../../languages/glow/rune_list.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`:~` `colsig`)

Align each item in a `:~` bounded tuple list on its own clean line when writing
more than three entries and close visibly with `==` so Bloom readers count the
exact fixed sequence immediately ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `col`](families/col.md) -> [`:~` `colsig`](colsig.md)
**Rune Ring (26/48):** Prev: [`:^` `colket`](colket.md) | Next: [`%-` `cenhep`](cenhep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
