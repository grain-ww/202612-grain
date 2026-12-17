# Glow Rune `%+` (`cenlus`) -- Call gate with 2-tuple

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `28/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%+` `cenlus`](cenlus.md)
**Rune Ring (28/48):** Prev: [`%-` `cenhep`](cenhep.md) | Next: [`%^` `cenket`](cenket.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `%+` |
| Spoken Name | `cenlus` |
| Parent Family | [`%` `cen`](families/cen.md) (calls & functional updates) |
| Status | **live** |
| Arity / Shape | `gate a b` |
| Summary | Call gate with 2-tuple |
| TAME Rye Lowering | `gate(a, b)` |
| Parser Stage | [`call2`](../../../languages/glow/rune_call2.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`glow_compile_cli`](../../../languages/glow/driver/glow_compile_cli.rye) |

---

## 2. Purpose & TAME Semantics

Calls a gate expecting a 2-tuple sample by supplying both arguments directly
(`gate(a, b)`), pairing cleanly with `:-` cells.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  [a=@u64 b=@u64]
^-  @u64
%+  clamp  a  b
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`%+` (`cenlus`)](cenlus.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `gate(a, b)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`cen`)

- **Parent Family:** [`%` `cen` -- calls & functional updates](families/cen.md)
- **Same-Family Siblings (4):** [`%-` (`cenhep`)](cenhep.md), [`%^` (`cenket`)](cenket.md), [`%*` (`centar`)](centar.md), [`%=` (`centis`)](centis.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |
| [`:-`](colhep.md) | [`colhep`](colhep.md) | [`col`](families/col.md) | Construct 2-tuple (pair) |
| [`/+`](faslus.md) | [`faslus`](faslus.md) | [`fas`](families/fas.md) | Import pure gate or fold |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_call2.rye`](../../../languages/glow/rune_call2.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/driver/glow_compile_cli.rye`](../../../languages/glow/driver/glow_compile_cli.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`%+` `cenlus`)

Use `%+` (`call2`) with verb-first arm names (`min-u64`, `find-post`,
`seen-id`) so every two-argument gate call communicates its exact action to
eighth-graders and reviewers alike
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%+` `cenlus`](cenlus.md)
**Rune Ring (28/48):** Prev: [`%-` `cenhep`](cenhep.md) | Next: [`%^` `cenket`](cenket.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
