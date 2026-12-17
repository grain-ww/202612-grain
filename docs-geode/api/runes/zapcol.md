# Glow Rune `!:` (`zapcol`) -- Enable line:col trail

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`live` -- Rune `47/48`)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `zap`](families/zap.md) -> [`!:` `zapcol`](zapcol.md)
**Rune Ring (47/48):** Prev: [`~%` `sigcen`](sigcen.md) | Next: [`!!` `zapzap`](zapzap.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## 1. Canonical Specification

| Property | Measured Truth |
|---|---|
| Digraph | `!:` |
| Spoken Name | `zapcol` |
| Parent Family | [`!` `zap`](families/zap.md) (refusal & span trails) |
| Status | **live** |
| Arity / Shape | `expr` |
| Summary | Enable line:col trail |
| TAME Rye Lowering | `span_mark(@src().line)` |
| Parser Stage | [`trace_trail`](../../../languages/glow/front/trace_trail.rye) |
| Assay Stage | [`assay_types`](../../../languages/glow/assay/assay_types.rye) |
| Mill Stage | [`mill_emit`](../../../languages/glow/mill/mill_emit.rye) |

---

## 2. Purpose & TAME Semantics

Enables deterministic `line:col` source span recording across an expression
(`span_mark(@src().line)`), enriching refusal trails from `~|` and `?>` with
exact file coordinates.

---

## 3. Idiomatic Glow Example & Runes Used

```text
!:
|=
  n=@u32
^-  @u32
?>  (lt n 256)
n
```

**Runes linked in this example:** [`!:` (`zapcol`)](zapcol.md), [`|=` (`bartis`)](bartis.md), [`^-` (`kethep`)](kethep.md), [`?>` (`wutgar`)](wutgar.md)

**Lowered Rye pattern (`rune_48_lower.rye`):** `span_mark(@src().line)`

---

## 4. Dense Myofascia Cross-Links

### Parent Family & Same-Family Siblings (`zap`)

- **Parent Family:** [`!` `zap` -- refusal & span trails](families/zap.md)
- **Same-Family Siblings (1):** [`!!` (`zapzap`)](zapzap.md)

### Companion Runes Across Families

| Companion Rune | Spoken | Family | Summary |
|---|---|---|---|
| [`~\|`](sigbar.md) | [`sigbar`](sigbar.md) | [`sig`](families/sig.md) | Static refusal trail |
| [`~&`](sigpam.md) | [`sigpam`](sigpam.md) | [`sig`](families/sig.md) | Pure Basin debug trace |
| [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | Positive assertion guard |

### Compiler & Documentation Trail

- Parser module: [`languages/glow/front/trace_trail.rye`](../../../languages/glow/front/trace_trail.rye)
- Assay prover: [`languages/glow/assay/assay_types.rye`](../../../languages/glow/assay/assay_types.rye)
- Mill emitter: [`languages/glow/mill/mill_emit.rye`](../../../languages/glow/mill/mill_emit.rye)
- Canonical rune book: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune lowering table: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- Measured 6-pass Mill guide: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Tip (`!:` `zapcol`)

Turn on `!:` source span trails during Bloom workshops so every learner sees
exact `file:line:col` coordinates right beside each plain-English `~|` refusal
message ([`CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md) -> [Family `zap`](families/zap.md) -> [`!:` `zapcol`](zapcol.md)
**Rune Ring (47/48):** Prev: [`~%` `sigcen`](sigcen.md) | Next: [`!!` `zapzap`](zapzap.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
