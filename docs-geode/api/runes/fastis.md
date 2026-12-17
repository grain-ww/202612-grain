# Glow Rune `/=` (`fastis`) -- Brix infuse override

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `32/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/=` `fastis`](fastis.md)
**Rune Ring (32/48):** Prev: [`/-` `fashep`](fashep.md) | Next: [`/*` `fastar`](fastar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `/=` |
| Spoken Name | `fastis` |
| Parent Family | [`/` `fas`](families/fas.md) (Sheaf imports & pins) |
| Status | **live** |
| Arity / Shape | `alias target` |
| Summary | Brix infuse override |
| TAME Rye Lowering | `brix_infuse(alias, tgt)` |
| Parser Stage | [`sheaf_resolve`](../../../languages/glow/sheaf/sheaf_resolve.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Binds a local Brix infusion alias to an explicit target path or module override
during Sheaf resolution, enabling clean site-local wiring with audited
provenance.

---

## 3. Idiomatic Glow Example & Runes Used

```text
/=  clock-src  modules/sundial/clock.glow
/+  clock-src
++  now  ^-  @u64  %-  read-stamp  clock-src
```

**Runes linked in this example:** [`/=` (`fastis`)](fastis.md), [`/+` (`faslus`)](faslus.md), [`++` (`luslus`)](luslus.md), [`^-` (`kethep`)](kethep.md), [`%-` (`cenhep`)](cenhep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `brix_infuse(alias, tgt)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`fas`)

- **Parent Family:** [`/` `fas` -- Sheaf imports & pins](families/fas.md)
- **Same-Family Siblings (6):** [`/+` (`faslus`)](faslus.md), [`/-` (`fashep`)](fashep.md), [`/*` (`fastar`)](fastar.md), [`/$` (`fasbuc`)](fasbuc.md), [`/%` (`fascen`)](fascen.md), [`/~` (`fassig`)](fassig.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | Typed lexical binding |
| [`\|%`](barcen.md) | [`barcen`](barcen.md) | [`bar`](families/bar.md) | Multi-arm module core |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/sheaf/sheaf_resolve.rye`](../../../languages/glow/sheaf/sheaf_resolve.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Companion Geode doc (Brix infusion templates and audited overrides): [`docs-geode/operations/brix-infusion-and-jailed-custody.md`](../../../docs-geode/operations/brix-infusion-and-jailed-custody.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`/=` `fastis`)

Add one short `::` sentence explaining why a `/=` Brix infuse override binds a
specific local alias so every personal-OS steward traces overrides clearly
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `fas`](families/fas.md) -> [`/=` `fastis`](fastis.md)
**Rune Ring (32/48):** Prev: [`/-` `fashep`](fashep.md) | Next: [`/*` `fastar`](fastar.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
