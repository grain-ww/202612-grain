# Glow Rune `$%` (`buccen`) -- Tagged union shape

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `2/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `buc`](families/buc.md) -> [`$%` `buccen`](buccen.md)
**Rune Ring (2/48):** Prev: [`+$` `lusbuc`](lusbuc.md) | Next: [`$:` `buccol`](buccol.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `$%` |
| Spoken Name | `buccen` |
| Parent Family | [`$` `buc`](families/buc.md) (structural shapes & unions) |
| Status | **live** |
| Arity / Shape | `arm+ ==` |
| Summary | Tagged union shape |
| TAME Rye Lowering | `union(enum) { ... }` |
| Parser Stage | [`shape`](../../../languages/glow/rune_shape.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Defines an algebraic tagged union shape closed by `==`. Every variant carries a
distinct `%tag` head and fixed payload layout so `?-` can prove full branch
exhaustiveness at compile time.

> **Phonetic Spelling Law (`$` -> `buc`):** Every Glow rune carrying `$` spells its spoken syllable `buc`, enforced mechanically by `verify_buc_spelling` in [`rune_book.rye`](../../../languages/glow/front/rune_book.rye).

---

## 3. Idiomatic Glow Example & Runes Used

```text
+$  verdict
  $%
    [%ok val=@u64]
    [%err code=@u32]
  ==
```

**Runes linked in this example:** [`+$` (`lusbuc`)](lusbuc.md), [`$%` (`buccen`)](buccen.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `union(enum) { ... }`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`buc`)

- **Parent Family:** [`$` `buc` -- structural shapes & unions](families/buc.md)
- **Same-Family Siblings (1):** [`$:` (`buccol`)](buccol.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`?-`](wuthep.md) | [`wuthep`](wuthep.md) | [`wut`](families/wut.md) | Exhaustive tag switch |
| [`+$`](lusbuc.md) | [`lusbuc`](lusbuc.md) | [`lus`](families/lus.md) | Define named shape arm |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`;;`](micmic.md) | [`micmic`](micmic.md) | [`mic`](families/mic.md) | Validate wire slice |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_shape.rye`](../../../languages/glow/rune_shape.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`$%` `buccen`)

Spell every `$%` tagged-union variant in plain vowel-bearing English
(`[queued delivered dead-letter]`) and pair it with an exhaustive `?-` switch
so Bloom readers recognize every legal state directly from the type line
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#184`](../../architecture/clear-written-glow-zero-cryptic-repo-wide.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `buc`](families/buc.md) -> [`$%` `buccen`](buccen.md)
**Rune Ring (2/48):** Prev: [`+$` `lusbuc`](lusbuc.md) | Next: [`$:` `buccol`](buccol.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
