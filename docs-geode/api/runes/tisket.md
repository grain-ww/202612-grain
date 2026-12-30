# Glow Rune `=^` (`tisket`) -- Thread [prod next_st]

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `38/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=^` `tisket`](tisket.md)
**Rune Ring (38/48):** Prev: [`|_` `barcab`](barcab.md) | Next: [`%=` `centis`](centis.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `=^` |
| Spoken Name | `tisket` |
| Parent Family | [`=` `tis`](families/tis.md) (subject bindings & state) |
| Status | **live** |
| Arity / Shape | `p st step b` |
| Summary | Thread [prod next_st] |
| TAME Rye Lowering | `const p, st = step(st);` |
| Parser Stage | [`trellis_ast`](../../../languages/glow/trellis/trellis_ast.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Threads a stateful step returning `[product next-state]`: binds the product to
a local face and updates the state variable in one pure expression (`const p,
st = step(st);`).

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  st=@u64
^-  [@u64 @u64]
=^  prod  st  (step-pair st 5)
:-  prod  st
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`=^` (`tisket`)](tisket.md), [`:-` (`colhep`)](colhep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `const p, st = step(st);`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`tis`)

- **Parent Family:** [`=` `tis` -- subject bindings & state](families/tis.md)
- **Same-Family Siblings (4):** [`=/` (`tisfas`)](tisfas.md), [`=.` (`tisdot`)](tisdot.md), [`=*` (`tistar`)](tistar.md), [`=~` (`tissig`)](tissig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`\|_`](barcab.md) | [`barcab`](barcab.md) | [`bar`](families/bar.md) | Stateful pure door |
| [`:-`](colhep.md) | [`colhep`](colhep.md) | [`col`](families/col.md) | Construct 2-tuple (pair) |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`=.`](tisdot.md) | [`tisdot`](tisdot.md) | [`tis`](families/tis.md) | Rebind subject purely |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/trellis/trellis_ast.rye`](../../../languages/glow/trellis/trellis_ast.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`=^` `tisket`)

Name both halves of every `=^` threaded state pair clearly (`result` and
`next-door`) so Bloom eighth-graders see how pure functions return updated
state cleanly and free of hidden mutation
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=^` `tisket`](tisket.md)
**Rune Ring (38/48):** Prev: [`|_` `barcab`](barcab.md) | Next: [`%=` `centis`](centis.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
