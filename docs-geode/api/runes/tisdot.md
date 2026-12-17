# Glow Rune `=.` (`tisdot`) -- Rebind subject purely

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `6/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=.` `tisdot`](tisdot.md)
**Rune Ring (6/48):** Prev: [`=/` `tisfas`](tisfas.md) | Next: [`=*` `tistar`](tistar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `=.` |
| Spoken Name | `tisdot` |
| Parent Family | [`=` `tis`](families/tis.md) (subject bindings & state) |
| Status | **live** |
| Arity / Shape | `wing val body` |
| Summary | Rebind subject purely |
| TAME Rye Lowering | `subj.field = val;` |
| Parser Stage | [`mutate`](../../../languages/glow/rune_mutate.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Produces a fresh subject copy with one named wing updated to a new value,
leaving prior bindings intact. Ideal for pure field updates inside bounded
loops and door arms.

---

## 3. Idiomatic Glow Example & Runes Used

```text
|=  row=ledger-row
^-  ledger-row
=.  amount.row  (add amount.row 1)
row
```

**Runes linked in this example:** [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`=.` (`tisdot`)](tisdot.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `subj.field = val;`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`tis`)

- **Parent Family:** [`=` `tis` -- subject bindings & state](families/tis.md)
- **Same-Family Siblings (4):** [`=/` (`tisfas`)](tisfas.md), [`=*` (`tistar`)](tistar.md), [`=^` (`tisket`)](tisket.md), [`=~` (`tissig`)](tissig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`=^`](tisket.md) | [`tisket`](tisket.md) | [`tis`](families/tis.md) | Thread [prod next_st] |
| [`%*`](centar.md) | [`centar`](centar.md) | [`cen`](families/cen.md) | Update record fields |
| [`%=`](centis.md) | [`centis`](centis.md) | [`cen`](families/cen.md) | Functional update/recur |
| [`\|-`](barhep.md) | [`barhep`](barhep.md) | [`bar`](families/bar.md) | Bounded loop / trap entry |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_mutate.rye`](../../../languages/glow/rune_mutate.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`=.` `tisdot`)

Use `=.` with full vowel-bearing field names (`=. ring.tail (add ring.tail 1)`)
so every pure state update reads like a clear English sentence for Bloom
learners ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#184`](../../architecture/clear-written-glow-zero-cryptic-repo-wide.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `tis`](families/tis.md) -> [`=.` `tisdot`](tisdot.md)
**Rune Ring (6/48):** Prev: [`=/` `tisfas`](tisfas.md) | Next: [`=*` `tistar`](tistar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
