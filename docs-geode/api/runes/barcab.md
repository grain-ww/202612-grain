# Glow Rune `|_` (`barcab`) -- Stateful pure door

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `37/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|_` `barcab`](barcab.md)
**Rune Ring (37/48):** Prev: [`/~` `fassig`](fassig.md) | Next: [`=^` `tisket`](tisket.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `\|_` |
| Spoken Name | `barcab` |
| Parent Family | [`\|` `bar`](families/bar.md) (cores, gates, doors, loops) |
| Status | **live** |
| Arity / Shape | `state ++arm+ --` |
| Summary | Stateful pure door |
| TAME Rye Lowering | `pub const Door = struct { s: S }` |
| Parser Stage | [`trellis_ast`](../../../languages/glow/trellis/trellis_ast.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Constructs a stateful pure door parameterized by an explicit state sample and
holding `++` arms sealed by `--`. Every state transition returns `[product
next-door]` purely, lowering to a Rye state struct.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|_  count=@u64
++  tick
  ^-  [@u64 _this]
  :-  count  this(count (add count 1))
--
```

**Runes linked in this example:** [`|_` (`barcab`)](barcab.md), [`++` (`luslus`)](luslus.md), [`^-` (`kethep`)](kethep.md), [`:-` (`colhep`)](colhep.md), [`--` (`hephep`)](hephep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `pub const Door = struct { s: S }`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`bar`)

- **Parent Family:** [`|` `bar` -- cores, gates, doors, loops](families/bar.md)
- **Same-Family Siblings (6):** [`|+` (`barlus`)](barlus.md), [`|-` (`barhep`)](barhep.md), [`|%` (`barcen`)](barcen.md), [`|=` (`bartis`)](bartis.md), [`|^` (`barket`)](barket.md), [`--` (`hephep`)](hephep.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`=^`](tisket.md) | [`tisket`](tisket.md) | [`tis`](families/tis.md) | Thread [prod next_st] |
| [`++`](luslus.md) | [`luslus`](luslus.md) | [`lus`](families/lus.md) | Named computation arm |
| [`--`](hephep.md) | [`hephep`](hephep.md) | [`bar`](families/bar.md) | Close \|%, \|^, or \|_ core |
| [`:-`](colhep.md) | [`colhep`](colhep.md) | [`col`](families/col.md) | Construct 2-tuple (pair) |
| [`%=`](centis.md) | [`centis`](centis.md) | [`cen`](families/cen.md) | Functional update/recur |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/trellis/trellis_ast.rye`](../../../languages/glow/trellis/trellis_ast.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`|_` `barcab`)

Name every `|_` door state sample with a full vowel-bearing English noun
(`cursor-state`, `ring-window`) and place one `<= 80`-col `::` Teacher-at-the-Door
line directly above each `++` arm explaining how state advances purely
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#185`](../../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|_` `barcab`](barcab.md)
**Rune Ring (37/48):** Prev: [`/~` `fassig`](fassig.md) | Next: [`=^` `tisket`](tisket.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
