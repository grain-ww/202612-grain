# Glow Rune `|+` (`barlus`) -- Bounded loop gate

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `8/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|+` `barlus`](barlus.md)
**Rune Ring (8/48):** Prev: [`=*` `tistar`](tistar.md) | Next: [`|-` `barhep`](barhep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `\|+` |
| Spoken Name | `barlus` |
| Parent Family | [`\|` `bar`](families/bar.md) (cores, gates, doors, loops) |
| Status | **live** |
| Arity / Shape | `sample body` |
| Summary | Bounded loop gate |
| TAME Rye Lowering | `fn loop_gate(b: u32)` |
| Parser Stage | [`shop_gate`](../../../languages/glow/rune_shop_gate.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Defines a bounded loop gate taking an explicit sample and enforcing a static
iteration cap proven by `assay_bounds`. Pairs cleanly with `%=` for fuel-safe
numeric or slice folds.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|+  [acc=@u64 rem=@u32]
?:  (eq rem 0)
  acc
%=  $  acc  (add acc 1)  rem  (sub rem 1)
```

**Runes linked in this example:** [`|+` (`barlus`)](barlus.md), [`?:` (`wutcol`)](wutcol.md), [`%=` (`centis`)](centis.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `fn loop_gate(b: u32)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`bar`)

- **Parent Family:** [`|` `bar` -- cores, gates, doors, loops](families/bar.md)
- **Same-Family Siblings (6):** [`|-` (`barhep`)](barhep.md), [`|%` (`barcen`)](barcen.md), [`|=` (`bartis`)](bartis.md), [`|^` (`barket`)](barket.md), [`--` (`hephep`)](hephep.md), [`|_` (`barcab`)](barcab.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`%=`](centis.md) | [`centis`](centis.md) | [`cen`](families/cen.md) | Functional update/recur |
| [`?:`](wutcol.md) | [`wutcol`](wutcol.md) | [`wut`](families/wut.md) | Two-branch conditional |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_shop_gate.rye`](../../../languages/glow/rune_shop_gate.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`|+` `barlus`)

State the loop's explicit fuel budget and decreasing measure in plain English in
the `::` line above `|+` so every reader in Bloom verifies termination on sight
before reading a single line of body logic
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|+` `barlus`](barlus.md)
**Rune Ring (8/48):** Prev: [`=*` `tistar`](tistar.md) | Next: [`|-` `barhep`](barhep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
