# Glow Rune `/-` (`fashep`) -- Import shape via Sheaf

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `31/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/-` `fashep`](fashep.md)
**Rune Ring (31/48):** Prev: [`%*` `centar`](centar.md) | Next: [`/=` `fastis`](fastis.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `/-` |
| Spoken Name | `fashep` |
| Parent Family | [`/` `fas`](families/fas.md) (Sheaf imports & pins) |
| Status | **live** |
| Arity / Shape | `shape-name+` |
| Summary | Import shape via Sheaf |
| TAME Rye Lowering | `const shapes = @import(...)` |
| Parser Stage | [`sheaf_resolve`](../../../languages/glow/sheaf/sheaf_resolve.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Imports named `+$` shape definitions from another Sheaf module into the current
scope, keeping types shared across files with one source of truth.

---

## 3. Idiomatic Glow Example & Runes Used

```text
/-  ledger-shapes
++  zero-row
  ^-  ledger-row
  :-  0  0
```

**Runes linked in this example:** [`/-` (`fashep`)](fashep.md), [`++` (`luslus`)](luslus.md), [`^-` (`kethep`)](kethep.md), [`:-` (`colhep`)](colhep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `const shapes = @import(...)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`fas`)

- **Parent Family:** [`/` `fas` -- Sheaf imports & pins](families/fas.md)
- **Same-Family Siblings (6):** [`/+` (`faslus`)](faslus.md), [`/=` (`fastis`)](fastis.md), [`/*` (`fastar`)](fastar.md), [`/$` (`fasbuc`)](fasbuc.md), [`/%` (`fascen`)](fascen.md), [`/~` (`fassig`)](fassig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`+$`](lusbuc.md) | [`lusbuc`](lusbuc.md) | [`lus`](families/lus.md) | Define named shape arm |
| [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | Positional record shape |
| [`$%`](buccen.md) | [`buccen`](buccen.md) | [`buc`](families/buc.md) | Tagged union shape |
| [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | Checked type cast |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/sheaf/sheaf_resolve.rye`](../../../languages/glow/sheaf/sheaf_resolve.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Companion Geode doc (Chronological shape contracts across modules): [`docs-geode/api/chronological-versioning.md`](../../../docs-geode/api/chronological-versioning.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`/-` `fashep`)

Pick short, readable Sheaf aliases (`/- core=...`, `/- mio=...`, `/- rsign=...`)
so every cross-module reference (`core.bytes-sum32`, `mio.write_stderr`) reads
cleanly for Bloom learners ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/-` `fashep`](fashep.md)
**Rune Ring (31/48):** Prev: [`%*` `centar`](centar.md) | Next: [`/=` `fastis`](fastis.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
