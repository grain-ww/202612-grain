# Glow Rune `=~` (`tissig`) -- Linear subject pipeline

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `40/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=~` `tissig`](tissig.md)
**Rune Ring (40/48):** Prev: [`%=` `centis`](centis.md) | Next: [`?!` `wutzap`](wutzap.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `=~` |
| Spoken Name | `tissig` |
| Parent Family | [`=` `tis`](families/tis.md) (subject bindings & state) |
| Status | **live** |
| Arity / Shape | `stage+ ==` |
| Summary | Linear subject pipeline |
| TAME Rye Lowering | `pipe_s2(pipe_s1(subj))` |
| Parser Stage | [`trellis_ast`](../../../languages/glow/trellis/trellis_ast.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Threads a subject linearly through an ordered sequence of pure transformation
stages closed by `==`, lowering to nested composition `pipe_s2(pipe_s1(subj))`
with clear left-to-right data flow.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  raw=@u64
^-  @u64
=~
  raw
  (add . 1)
  (mul . 2)
==
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`=~` (`tissig`)](tissig.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `pipe_s2(pipe_s1(subj))`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`tis`)

- **Parent Family:** [`=` `tis` -- subject bindings & state](families/tis.md)
- **Same-Family Siblings (4):** [`=/` (`tisfas`)](tisfas.md), [`=.` (`tisdot`)](tisdot.md), [`=*` (`tistar`)](tistar.md), [`=^` (`tisket`)](tisket.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`%-`](cenhep.md) | [`cenhep`](cenhep.md) | [`cen`](families/cen.md) | Call gate with 1 sample |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/trellis/trellis_ast.rye`](../../../languages/glow/trellis/trellis_ast.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`=~` `tissig`)

Give each stage in a `=~` linear subject pipeline a verb-first arm name
(`parse-header`, `verify-digest`, `emit-summary`) so Bloom readers trace data
flowing top to bottom like a clean recipe
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=~` `tissig`](tissig.md)
**Rune Ring (40/48):** Prev: [`%=` `centis`](centis.md) | Next: [`?!` `wutzap`](wutzap.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
