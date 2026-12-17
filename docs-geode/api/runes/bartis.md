# Glow Rune `|=` (`bartis`) -- Pure single-entry gate

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `11/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|=` `bartis`](bartis.md)
**Rune Ring (11/48):** Prev: [`|%` `barcen`](barcen.md) | Next: [`|^` `barket`](barket.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `\|=` |
| Spoken Name | `bartis` |
| Parent Family | [`\|` `bar`](families/bar.md) (cores, gates, doors, loops) |
| Status | **live** |
| Arity / Shape | `sample body` |
| Summary | Pure single-entry gate |
| TAME Rye Lowering | `pub fn gate(sample: S)` |
| Parser Stage | [`shop_gate`](../../../languages/glow/rune_shop_gate.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`glow_to_rye_emitter`](../../../languages/glow/mill/glow_to_rye_emitter.rye) |

---

## 2. Purpose & TAME Semantics

Constructs a pure single-entry function gate binding a typed sample and
evaluating its body with explicit return mold `^-`. The primary unit of pure
computation across Glow and Ring-0 bijections.

---

## 3. Idiomatic Glow Example & Runes Used

```text
++  clamp
  |=  [v=@u64 hi=@u64]
  ^-  @u64
  ?:  (gt v hi)  hi  v
```

**Runes linked in this example:** [`++` (`luslus`)](luslus.md), [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`?:` (`wutcol`)](wutcol.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `pub fn gate(sample: S)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`bar`)

- **Parent Family:** [`|` `bar` -- cores, gates, doors, loops](families/bar.md)
- **Same-Family Siblings (6):** [`|+` (`barlus`)](barlus.md), [`|-` (`barhep`)](barhep.md), [`|%` (`barcen`)](barcen.md), [`|^` (`barket`)](barket.md), [`--` (`hephep`)](hephep.md), [`|_` (`barcab`)](barcab.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`++`](luslus.md) | [`luslus`](luslus.md) | [`lus`](families/lus.md) | Named computation arm |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`%-`](cenhep.md) | [`cenhep`](cenhep.md) | [`cen`](families/cen.md) | Call gate with 1 sample |
| [`%+`](cenlus.md) | [`cenlus`](cenlus.md) | [`cen`](families/cen.md) | Call gate with 2-tuple |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_shop_gate.rye`](../../../languages/glow/rune_shop_gate.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/glow_to_rye_emitter.rye`](../../../languages/glow/mill/glow_to_rye_emitter.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`|=` `bartis`)

Every `|=` sample tuple carries explicit types and readable kebab-case parameter
names (`[viewer=@ud limit=@ud]`), followed immediately by `^-` return shape so
eighth-graders in Bloom read each gate like a clean recipe header
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|=` `bartis`](bartis.md)
**Rune Ring (11/48):** Prev: [`|%` `barcen`](barcen.md) | Next: [`|^` `barket`](barket.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
