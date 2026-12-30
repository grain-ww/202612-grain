# Glow Rune `%*` (`centar`) -- Update record fields

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `30/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%*` `centar`](centar.md)
**Rune Ring (30/48):** Prev: [`%^` `cenket`](cenket.md) | Next: [`/-` `fashep`](fashep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `%*` |
| Spoken Name | `centar` |
| Parent Family | [`%` `cen`](families/cen.md) (calls & functional updates) |
| Status | **live** |
| Arity / Shape | `mold init upd+` |
| Summary | Update record fields |
| TAME Rye Lowering | `Mold{ .f = upd }` |
| Parser Stage | [`calln`](../../../languages/glow/rune_calln.rye) |
| Assay Stage | [`assay_bounds`](../../../languages/glow/assay/assay_bounds.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Constructs or updates a named record mold by specifying field overrides,
lowering to a static Rye struct literal `Mold{ .f = upd }`.

---

## 3. Idiomatic Glow Example & Runes Used

```text
++  fresh-row
  ^-  ledger-row
  %*  ledger-row
    stamp   20261213232500
    amount  60
  ==
```

**Runes linked in this example:** [`++` (`luslus`)](luslus.md), [`^-` (`kethep`)](kethep.md), [`%*` (`centar`)](centar.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `Mold{ .f = upd }`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`cen`)

- **Parent Family:** [`%` `cen` -- calls & functional updates](families/cen.md)
- **Same-Family Siblings (4):** [`%-` (`cenhep`)](cenhep.md), [`%+` (`cenlus`)](cenlus.md), [`%^` (`cenket`)](cenket.md), [`%=` (`centis`)](centis.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`+$`](lusbuc.md) | [`lusbuc`](lusbuc.md) | [`lus`](families/lus.md) | Define named shape arm |
| [`=.`](tisdot.md) | [`tisdot`](tisdot.md) | [`tis`](families/tis.md) | Rebind subject purely |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/rune_calln.rye`](../../../languages/glow/rune_calln.rye)
- Assay prover: [`languages/glow/assay/assay_bounds.rye`](../../../languages/glow/assay/assay_bounds.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`%*` `centar`)

When initializing or updating a record with `%*` (`new-struct`), spell every
field name in full vowel-bearing English matching its `+$` declaration so Bloom
readers match fields to values effortlessly
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md),
[Geode `#184`](../../architecture/clear-written-glow-zero-cryptic-repo-wide.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `cen`](families/cen.md) -> [`%*` `centar`](centar.md)
**Rune Ring (30/48):** Prev: [`%^` `cenket`](cenket.md) | Next: [`/-` `fashep`](fashep.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
