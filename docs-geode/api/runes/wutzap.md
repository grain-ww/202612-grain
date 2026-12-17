# Glow Rune `?!` (`wutzap`) -- Invert loob boolean

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `41/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?!` `wutzap`](wutzap.md)
**Rune Ring (41/48):** Prev: [`=~` `tissig`](tissig.md) | Next: [`;~` `micsig`](micsig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `?!` |
| Spoken Name | `wutzap` |
| Parent Family | [`?` `wut`](families/wut.md) (conditionals & guards) |
| Status | **live** |
| Arity / Shape | `expr` |
| Summary | Invert loob boolean |
| TAME Rye Lowering | `if (loob == 0) 1 else 0` |
| Parser Stage | [`cord_interp`](../../../languages/glow/front/cord_interp.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Inverts a `loob` truth value (`0` -> `1`, `1` -> `0`). Keeps boolean polarity
explicit and verified across `truth_semantics.rye` and `rune_48_lower.rye`.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  ready=@loob
^-  @loob
?!  ready
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`?!` (`wutzap`)](wutzap.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `if (loob == 0) 1 else 0`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`wut`)

- **Parent Family:** [`?` `wut` -- conditionals & guards](families/wut.md)
- **Same-Family Siblings (7):** [`?:` (`wutcol`)](wutcol.md), [`?>` (`wutgar`)](wutgar.md), [`?<` (`wutgal`)](wutgal.md), [`?-` (`wuthep`)](wuthep.md), [`?~` (`wutsig`)](wutsig.md), [`?&` (`wutpam`)](wutpam.md), [`?|` (`wutbar`)](wutbar.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`?:`](wutcol.md) | [`wutcol`](wutcol.md) | [`wut`](families/wut.md) | Two-branch conditional |
| [`?&`](wutpam.md) | [`wutpam`](wutpam.md) | [`wut`](families/wut.md) | Short-circuit logical AND |
| [`?\|`](wutbar.md) | [`wutbar`](wutbar.md) | [`wut`](families/wut.md) | Short-circuit logical OR |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |
| [`?<`](wutgal.md) | [`wutgal`](wutgal.md) | [`wut`](families/wut.md) | Negative assertion guard |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/front/cord_interp.rye`](../../../languages/glow/front/cord_interp.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`?!` `wutzap`)

Remember Glow's Hoon loob polarity (`0` means yes, `1` means barred) and write
affirmative helper names (`is-member`, `has-digest`) so `?!` inversions stay
crystal clear for eighth-graders in Bloom
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?!` `wutzap`](wutzap.md)
**Rune Ring (41/48):** Prev: [`=~` `tissig`](tissig.md) | Next: [`;~` `micsig`](micsig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
