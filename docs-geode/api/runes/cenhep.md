# Glow Rune `%-` (`cenhep`) -- Call gate with 1 sample

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `27/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%-` `cenhep`](cenhep.md)
**Rune Ring (27/48):** Prev: [`:~` `colsig`](colsig.md) | Next: [`%+` `cenlus`](cenlus.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `%-` |
| Spoken Name | `cenhep` |
| Parent Family | [`%` `cen`](families/cen.md) (calls & functional updates) |
| Status | **live** |
| Arity / Shape | `gate arg` |
| Summary | Call gate with 1 sample |
| TAME Rye Lowering | `gate(arg)` |
| Parser Stage | [`call`](../../../languages/glow/rune_call.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Calls a single-argument gate with one sample expression (`gate(arg)`). The
standard pure function call across Glow expressions.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  n=@u64
^-  @u64
%-  inc  n
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`%-` (`cenhep`)](cenhep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `gate(arg)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`cen`)

- **Parent Family:** [`%` `cen` -- calls & functional updates](families/cen.md)
- **Same-Family Siblings (4):** [`%+` (`cenlus`)](cenlus.md), [`%^` (`cenket`)](cenket.md), [`%*` (`centar`)](centar.md), [`%=` (`centis`)](centis.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |
| [`/+`](faslus.md) | [`faslus`](faslus.md) | [`fas`](families/fas.md) | Import pure gate or fold |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`=~`](tissig.md) | [`tissig`](tissig.md) | [`tis`](families/tis.md) | Linear subject pipeline |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_call.rye`](../../../languages/glow/rune_call.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`%-` `cenhep`)

When invoking a one-argument gate with `%-` (or `call1`), bind the input with a
clear `=/` noun beforehand whenever the argument is computed so Bloom readers
trace each value step by step ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%-` `cenhep`](cenhep.md)
**Rune Ring (27/48):** Prev: [`:~` `colsig`](colsig.md) | Next: [`%+` `cenlus`](cenlus.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
