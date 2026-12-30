# Glow Rune `|%` (`barcen`) -- Multi-arm module core

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `10/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|%` `barcen`](barcen.md)
**Rune Ring (10/48):** Prev: [`|-` `barhep`](barhep.md) | Next: [`|=` `bartis`](bartis.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `\|%` |
| Spoken Name | `barcen` |
| Parent Family | [`\|` `bar`](families/bar.md) (cores, gates, doors, loops) |
| Status | **live** |
| Arity / Shape | `++arm+ --` |
| Summary | Multi-arm module core |
| TAME Rye Lowering | `pub const Core = struct` |
| Parser Stage | [`core`](../../../languages/glow/rune_core.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`glow_to_rye_emitter`](../../../languages/glow/mill/glow_to_rye_emitter.rye) |

---

## 2. Purpose & TAME Semantics

Constructs a multi-arm module core holding `+$` shapes and `++` pure arms,
sealed at the bottom by `--` (`hephep`). Lowers directly to a namespaced Rye
`pub const Core = struct { ... }`.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|%
+$  point  $:  x=@u32  y=@u32  ==
++  origin  ^-  point  :-  0  0
--
```

**Runes linked in this example:** [`|%` (`barcen`)](barcen.md), [`+$` (`lusbuc`)](lusbuc.md), [`$:` (`buccol`)](buccol.md), [`++` (`luslus`)](luslus.md), [`^-` (`kethep`)](kethep.md), [`:-` (`colhep`)](colhep.md), [`--` (`hephep`)](hephep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `pub const Core = struct`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`bar`)

- **Parent Family:** [`|` `bar` -- cores, gates, doors, loops](families/bar.md)
- **Same-Family Siblings (6):** [`|+` (`barlus`)](barlus.md), [`|-` (`barhep`)](barhep.md), [`|=` (`bartis`)](bartis.md), [`|^` (`barket`)](barket.md), [`--` (`hephep`)](hephep.md), [`|_` (`barcab`)](barcab.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`++`](luslus.md) | [`luslus`](luslus.md) | [`lus`](families/lus.md) | Named computation arm |
| [`+$`](lusbuc.md) | [`lusbuc`](lusbuc.md) | [`lus`](families/lus.md) | Define named shape arm |
| [`--`](hephep.md) | [`hephep`](hephep.md) | [`bar`](families/bar.md) | Close \|%, \|^, or \|_ core |
| [`~%`](sigcen.md) | [`sigcen`](sigcen.md) | [`sig`](families/sig.md) | Verified Rye intrinsic |
| [`/+`](faslus.md) | [`faslus`](faslus.md) | [`fas`](families/fas.md) | Import pure gate or fold |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_core.rye`](../../../languages/glow/rune_core.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/glow_to_rye_emitter.rye`](../../../languages/glow/mill/glow_to_rye_emitter.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`|%` `barcen`)

Every `|%` multi-arm core opens right below the file's `/!` frame budget, `/-`
imports, and `+$` shapes; order its `++` arms from tiny pure helpers up to
`glow-main` so Bloom eighth-graders read each module smoothly top to bottom
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#185`](../../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `bar`](families/bar.md) -> [`|%` `barcen`](barcen.md)
**Rune Ring (10/48):** Prev: [`|-` `barhep`](barhep.md) | Next: [`|=` `bartis`](bartis.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
