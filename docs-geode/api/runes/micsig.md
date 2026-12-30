# Glow Rune `;~` (`micsig`) -- Bounded wire combinator

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `42/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `mic`](families/mic.md) -> [`;~` `micsig`](micsig.md)
**Rune Ring (42/48):** Prev: [`?!` `wutzap`](wutzap.md) | Next: [`;;` `micmic`](micmic.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `;~` |
| Spoken Name | `micsig` |
| Parent Family | [`;` `mic`](families/mic.md) (wire combinators) |
| Status | **live** |
| Arity / Shape | `glue rule+` |
| Summary | Bounded wire combinator |
| TAME Rye Lowering | `wire_seq_bounded(glue, rules)` |
| Parser Stage | [`trellis_ast`](../../../languages/glow/trellis/trellis_ast.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Composes bounded wire parsing rules with a glue combinator
(`wire_seq_bounded(glue, rules)`). Operates strictly over bounded slices with
deterministic failure and zero heap backtracking.

---

## 3. Idiomatic Glow Example & Runes Used

```text
++  parse-pair
  ;~  plug
    read-u32
    read-u32
  ==
```

**Runes linked in this example:** [`++` (`luslus`)](luslus.md), [`;~` (`micsig`)](micsig.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `wire_seq_bounded(glue, rules)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`mic`)

- **Parent Family:** [`;` `mic` -- wire combinators](families/mic.md)
- **Same-Family Siblings (1):** [`;;` (`micmic`)](micmic.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`/$`](fasbuc.md) | [`fasbuc`](fasbuc.md) | [`fas`](families/fas.md) | Import wire converter |
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`:-`](colhep.md) | [`colhep`](colhep.md) | [`col`](families/col.md) | Construct 2-tuple (pair) |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/trellis/trellis_ast.rye`](../../../languages/glow/trellis/trellis_ast.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`;~` `micsig`)

Give each `;~` bounded wire combinator stage a plain verb-noun arm name
(`parse-header`, `check-crc`, `emit-frame`) so Bloom students read protocol
pipelines like clear steps ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `mic`](families/mic.md) -> [`;~` `micsig`](micsig.md)
**Rune Ring (42/48):** Prev: [`?!` `wutzap`](wutzap.md) | Next: [`;;` `micmic`](micmic.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
