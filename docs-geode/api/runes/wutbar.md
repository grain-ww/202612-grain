# Glow Rune `?|` (`wutbar`) -- Short-circuit logical OR

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `22/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?|` `wutbar`](wutbar.md)
**Rune Ring (22/48):** Prev: [`?&` `wutpam`](wutpam.md) | Next: [`:-` `colhep`](colhep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `?\|` |
| Spoken Name | `wutbar` |
| Parent Family | [`?` `wut`](families/wut.md) (conditionals & guards) |
| Status | **live** |
| Arity / Shape | `expr+ ==` |
| Summary | Short-circuit logical OR |
| TAME Rye Lowering | `or_loob(a, b)` |
| Parser Stage | [`shop_gate`](../../../languages/glow/rune_shop_gate.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Short-circuit logical disjunction (`OR`) over a list of `loob` expressions
closed by `==`. Evaluates left-to-right and succeeds as soon as any predicate
holds (`0`).

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  [a=@u32 b=@u32]
^-  @loob
?|  (eq a 0)
    (eq b 0)
==
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`?|` (`wutbar`)](wutbar.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `or_loob(a, b)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`wut`)

- **Parent Family:** [`?` `wut` -- conditionals & guards](families/wut.md)
- **Same-Family Siblings (7):** [`?:` (`wutcol`)](wutcol.md), [`?>` (`wutgar`)](wutgar.md), [`?<` (`wutgal`)](wutgal.md), [`?-` (`wuthep`)](wuthep.md), [`?~` (`wutsig`)](wutsig.md), [`?&` (`wutpam`)](wutpam.md), [`?!` (`wutzap`)](wutzap.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`?:`](wutcol.md) | [`wutcol`](wutcol.md) | [`wut`](families/wut.md) | Two-branch conditional |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |
| [`?&`](wutpam.md) | [`wutpam`](wutpam.md) | [`wut`](families/wut.md) | Short-circuit logical AND |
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

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`?|` `wutbar`)

Bind long `?|` (`or`) conditions to descriptive `=/` loob names (`is-power-two`,
`is-admin-role`) so every compound test stays under `80` columns and reads
plainly in Bloom ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?|` `wutbar`](wutbar.md)
**Rune Ring (22/48):** Prev: [`?&` `wutpam`](wutpam.md) | Next: [`:-` `colhep`](colhep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
