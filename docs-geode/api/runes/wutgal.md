# Glow Rune `?<` (`wutgal`) -- Negative assertion guard

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `18/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?<` `wutgal`](wutgal.md)
**Rune Ring (18/48):** Prev: [`?>` `wutgar`](wutgar.md) | Next: [`?-` `wuthep`](wuthep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `?<` |
| Spoken Name | `wutgal` |
| Parent Family | [`?` `wut`](families/wut.md) (conditionals & guards) |
| Status | **live** |
| Arity / Shape | `cond body` |
| Summary | Negative assertion guard |
| TAME Rye Lowering | `if (c == 0) return Err` |
| Parser Stage | [`assert`](../../../languages/glow/rune_assert.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Inverse assertion guard: proceeds into the body when the `loob` condition
evaluates false (`1`), halting cleanly with a named error otherwise. Pairs with
`~|` (`sigbar`) to document the violated check.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  full=@loob
^-  @u32
~|  'slot-open'
?<  full
1
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`~|` (`sigbar`)](sigbar.md), [`?<` (`wutgal`)](wutgal.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `if (c == 0) return Err`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`wut`)

- **Parent Family:** [`?` `wut` -- conditionals & guards](families/wut.md)
- **Same-Family Siblings (7):** [`?:` (`wutcol`)](wutcol.md), [`?>` (`wutgar`)](wutgar.md), [`?-` (`wuthep`)](wuthep.md), [`?~` (`wutsig`)](wutsig.md), [`?&` (`wutpam`)](wutpam.md), [`?|` (`wutbar`)](wutbar.md), [`?!` (`wutzap`)](wutzap.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`~\|`](sigbar.md) | [`sigbar`](sigbar.md) | [`sig`](families/sig.md) | Static refusal trail |
| [`!:`](zapcol.md) | [`zapcol`](zapcol.md) | [`zap`](families/zap.md) | Enable line:col trail |
| [`!!`](zapzap.md) | [`zapzap`](zapzap.md) | [`zap`](families/zap.md) | Unreachable refusal |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_assert.rye`](../../../languages/glow/rune_assert.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`?<` `wutgal`)

Precede every `?<` refusal guard with a plain-English `~|` tag naming the exact
disallowed case so Bloom students learn immediately what condition stays barred
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?<` `wutgal`](wutgal.md)
**Rune Ring (18/48):** Prev: [`?>` `wutgar`](wutgar.md) | Next: [`?-` `wuthep`](wuthep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
