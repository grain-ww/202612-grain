# Glow Rune `?-` (`wuthep`) -- Exhaustive tag switch

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `19/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?-` `wuthep`](wuthep.md)
**Rune Ring (19/48):** Prev: [`?<` `wutgal`](wutgal.md) | Next: [`?~` `wutsig`](wutsig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `?-` |
| Spoken Name | `wuthep` |
| Parent Family | [`?` `wut`](families/wut.md) (conditionals & guards) |
| Status | **live** |
| Arity / Shape | `subj arm+ ==` |
| Summary | Exhaustive tag switch |
| TAME Rye Lowering | `switch (tag) { ... }` |
| Parser Stage | [`switch`](../../../languages/glow/rune_switch.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Exhaustive tag switch over a `$%` union subject, closed by `==`. Assay verifies
every declared tag appears in the switch table, eliminating unhandled-variant
surprises on metal.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  v=verdict
^-  @u64
?-  v
  [%ok val]    val
  [%err code]  0
==
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`?-` (`wuthep`)](wuthep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `switch (tag) { ... }`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`wut`)

- **Parent Family:** [`?` `wut` -- conditionals & guards](families/wut.md)
- **Same-Family Siblings (7):** [`?:` (`wutcol`)](wutcol.md), [`?>` (`wutgar`)](wutgar.md), [`?<` (`wutgal`)](wutgal.md), [`?~` (`wutsig`)](wutsig.md), [`?&` (`wutpam`)](wutpam.md), [`?|` (`wutbar`)](wutbar.md), [`?!` (`wutzap`)](wutzap.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`$%`](buccen.md) | [`buccen`](buccen.md) | [`buc`](families/buc.md) | Tagged union shape |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |
| [`!!`](zapzap.md) | [`zapzap`](zapzap.md) | [`zap`](families/zap.md) | Unreachable refusal |
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_switch.rye`](../../../languages/glow/rune_switch.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`?-` `wuthep`)

Use exhaustive `?-` switches over clear `$%` enum names (`[queued=1
delivered=2 dead-letter=3]`) instead of raw numbers so Bloom learners see every
legal outcome explicitly handled
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `wut`](families/wut.md) -> [`?-` `wuthep`](wuthep.md)
**Rune Ring (19/48):** Prev: [`?<` `wutgal`](wutgal.md) | Next: [`?~` `wutsig`](wutsig.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
