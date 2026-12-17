# Glow Rune `$:` (`buccol`) -- Positional record shape

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `3/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `buc`](families/buc.md) -> [`$:` `buccol`](buccol.md)
**Rune Ring (3/48):** Prev: [`$%` `buccen`](buccen.md) | Next: [`^-` `kethep`](kethep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `$:` |
| Spoken Name | `buccol` |
| Parent Family | [`$` `buc`](families/buc.md) (structural shapes & unions) |
| Status | **live** |
| Arity / Shape | `field+ ==` |
| Summary | Positional record shape |
| TAME Rye Lowering | `struct { ... }` |
| Parser Stage | [`shape`](../../../languages/glow/rune_shape.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Defines a fixed-arity positional record shape closed by `==`. Each field
carries a static aura or nested mold and lowers directly to a packed Rye
`struct` with deterministic byte layout.

> **Phonetic Spelling Law (`$` -> `buc`):** Every Glow rune carrying `$` spells its spoken syllable `buc`, enforced mechanically by `verify_buc_spelling` in [`rune_book.rye`](../../../languages/glow/front/rune_book.rye).

---

## 3. Idiomatic Glow Example & Runes Used

```text
+$  ledger-row
  $:
    stamp=@u64
    amount=@u64
  ==
```

**Runes linked in this example:** [`+$` (`lusbuc`)](lusbuc.md), [`$:` (`buccol`)](buccol.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `struct { ... }`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`buc`)

- **Parent Family:** [`$` `buc` -- structural shapes & unions](families/buc.md)
- **Same-Family Siblings (1):** [`$%` (`buccen`)](buccen.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`+$`](lusbuc.md) | [`lusbuc`](lusbuc.md) | [`lus`](families/lus.md) | Define named shape arm |
| [`:-`](colhep.md) | [`colhep`](colhep.md) | [`col`](families/col.md) | Construct 2-tuple (pair) |
| [`:+`](collus.md) | [`collus`](collus.md) | [`col`](families/col.md) | Construct 3-tuple (triple) |
| [`%*`](centar.md) | [`centar`](centar.md) | [`cen`](families/cen.md) | Update record fields |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_shape.rye`](../../../languages/glow/rune_shape.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`$:` `buccol`)

Keep `$:` positional records compact (`2..3` fields) and promote larger domain
records to named `+$` structs with vowel-bearing English fields under Grain's
permanent `0/0` Zero-Cryptic wall
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#184`](../../architecture/clear-written-glow-zero-cryptic-repo-wide.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `buc`](families/buc.md) -> [`$:` `buccol`](buccol.md)
**Rune Ring (3/48):** Prev: [`$%` `buccen`](buccen.md) | Next: [`^-` `kethep`](kethep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
