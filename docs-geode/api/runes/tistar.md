# Glow Rune `=*` (`tistar`) -- Deferred expr alias

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `7/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=*` `tistar`](tistar.md)
**Rune Ring (7/48):** Prev: [`=.` `tisdot`](tisdot.md) | Next: [`|+` `barlus`](barlus.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `=*` |
| Spoken Name | `tistar` |
| Parent Family | [`=` `tis`](families/tis.md) (subject bindings & state) |
| Status | **live** |
| Arity / Shape | `name expr body` |
| Summary | Deferred expr alias |
| TAME Rye Lowering | `inline alias expr` |
| Parser Stage | [`alias`](../../../languages/glow/rune_alias.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Binds a zero-cost deferred expression alias in scope so repeated
sub-expressions read cleanly while expanding inline at each use site during
Pith and Mill lowering.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  x=@u64
^-  @u64
=*  sq  (mul x x)
(add sq sq)
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`=*` (`tistar`)](tistar.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `inline alias expr`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`tis`)

- **Parent Family:** [`=` `tis` -- subject bindings & state](families/tis.md)
- **Same-Family Siblings (4):** [`=/` (`tisfas`)](tisfas.md), [`=.` (`tisdot`)](tisdot.md), [`=^` (`tisket`)](tisket.md), [`=~` (`tissig`)](tissig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`=.`](tisdot.md) | [`tisdot`](tisdot.md) | [`tis`](families/tis.md) | Rebind subject purely |
| [`=~`](tissig.md) | [`tissig`](tissig.md) | [`tis`](families/tis.md) | Linear subject pipeline |
| [`++`](luslus.md) | [`luslus`](luslus.md) | [`lus`](families/lus.md) | Named computation arm |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_alias.rye`](../../../languages/glow/rune_alias.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`=*` `tistar`)

Use `=*` deferred aliases sparingly for short, readable expressions and prefer
typed `=/` bindings whenever an intermediate value deserves a permanent name in
Bloom walkthroughs ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=*` `tistar`](tistar.md)
**Rune Ring (7/48):** Prev: [`=.` `tisdot`](tisdot.md) | Next: [`|+` `barlus`](barlus.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
