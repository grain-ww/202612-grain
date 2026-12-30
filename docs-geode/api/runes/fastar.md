# Glow Rune `/*` (`fastar`) -- SHA3-verified asset

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `33/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/*` `fastar`](fastar.md)
**Rune Ring (33/48):** Prev: [`/=` `fastis`](fastis.md) | Next: [`/$` `fasbuc`](fasbuc.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `/*` |
| Spoken Name | `fastar` |
| Parent Family | [`/` `fas`](families/fas.md) (Sheaf imports & pins) |
| Status | **live** |
| Arity / Shape | `name %aura sha3` |
| Summary | SHA3-verified asset |
| TAME Rye Lowering | `sha3_embed(asset, nib)` |
| Parser Stage | [`sheaf_resolve`](../../../languages/glow/sheaf/sheaf_resolve.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Embeds a static asset bound to an explicit aura and SHA3-256 digest verified by
Sheaf at compile time (`sha3_embed(asset, nib)`), turning tampered asset bytes
into a build-time refusal.

---

## 3. Idiomatic Glow Example & Runes Used

```text
/*  glyph-table  %bytes  0x9a4f1b2c
++  table-len  ^-  @u32  (len glyph-table)
```

**Runes linked in this example:** [`/*` (`fastar`)](fastar.md), [`++` (`luslus`)](luslus.md), [`^-` (`kethep`)](kethep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `sha3_embed(asset, nib)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`fas`)

- **Parent Family:** [`/` `fas` -- Sheaf imports & pins](families/fas.md)
- **Same-Family Siblings (6):** [`/+` (`faslus`)](faslus.md), [`/-` (`fashep`)](fashep.md), [`/=` (`fastis`)](fastis.md), [`/$` (`fasbuc`)](fasbuc.md), [`/%` (`fascen`)](fascen.md), [`/~` (`fassig`)](fassig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`;;`](micmic.md) | [`micmic`](micmic.md) | [`mic`](families/mic.md) | Validate wire slice |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/sheaf/sheaf_resolve.rye`](../../../languages/glow/sheaf/sheaf_resolve.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Companion Geode doc (Chronological asset stamps and SHA3 integrity): [`docs-geode/api/chronological-versioning.md`](../../../docs-geode/api/chronological-versioning.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`/*` `fastar`)

Name every `/*` SHA3-verified embedded asset clearly (`font-glyph-table`,
`palette-lut`) so Bloom students immediately recognize what bytes enter the
binary and confirm its digest ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/*` `fastar`](fastar.md)
**Rune Ring (33/48):** Prev: [`/=` `fastis`](fastis.md) | Next: [`/$` `fasbuc`](fasbuc.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
