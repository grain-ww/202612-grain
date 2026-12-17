# Glow Rune `!!` (`zapzap`) -- Unreachable refusal

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `48/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `zap`](families/zap.md) -> [`!!` `zapzap`](zapzap.md)
**Rune Ring (48/48):** Prev: [`!:` `zapcol`](zapcol.md) | Next: [`+$` `lusbuc`](lusbuc.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `!!` |
| Spoken Name | `zapzap` |
| Parent Family | [`!` `zap`](families/zap.md) (refusal & span trails) |
| Status | **live** |
| Arity / Shape | `(crash)` |
| Summary | Unreachable refusal |
| TAME Rye Lowering | `return error.UnreachableZapZapTrap` |
| Parser Stage | [`trace_trail`](../../../languages/glow/front/trace_trail.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Explicitly marks an unreachable branch or refusal trap, lowering to a typed Rye
error (`return error.UnreachableZapZapTrap`). Pairs with `~|` (`sigbar`) and
`!:` (`zapcol`) for crisp fail-stop diagnostics.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  tag=@u32
^-  @u32
?:  (lt tag 4)
  tag
~|  'tag-out-of-range'
!!
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`?:` (`wutcol`)](wutcol.md), [`~|` (`sigbar`)](sigbar.md), [`!!` (`zapzap`)](zapzap.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `return error.UnreachableZapZapTrap`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`zap`)

- **Parent Family:** [`!` `zap` -- refusal & span trails](families/zap.md)
- **Same-Family Siblings (1):** [`!:` (`zapcol`)](zapcol.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`~\|`](sigbar.md) | [`sigbar`](sigbar.md) | [`sig`](families/sig.md) | Static refusal trail |
| [`?-`](wuthep.md) | [`wuthep`](wuthep.md) | [`wut`](families/wut.md) | Exhaustive tag switch |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |
| [`?:`](wutcol.md) | [`wutcol`](wutcol.md) | [`wut`](families/wut.md) | Two-branch conditional |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/front/trace_trail.rye`](../../../languages/glow/front/trace_trail.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`!!` `zapzap`)

Place a descriptive `~|` refusal cord right before any `!!` unreachable trap so
every reader in Bloom sees which impossible branch the compiler proved barred
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `zap`](families/zap.md) -> [`!!` `zapzap`](zapzap.md)
**Rune Ring (48/48):** Prev: [`!:` `zapcol`](zapcol.md) | Next: [`+$` `lusbuc`](lusbuc.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
