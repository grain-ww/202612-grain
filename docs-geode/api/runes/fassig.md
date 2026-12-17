# Glow Rune `/~` (`fassig`) -- Pin immutable SHA3 nib

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `36/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/~` `fassig`](fassig.md)
**Rune Ring (36/48):** Prev: [`/%` `fascen`](fascen.md) | Next: [`|_` `barcab`](barcab.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `/~` |
| Spoken Name | `fassig` |
| Parent Family | [`/` `fas`](families/fas.md) (Sheaf imports & pins) |
| Status | **live** |
| Arity / Shape | `name nib-hex` |
| Summary | Pin immutable SHA3 nib |
| TAME Rye Lowering | `assert_sha3_nib(nib)` |
| Parser Stage | [`sheaf_resolve`](../../../languages/glow/sheaf/sheaf_resolve.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Pins an immutable cryptographic SHA3-256 nib digest directly in the Sheaf
header (`assert_sha3_nib(nib)`). Replaces fragile semantic version labels
(`X.Y.Z`) with content-addressed, chronological proof.

---

## 3. Idiomatic Glow Example & Runes Used

```text
/~  sheaf-contract  0x628c904b48ebcc0e
/%  tally-core
/+  tally-fold
```

**Runes linked in this example:** [`/~` (`fassig`)](fassig.md), [`/%` (`fascen`)](fascen.md), [`/+` (`faslus`)](faslus.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `assert_sha3_nib(nib)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`fas`)

- **Parent Family:** [`/` `fas` -- Sheaf imports & pins](families/fas.md)
- **Same-Family Siblings (6):** [`/+` (`faslus`)](faslus.md), [`/-` (`fashep`)](fashep.md), [`/=` (`fastis`)](fastis.md), [`/*` (`fastar`)](fastar.md), [`/$` (`fasbuc`)](fasbuc.md), [`/%` (`fascen`)](fascen.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/sheaf/sheaf_resolve.rye`](../../../languages/glow/sheaf/sheaf_resolve.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Companion Geode doc (Chronological Versioning (`YYYYMMDD.HHMMSS`) and `/~` SHA3-256 nib pins): [`docs-geode/api/chronological-versioning.md`](../../../docs-geode/api/chronological-versioning.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`/~` `fassig`)

Document each `/~` SHA3-256 nib pin with the chronological stamp of the pinned
artifact so Bloom readers understand how content-addressed pins replace brittle
semver ranges ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Chronological Versioning](../chronological-versioning.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/~` `fassig`](fassig.md)
**Rune Ring (36/48):** Prev: [`/%` `fascen`](fascen.md) | Next: [`|_` `barcab`](barcab.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
