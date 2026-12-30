# Glow Rune `|^` (`barket`) -- Core with default arm

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `12/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|^` `barket`](barket.md)
**Rune Ring (12/48):** Prev: [`|=` `bartis`](bartis.md) | Next: [`++` `luslus`](luslus.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `\|^` |
| Spoken Name | `barket` |
| Parent Family | [`\|` `bar`](families/bar.md) (cores, gates, doors, loops) |
| Status | **live** |
| Arity / Shape | `head ++arm+ --` |
| Summary | Core with default arm |
| TAME Rye Lowering | `Core.default_arm()` |
| Parser Stage | [`shop_nest`](../../../languages/glow/rune_shop_nest.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Constructs a core with a default head arm plus helper `++` arms, closed by
`--`. Lets callers invoke the core directly while keeping helper sub-arms
cleanly encapsulated beside it.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|^  ^-  @u64
    %-  step  41
++  step
  |=  n=@u64
  (add n 1)
--
```

**Runes linked in this example:** [`|^` (`barket`)](barket.md), [`^-` (`kethep`)](kethep.md), [`%-` (`cenhep`)](cenhep.md), [`++` (`luslus`)](luslus.md), [`|=` (`bartis`)](bartis.md), [`--` (`hephep`)](hephep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `Core.default_arm()`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`bar`)

- **Parent Family:** [`|` `bar` -- cores, gates, doors, loops](families/bar.md)
- **Same-Family Siblings (6):** [`|+` (`barlus`)](barlus.md), [`|-` (`barhep`)](barhep.md), [`|%` (`barcen`)](barcen.md), [`|=` (`bartis`)](bartis.md), [`--` (`hephep`)](hephep.md), [`|_` (`barcab`)](barcab.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`++`](luslus.md) | [`luslus`](luslus.md) | [`lus`](families/lus.md) | Named computation arm |
| [`--`](hephep.md) | [`hephep`](hephep.md) | [`bar`](families/bar.md) | Close \|%, \|^, or \|_ core |
| [`%-`](cenhep.md) | [`cenhep`](cenhep.md) | [`cen`](families/cen.md) | Call gate with 1 sample |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_shop_nest.rye`](../../../languages/glow/rune_shop_nest.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`|^` `barket`)

When writing a `|^` core with a default head arm, state the head arm's return
contract in a short `::` line directly above `|^` and keep supporting helper
arms below it clearly labeled for Bloom readers
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|^` `barket`](barket.md)
**Rune Ring (12/48):** Prev: [`|=` `bartis`](bartis.md) | Next: [`++` `luslus`](luslus.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
