# Glow Rune `?:` (`wutcol`) -- Two-branch conditional

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `16/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?:` `wutcol`](wutcol.md)
**Rune Ring (16/48):** Prev: [`/+` `faslus`](faslus.md) | Next: [`?>` `wutgar`](wutgar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `?:` |
| Spoken Name | `wutcol` |
| Parent Family | [`?` `wut`](families/wut.md) (conditionals & guards) |
| Status | **live** |
| Arity / Shape | `cond yes no` |
| Summary | Two-branch conditional |
| TAME Rye Lowering | `if (c == 0) yes else no` |
| Parser Stage | [`conditional`](../../../languages/glow/rune_conditional.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`glow_compile_cli`](../../../languages/glow/driver/glow_compile_cli.rye) |

---

## 2. Purpose & TAME Semantics

Evaluates a `loob` condition (`0` = yes, `1` = alt) and executes the matching
branch. Both arms share one unified result mold checked by `assay_types` and
`assay_bounds`.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  flag=@loob
^-  @u64
?:  flag
  100
  200
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`?:` (`wutcol`)](wutcol.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `if (c == 0) yes else no`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`wut`)

- **Parent Family:** [`?` `wut` -- conditionals & guards](families/wut.md)
- **Same-Family Siblings (7):** [`?>` (`wutgar`)](wutgar.md), [`?<` (`wutgal`)](wutgal.md), [`?-` (`wuthep`)](wuthep.md), [`?~` (`wutsig`)](wutsig.md), [`?&` (`wutpam`)](wutpam.md), [`?|` (`wutbar`)](wutbar.md), [`?!` (`wutzap`)](wutzap.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`\|-`](barhep.md) | [`barhep`](barhep.md) | [`bar`](families/bar.md) | Bounded loop / trap entry |
| [`\|+`](barlus.md) | [`barlus`](barlus.md) | [`bar`](families/bar.md) | Bounded loop gate |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_conditional.rye`](../../../languages/glow/rune_conditional.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/driver/glow_compile_cli.rye`](../../../languages/glow/driver/glow_compile_cli.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`?:` `wutcol`)

Keep `?:` two-branch conditionals flat and readable, lifting multi-step
branches into named `++` arms so Bloom learners follow both outcomes at a
glance ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?:` `wutcol`](wutcol.md)
**Rune Ring (16/48):** Prev: [`/+` `faslus`](faslus.md) | Next: [`?>` `wutgar`](wutgar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
