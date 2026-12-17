# Glow Rune `;;` (`micmic`) -- Validate wire slice

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `43/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `mic`](families/mic.md) -> [`;;` `micmic`](micmic.md)
**Rune Ring (43/48):** Prev: [`;~` `micsig`](micsig.md) | Next: [`~&` `sigpam`](sigpam.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `;;` |
| Spoken Name | `micmic` |
| Parent Family | [`;` `mic`](families/mic.md) (wire combinators) |
| Status | **live** |
| Arity / Shape | `mold bytes` |
| Summary | Validate wire slice |
| TAME Rye Lowering | `try Mold.validate_slice(bytes)` |
| Parser Stage | [`trellis_ast`](../../../languages/glow/trellis/trellis_ast.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Validates a raw wire byte slice against a target static mold (`try
Mold.validate_slice(bytes)`), returning the typed value or
`error.WireSliceValidationFailed` cleanly.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  raw=@bytes
^-  ledger-row
;;  ledger-row  raw
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`;;` (`micmic`)](micmic.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `try Mold.validate_slice(bytes)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`mic`)

- **Parent Family:** [`;` `mic` -- wire combinators](families/mic.md)
- **Same-Family Siblings (1):** [`;~` (`micsig`)](micsig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`/$`](fasbuc.md) | [`fasbuc`](fasbuc.md) | [`fas`](families/fas.md) | Import wire converter |
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`$%`](buccen.md) | [`buccen`](buccen.md) | [`buc`](families/buc.md) | Tagged union shape |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`~\|`](sigbar.md) | [`sigbar`](sigbar.md) | [`sig`](families/sig.md) | Static refusal trail |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/trellis/trellis_ast.rye`](../../../languages/glow/trellis/trellis_ast.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`;;` `micmic`)

Wrap every `;;` wire-slice validation with a readable `~|` refusal cord naming
the expected packet size or magic header so Bloom learners trace rejected wire
frames effortlessly ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `mic`](families/mic.md) -> [`;;` `micmic`](micmic.md)
**Rune Ring (43/48):** Prev: [`;~` `micsig`](micsig.md) | Next: [`~&` `sigpam`](sigpam.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
