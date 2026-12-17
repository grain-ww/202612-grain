# Glow Rune `?~` (`wutsig`) -- Unit / optional branch

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `20/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?~` `wutsig`](wutsig.md)
**Rune Ring (20/48):** Prev: [`?-` `wuthep`](wuthep.md) | Next: [`?&` `wutpam`](wutpam.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `?~` |
| Spoken Name | `wutsig` |
| Parent Family | [`?` `wut`](families/wut.md) (conditionals & guards) |
| Status | **live** |
| Arity / Shape | `subj null non` |
| Summary | Unit / optional branch |
| TAME Rye Lowering | `if (opt == null) ...` |
| Parser Stage | [`null`](../../../languages/glow/rune_null.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Branches cleanly on an optional unit value: takes the first arm when the unit
is empty (`~`) and binds the unwrapped payload in the second arm when present.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  maybe=(unit @u64)
^-  @u64
?~  maybe
  0
  u.maybe
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`?~` (`wutsig`)](wutsig.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `if (opt == null) ...`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`wut`)

- **Parent Family:** [`?` `wut` -- conditionals & guards](families/wut.md)
- **Same-Family Siblings (7):** [`?:` (`wutcol`)](wutcol.md), [`?>` (`wutgar`)](wutgar.md), [`?<` (`wutgal`)](wutgal.md), [`?-` (`wuthep`)](wuthep.md), [`?&` (`wutpam`)](wutpam.md), [`?|` (`wutbar`)](wutbar.md), [`?!` (`wutzap`)](wutzap.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`:~`](colsig.md) | [`colsig`](colsig.md) | [`col`](families/col.md) | Null-terminated tuple list |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_null.rye`](../../../languages/glow/rune_null.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`?~` `wutsig`)

Handle both empty and present optional branches explicitly with `?~` and name
the unwrapped value in plain English (`found-row`, `active-lease`) so Bloom
learners trace optional values safely
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?~` `wutsig`](wutsig.md)
**Rune Ring (20/48):** Prev: [`?-` `wuthep`](wuthep.md) | Next: [`?&` `wutpam`](wutpam.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
