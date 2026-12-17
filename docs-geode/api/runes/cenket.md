# Glow Rune `%^` (`cenket`) -- Call gate with 3-tuple

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `29/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%^` `cenket`](cenket.md)
**Rune Ring (29/48):** Prev: [`%+` `cenlus`](cenlus.md) | Next: [`%*` `centar`](centar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `%^` |
| Spoken Name | `cenket` |
| Parent Family | [`%` `cen`](families/cen.md) (calls & functional updates) |
| Status | **live** |
| Arity / Shape | `gate a b c` |
| Summary | Call gate with 3-tuple |
| TAME Rye Lowering | `gate(a, b, c)` |
| Parser Stage | [`call3`](../../../languages/glow/rune_call3.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Calls a gate expecting a 3-tuple sample by supplying three arguments directly
(`gate(a, b, c)`), pairing cleanly with `:+` triples.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  [a=@u64 b=@u64 c=@u64]
^-  @u64
%^  fold-step  a  b  c
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`%^` (`cenket`)](cenket.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `gate(a, b, c)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`cen`)

- **Parent Family:** [`%` `cen` -- calls & functional updates](families/cen.md)
- **Same-Family Siblings (4):** [`%-` (`cenhep`)](cenhep.md), [`%+` (`cenlus`)](cenlus.md), [`%*` (`centar`)](centar.md), [`%=` (`centis`)](centis.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |
| [`:+`](collus.md) | [`collus`](collus.md) | [`col`](families/col.md) | Construct 3-tuple (triple) |
| [`/+`](faslus.md) | [`faslus`](faslus.md) | [`fas`](families/fas.md) | Import pure gate or fold |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_call3.rye`](../../../languages/glow/rune_call3.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`%^` `cenket`)

With three-argument `%^` (`call3`) calls, keep each argument short and named
(`clamp-u64 value floor ceiling`) so the line stays comfortably under `80`
columns and reads like plain English for Bloom learners
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%^` `cenket`](cenket.md)
**Rune Ring (29/48):** Prev: [`%+` `cenlus`](cenlus.md) | Next: [`%*` `centar`](centar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
