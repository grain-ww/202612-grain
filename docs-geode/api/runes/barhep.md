# Glow Rune `|-` (`barhep`) -- Bounded loop / trap entry

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `9/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|-` `barhep`](barhep.md)
**Rune Ring (9/48):** Prev: [`|+` `barlus`](barlus.md) | Next: [`|%` `barcen`](barcen.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `\|-` |
| Spoken Name | `barhep` |
| Parent Family | [`\|` `bar`](families/bar.md) (cores, gates, doors, loops) |
| Status | **live** |
| Arity / Shape | `body` |
| Summary | Bounded loop / trap entry |
| TAME Rye Lowering | `while (step < cap)` |
| Parser Stage | [`bounded_trap`](../../../languages/glow/rune_bounded_trap.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Opens a zero-argument bounded loop trap and enters it immediately. Every
recurrence through `%=` stays bounded by Assay's static step ceiling, compiling
to a deterministic `while (step < cap)` loop.

---

## 3. Idiomatic Glow Example & Runes Used

```text
=/  i=@u32  0
|-
?:  (eq i 8)
  i
%=  $  i  (add i 1)
```

**Runes linked in this example:** [`=/` (`tisfas`)](tisfas.md), [`|-` (`barhep`)](barhep.md), [`?:` (`wutcol`)](wutcol.md), [`%=` (`centis`)](centis.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `while (step < cap)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`bar`)

- **Parent Family:** [`|` `bar` -- cores, gates, doors, loops](families/bar.md)
- **Same-Family Siblings (6):** [`|+` (`barlus`)](barlus.md), [`|%` (`barcen`)](barcen.md), [`|=` (`bartis`)](bartis.md), [`|^` (`barket`)](barket.md), [`--` (`hephep`)](hephep.md), [`|_` (`barcab`)](barcab.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`%=`](centis.md) | [`centis`](centis.md) | [`cen`](families/cen.md) | Functional update/recur |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`?:`](wutcol.md) | [`wutcol`](wutcol.md) | [`wut`](families/wut.md) | Two-branch conditional |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_bounded_trap.rye`](../../../languages/glow/rune_bounded_trap.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`|-` `barhep`)

Write the explicit fuel bound right after `|-` (`|- 64 (lth index count)`) and
give the loop counter a readable name (`slot`, `step`, `index`) so Bloom
learners immediately see why every Glow loop halts deterministically
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|-` `barhep`](barhep.md)
**Rune Ring (9/48):** Prev: [`|+` `barlus`](barlus.md) | Next: [`|%` `barcen`](barcen.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
