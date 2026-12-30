# Glow Rune `+$` (`lusbuc`) -- Define named shape arm

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `1/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `lus`](families/lus.md) -> [`+$` `lusbuc`](lusbuc.md)
**Rune Ring (1/48):** Prev: [`!!` `zapzap`](zapzap.md) | Next: [`$%` `buccen`](buccen.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `+$` |
| Spoken Name | `lusbuc` |
| Parent Family | [`+` `lus`](families/lus.md) (chapter arms & shape defs) |
| Status | **live** |
| Arity / Shape | `name mold` |
| Summary | Define named shape arm |
| TAME Rye Lowering | `pub const Shape = ...` |
| Parser Stage | [`shape`](../../../languages/glow/rune_shape.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Declares a named type mold inside a `|%`, `|^`, or `|_` core. Every `+$` arm
binds a human-readable type name to a static `$:` record or `$%` tagged union
so callers across modules import it through `/-`.

> **Phonetic Spelling Law (`$` -> `buc`):** Every Glow rune carrying `$` spells its spoken syllable `buc`, enforced mechanically by `verify_buc_spelling` in [`rune_book.rye`](../../../languages/glow/front/rune_book.rye).

---

## 3. Idiomatic Glow Example & Runes Used

```text
+$  vessel
  $:
    id=@u64
    cap=@u32
  ==
```

**Runes linked in this example:** [`+$` (`lusbuc`)](lusbuc.md), [`$:` (`buccol`)](buccol.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `pub const Shape = ...`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`lus`)

- **Parent Family:** [`+` `lus` -- chapter arms & shape defs](families/lus.md)
- **Same-Family Siblings (1):** [`++` (`luslus`)](luslus.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`$%`](buccen.md) | [`buccen`](buccen.md) | [`buc`](families/buc.md) | Tagged union shape |
| [`/-`](fashep.md) | [`fashep`](fashep.md) | [`fas`](families/fas.md) | Import shape via Sheaf |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`\|%`](barcen.md) | [`barcen`](barcen.md) | [`bar`](families/bar.md) | Multi-arm module core |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_shape.rye`](../../../languages/glow/rune_shape.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`+$` `lusbuc`)

Under Grain's permanent `0/0` Zero-Cryptic wall, every `+$` struct field uses
a clear vowel-bearing English name (`rooms`, `files`, `twins`, `hash`) and sits
on one single line under `80` columns preceded by a brief `::` legend
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#184`](../../architecture/clear-written-glow-zero-cryptic-repo-wide.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `lus`](families/lus.md) -> [`+$` `lusbuc`](lusbuc.md)
**Rune Ring (1/48):** Prev: [`!!` `zapzap`](zapzap.md) | Next: [`$%` `buccen`](buccen.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
