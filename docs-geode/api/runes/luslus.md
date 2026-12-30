# Glow Rune `++` (`luslus`) -- Named computation arm

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `13/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `lus`](families/lus.md) -> [`++` `luslus`](luslus.md)
**Rune Ring (13/48):** Prev: [`|^` `barket`](barket.md) | Next: [`--` `hephep`](hephep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `++` |
| Spoken Name | `luslus` |
| Parent Family | [`+` `lus`](families/lus.md) (chapter arms & shape defs) |
| Status | **live** |
| Arity / Shape | `name expr` |
| Summary | Named computation arm |
| TAME Rye Lowering | `pub fn arm_name(...)` |
| Parser Stage | [`core`](../../../languages/glow/rune_core.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`glow_to_rye_emitter`](../../../languages/glow/mill/glow_to_rye_emitter.rye) |

---

## 2. Purpose & TAME Semantics

Defines a named computation arm inside a `|%`, `|^`, or `|_` core. An arm may
evaluate to a constant value or a `|=` gate, lowering to a public Rye function
or constant on the enclosing struct.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|%
++  inc
  |=  n=@u64
  ^-  @u64
  (add n 1)
--
```

**Runes linked in this example:** [`|%` (`barcen`)](barcen.md), [`++` (`luslus`)](luslus.md), [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`--` (`hephep`)](hephep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `pub fn arm_name(...)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`lus`)

- **Parent Family:** [`+` `lus` -- chapter arms & shape defs](families/lus.md)
- **Same-Family Siblings (1):** [`+$` (`lusbuc`)](lusbuc.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`\|%`](barcen.md) | [`barcen`](barcen.md) | [`bar`](families/bar.md) | Multi-arm module core |
| [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | Pure single-entry gate |
| [`\|_`](barcab.md) | [`barcab`](barcab.md) | [`bar`](families/bar.md) | Stateful pure door |
| [`\|^`](barket.md) | [`barket`](barket.md) | [`bar`](families/bar.md) | Core with default arm |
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

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`++` `luslus`)

Under Grain's permanent `0/0` Zero-Boilerplate wall, place one warm `<= 80`-col
`::` Teacher-at-the-Door sentence directly above every `++` arm explaining what
it computes and guards for Bloom readers
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#185`](../../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `lus`](families/lus.md) -> [`++` `luslus`](luslus.md)
**Rune Ring (13/48):** Prev: [`|^` `barket`](barket.md) | Next: [`--` `hephep`](hephep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
