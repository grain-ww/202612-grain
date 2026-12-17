# Glow Rune `^-` (`kethep`) -- Checked type cast

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `4/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `ket`](families/ket.md) -> [`^-` `kethep`](kethep.md)
**Rune Ring (4/48):** Prev: [`$:` `buccol`](buccol.md) | Next: [`=/` `tisfas`](tisfas.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `^-` |
| Spoken Name | `kethep` |
| Parent Family | [`^` `ket`](families/ket.md) (explicit type casts) |
| Status | **live** |
| Arity / Shape | `mold expr` |
| Summary | Checked type cast |
| TAME Rye Lowering | `@as(Mold, expr)` |
| Parser Stage | [`cast`](../../../languages/glow/rune_cast.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`glow_to_rye_emitter`](../../../languages/glow/mill/glow_to_rye_emitter.rye) |

---

## 2. Purpose & TAME Semantics

Asserts at compile time that an expression conforms to a target mold. Glow
Assay verifies exact compatibility ahead of emitting `@as(Mold, expr)` in Rye,
catching shape drift before code reaches metal.

---

## 3. Idiomatic Glow Example & Runes Used

```text
++  double
  |=  n=@u64
  ^-  @u64
  (add n n)
```

**Runes linked in this example:** [`++` (`luslus`)](luslus.md), [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `@as(Mold, expr)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`ket`)

- **Parent Family:** [`^` `ket` -- explicit type casts](families/ket.md)
- **Family Note:** `^-` (`kethep`) is the sole live digraph in the [`ket`](families/ket.md) family.

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`+$`](lusbuc.md) | [`lusbuc`](lusbuc.md) | [`lus`](families/lus.md) | Define named shape arm |
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`$%`](buccen.md) | [`buccen`](buccen.md) | [`buc`](families/buc.md) | Tagged union shape |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_cast.rye`](../../../languages/glow/rune_cast.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/glow_to_rye_emitter.rye`](../../../languages/glow/mill/glow_to_rye_emitter.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`^-` `kethep`)

Place `^-` directly beneath `|=` on every `++` arm so every eighth-grader in
Bloom immediately knows the exact return type guaranteed by Assay
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `ket`](families/ket.md) -> [`^-` `kethep`](kethep.md)
**Rune Ring (4/48):** Prev: [`$:` `buccol`](buccol.md) | Next: [`=/` `tisfas`](tisfas.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
