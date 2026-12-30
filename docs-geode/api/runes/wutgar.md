# Glow Rune `?>` (`wutgar`) -- Positive assertion guard

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `17/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?>` `wutgar`](wutgar.md)
**Rune Ring (17/48):** Prev: [`?:` `wutcol`](wutcol.md) | Next: [`?<` `wutgal`](wutgal.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `?>` |
| Spoken Name | `wutgar` |
| Parent Family | [`?` `wut`](families/wut.md) (conditionals & guards) |
| Status | **live** |
| Arity / Shape | `cond body` |
| Summary | Positive assertion guard |
| TAME Rye Lowering | `if (c != 0) return Err` |
| Parser Stage | [`assert`](../../../languages/glow/rune_assert.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`glow_to_rye_emitter`](../../../languages/glow/mill/glow_to_rye_emitter.rye) |

---

## 2. Purpose & TAME Semantics

Positive assertion guard: proceeds into the body when the `loob` condition
holds (`0`), and halts with a structured TAME error when violated. Pairs with
`~|` (`sigbar`) for static refusal messages.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  cap=@u32
^-  @u32
~|  'cap-positive'
?>  (gt cap 0)
cap
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`~|` (`sigbar`)](sigbar.md), [`?>` (`wutgar`)](wutgar.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `if (c != 0) return Err`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`wut`)

- **Parent Family:** [`?` `wut` -- conditionals & guards](families/wut.md)
- **Same-Family Siblings (7):** [`?:` (`wutcol`)](wutcol.md), [`?<` (`wutgal`)](wutgal.md), [`?-` (`wuthep`)](wuthep.md), [`?~` (`wutsig`)](wutsig.md), [`?&` (`wutpam`)](wutpam.md), [`?|` (`wutbar`)](wutbar.md), [`?!` (`wutzap`)](wutzap.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`~\|`](sigbar.md) | [`sigbar`](sigbar.md) | [`sig`](families/sig.md) | Static refusal trail |
| [`!:`](zapcol.md) | [`zapcol`](zapcol.md) | [`zap`](families/zap.md) | Enable line:col trail |
| [`!!`](zapzap.md) | [`zapzap`](zapzap.md) | [`zap`](families/zap.md) | Unreachable refusal |
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_assert.rye`](../../../languages/glow/rune_assert.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/glow_to_rye_emitter.rye`](../../../languages/glow/mill/glow_to_rye_emitter.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`?>` `wutgar`)

Pair every `?>` positive assertion directly below a readable `~|` refusal cord
(`~| 'shard-count-must-be-positive'` / `?> (gth shards 0)`) so every invariant
teaches itself to Bloom readers
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?>` `wutgar`](wutgar.md)
**Rune Ring (17/48):** Prev: [`?:` `wutcol`](wutcol.md) | Next: [`?<` `wutgal`](wutgal.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
