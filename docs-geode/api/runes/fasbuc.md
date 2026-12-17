# Glow Rune `/$` (`fasbuc`) -- Import wire converter

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `34/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/$` `fasbuc`](fasbuc.md)
**Rune Ring (34/48):** Prev: [`/*` `fastar`](fastar.md) | Next: [`/%` `fascen`](fascen.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `/$` |
| Spoken Name | `fasbuc` |
| Parent Family | [`/` `fas`](families/fas.md) (Sheaf imports & pins) |
| Status | **live** |
| Arity / Shape | `conv-name` |
| Summary | Import wire converter |
| TAME Rye Lowering | `const conv = wire_conv(...)` |
| Parser Stage | [`sheaf_resolve`](../../../languages/glow/sheaf/sheaf_resolve.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Imports a typed wire converter module through Sheaf (`$` -> `buc` canonical
phonetic spelling). Pairs with `;~` and `;;` to keep on-the-wire encoding and
decoding statically checked.

> **Phonetic Spelling Law (`$` -> `buc`):** Every Glow rune carrying `$` spells its spoken syllable `buc`, enforced mechanically by `verify_buc_spelling` in [`rune_book.rye`](../../../languages/glow/front/rune_book.rye).

---

## 3. Idiomatic Glow Example & Runes Used

```text
/$  packet-wire
++  decode-hdr
  |=  raw=@bytes
  ^-  ledger-row
  ;;  ledger-row  raw
```

**Runes linked in this example:** [`/$` (`fasbuc`)](fasbuc.md), [`++` (`luslus`)](luslus.md), [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`;;` (`micmic`)](micmic.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `const conv = wire_conv(...)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`fas`)

- **Parent Family:** [`/` `fas` -- Sheaf imports & pins](families/fas.md)
- **Same-Family Siblings (6):** [`/+` (`faslus`)](faslus.md), [`/-` (`fashep`)](fashep.md), [`/=` (`fastis`)](fastis.md), [`/*` (`fastar`)](fastar.md), [`/%` (`fascen`)](fascen.md), [`/~` (`fassig`)](fassig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`;;`](micmic.md) | [`micmic`](micmic.md) | [`mic`](families/mic.md) | Validate wire slice |
| [`;~`](micsig.md) | [`micsig`](micsig.md) | [`mic`](families/mic.md) | Bounded wire combinator |
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`+$`](lusbuc.md) | [`lusbuc`](lusbuc.md) | [`lus`](families/lus.md) | Define named shape arm |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/sheaf/sheaf_resolve.rye`](../../../languages/glow/sheaf/sheaf_resolve.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`/$` `fasbuc`)

Remember Grain's phonetic law (`$` always spells `buc`, so `/$` speaks `fasbuc`)
and give every imported wire converter a descriptive noun name (`frame-codec`,
`cursor-wire`) under [`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/$` `fasbuc`](fasbuc.md)
**Rune Ring (34/48):** Prev: [`/*` `fastar`](fastar.md) | Next: [`/%` `fascen`](fascen.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
