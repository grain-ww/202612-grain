# Glow Rune `%=` (`centis`) -- Functional update/recur

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `39/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%=` `centis`](centis.md)
**Rune Ring (39/48):** Prev: [`=^` `tisket`](tisket.md) | Next: [`=~` `tissig`](tissig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `%=` |
| Spoken Name | `centis` |
| Parent Family | [`%` `cen`](families/cen.md) (calls & functional updates) |
| Status | **live** |
| Arity / Shape | `wing upd+` |
| Summary | Functional update/recur |
| TAME Rye Lowering | `continue :trap next_sample` |
| Parser Stage | [`trellis_ast`](../../../languages/glow/trellis/trellis_ast.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Evaluates a wing with functional field updates, serving as the canonical
bounded tail-recurrence step inside `|-` and `|+` traps (`continue :trap
next_sample`) as well as pure door updates.

---

## 3. Idiomatic Glow Example & Runes Used

```text
=/  n=@u32  4
|-
?:  (eq n 0)
  0
%=  $  n  (sub n 1)
```

**Runes linked in this example:** [`=/` (`tisfas`)](tisfas.md), [`|-` (`barhep`)](barhep.md), [`?:` (`wutcol`)](wutcol.md), [`%=` (`centis`)](centis.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `continue :trap next_sample`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`cen`)

- **Parent Family:** [`%` `cen` -- calls & functional updates](families/cen.md)
- **Same-Family Siblings (4):** [`%-` (`cenhep`)](cenhep.md), [`%+` (`cenlus`)](cenlus.md), [`%^` (`cenket`)](cenket.md), [`%*` (`centar`)](centar.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`\|-`](barhep.md) | [`barhep`](barhep.md) | [`bar`](families/bar.md) | Bounded loop / trap entry |
| [`\|+`](barlus.md) | [`barlus`](barlus.md) | [`bar`](families/bar.md) | Bounded loop gate |
| [`\|_`](barcab.md) | [`barcab`](barcab.md) | [`bar`](families/bar.md) | Stateful pure door |
| [`=.`](tisdot.md) | [`tisdot`](tisdot.md) | [`tis`](families/tis.md) | Rebind subject purely |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/trellis/trellis_ast.rye`](../../../languages/glow/trellis/trellis_ast.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`%=` `centis`)

In every `%=` functional recurrence step, make the decreasing fuel counter or
advancing cursor visible right beside the updated accumulator so Bloom readers
verify forward progress at a glance
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%=` `centis`](centis.md)
**Rune Ring (39/48):** Prev: [`=^` `tisket`](tisket.md) | Next: [`=~` `tissig`](tissig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
