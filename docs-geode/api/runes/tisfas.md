# Glow Rune `=/` (`tisfas`) -- Typed lexical binding

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `5/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=/` `tisfas`](tisfas.md)
**Rune Ring (5/48):** Prev: [`^-` `kethep`](kethep.md) | Next: [`=.` `tisdot`](tisdot.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `=/` |
| Spoken Name | `tisfas` |
| Parent Family | [`=` `tis`](families/tis.md) (subject bindings & state) |
| Status | **live** |
| Arity / Shape | `bind val body` |
| Summary | Typed lexical binding |
| TAME Rye Lowering | `const bind: T = val;` |
| Parser Stage | [`face`](../../../languages/glow/rune_face.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`glow_compile_cli`](../../../languages/glow/driver/glow_compile_cli.rye) |

---

## 2. Purpose & TAME Semantics

Introduces a typed local lexical binding (`face=mold`) into the subject for the
following body expression. Lowers cleanly to an immutable Rye `const bind: T =
val;` declaration.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  n=@u64
^-  @u64
=/  twice=@u64  (add n n)
(add twice 1)
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`=/` (`tisfas`)](tisfas.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `const bind: T = val;`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`tis`)

- **Parent Family:** [`=` `tis` -- subject bindings & state](families/tis.md)
- **Same-Family Siblings (4):** [`=.` (`tisdot`)](tisdot.md), [`=*` (`tistar`)](tistar.md), [`=^` (`tisket`)](tisket.md), [`=~` (`tissig`)](tissig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`=.`](tisdot.md) | [`tisdot`](tisdot.md) | [`tis`](families/tis.md) | Rebind subject purely |
| [`=^`](tisket.md) | [`tisket`](tisket.md) | [`tis`](families/tis.md) | Thread [prod next_st] |
| [`=~`](tissig.md) | [`tissig`](tissig.md) | [`tis`](families/tis.md) | Linear subject pipeline |
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_face.rye`](../../../languages/glow/rune_face.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/driver/glow_compile_cli.rye`](../../../languages/glow/driver/glow_compile_cli.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`=/` `tisfas`)

Break complex formulas into short `=/` bindings with plain-English kebab-case
names (`=/ total-bytes ...`, `=/ next-slot ...`) so every line stays under `80`
columns and reads effortlessly in Bloom
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=/` `tisfas`](tisfas.md)
**Rune Ring (5/48):** Prev: [`^-` `kethep`](kethep.md) | Next: [`=.` `tisdot`](tisdot.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
