# Glow Rune `?&` (`wutpam`) -- Short-circuit logical AND

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `21/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?&` `wutpam`](wutpam.md)
**Rune Ring (21/48):** Prev: [`?~` `wutsig`](wutsig.md) | Next: [`?|` `wutbar`](wutbar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `?&` |
| Spoken Name | `wutpam` |
| Parent Family | [`?` `wut`](families/wut.md) (conditionals & guards) |
| Status | **live** |
| Arity / Shape | `expr+ ==` |
| Summary | Short-circuit logical AND |
| TAME Rye Lowering | `and_loob(a, b)` |
| Parser Stage | [`shop_gate`](../../../languages/glow/rune_shop_gate.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Short-circuit logical conjunction (`AND`) over a list of `loob` expressions
closed by `==`. Evaluates left-to-right and stops as soon as any predicate
evaluates false (`1`).

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  [a=@u32 b=@u32]
^-  @loob
?&  (gt a 0)
    (lt b 64)
==
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`?&` (`wutpam`)](wutpam.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `and_loob(a, b)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`wut`)

- **Parent Family:** [`?` `wut` -- conditionals & guards](families/wut.md)
- **Same-Family Siblings (7):** [`?:` (`wutcol`)](wutcol.md), [`?>` (`wutgar`)](wutgar.md), [`?<` (`wutgal`)](wutgal.md), [`?-` (`wuthep`)](wuthep.md), [`?~` (`wutsig`)](wutsig.md), [`?|` (`wutbar`)](wutbar.md), [`?!` (`wutzap`)](wutzap.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`?:`](wutcol.md) | [`wutcol`](wutcol.md) | [`wut`](families/wut.md) | Two-branch conditional |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |
| [`?\|`](wutbar.md) | [`wutbar`](wutbar.md) | [`wut`](families/wut.md) | Short-circuit logical OR |
| [`?!`](wutzap.md) | [`wutzap`](wutzap.md) | [`wut`](families/wut.md) | Invert loob boolean |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_shop_gate.rye`](../../../languages/glow/rune_shop_gate.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`?&` `wutpam`)

Factor multi-clause `?&` (`and`) checks into short named `=/` loob flags
(`ok-bounds`, `ok-digest`) so every line stays under `80` columns and reads
smoothly in Bloom ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?&` `wutpam`](wutpam.md)
**Rune Ring (21/48):** Prev: [`?~` `wutsig`](wutsig.md) | Next: [`?|` `wutbar`](wutbar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
