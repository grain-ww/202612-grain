# Glow Rune `~%` (`sigcen`) -- Verified Rye intrinsic

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `46/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `sig`](families/sig.md) -> [`~%` `sigcen`](sigcen.md)
**Rune Ring (46/48):** Prev: [`~|` `sigbar`](sigbar.md) | Next: [`!:` `zapcol`](zapcol.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `~%` |
| Spoken Name | `sigcen` |
| Parent Family | [`~` `sig`](families/sig.md) (pure traces & intrinsics) |
| Status | **live** |
| Arity / Shape | `%jet core` |
| Summary | Verified Rye intrinsic |
| TAME Rye Lowering | `intrinsic_jet(tag, core)` |
| Parser Stage | [`intrinsic_bridge`](../../../languages/glow/front/intrinsic_bridge.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Binds a core to a witness-verified Rye intrinsic jet (`intrinsic_jet(tag,
core)`). Glow's Ring-0 bijection witnesses prove the fast Rye twin agrees
bit-for-bit with the pure Glow core.

---

## 3. Idiomatic Glow Example & Runes Used

```text
~%  %sha3-nib  +  ~
|%
++  hash  |=  b=@bytes  ^-  @u256  (sha3 b)
--
```

**Runes linked in this example:** [`~%` (`sigcen`)](sigcen.md), [`|%` (`barcen`)](barcen.md), [`++` (`luslus`)](luslus.md), [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`--` (`hephep`)](hephep.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `intrinsic_jet(tag, core)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`sig`)

- **Parent Family:** [`~` `sig` -- pure traces & intrinsics](families/sig.md)
- **Same-Family Siblings (2):** [`~&` (`sigpam`)](sigpam.md), [`~|` (`sigbar`)](sigbar.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`\|%`](barcen.md) | [`barcen`](barcen.md) | [`bar`](families/bar.md) | Multi-arm module core |
| [`++`](luslus.md) | [`luslus`](luslus.md) | [`lus`](families/lus.md) | Named computation arm |
| [`/+`](faslus.md) | [`faslus`](faslus.md) | [`fas`](families/fas.md) | Import pure gate or fold |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/front/intrinsic_bridge.rye`](../../../languages/glow/front/intrinsic_bridge.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)
- Companion Geode doc (Ring-0 bijection: Glow cores beside Rye intrinsic twins): [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`~%` `sigcen`)

Place a plain `::` comment right before any `~%` or `~%!` Ring-0 metal
intrinsic (`mio.write_stderr`, `rsign.write_signed_receipt`) so Bloom learners
see exactly where pure Glow meets verified Rye I/O
([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `sig`](families/sig.md) -> [`~%` `sigcen`](sigcen.md)
**Rune Ring (46/48):** Prev: [`~|` `sigbar`](sigbar.md) | Next: [`!:` `zapcol`](zapcol.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
