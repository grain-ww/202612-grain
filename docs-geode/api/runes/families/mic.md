# Glow Rune Family `;` (`mic`) -- Bounded Wire Combinators and Slice Validation

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **module-mapped** (2 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `mic`](mic.md)
**Family Ring:** Prev: [`+` `lus`](lus.md) | Next: [`~` `sig`](sig.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `;` |
| Spoken Name | `mic` |
| Domain | wire combinators |
| Disposition | **module-mapped** |
| Short Note | Wire ;~ parsers |
| Live Member Runes | `2` |

Module-mapped from Hoon's `;` (`mic`) utility family into Grain's bounded wire
parsing and protocol validation primitives: `;~` (`micsig`) for sequenced wire
combinators and `;;` (`micmic`) for strict wire slice validation.

Every wire parse operates over bounded byte slices with explicit length checks
and deterministic error returns (`WireSliceValidationFailed`), eliminating
unbounded parser backtracking.

---

## 2. Member Runes in `mic` (2 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`;~`](../micsig.md) | [`micsig`](../micsig.md) | `glue rule+` | `wire_seq_bounded(glue, rules)` | Bounded wire combinator |
| [`;;`](../micmic.md) | [`micmic`](../micmic.md) | `mold bytes` | `try Mold.validate_slice(bytes)` | Validate wire slice |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`fas`](fas.md) | [`/`](fas.md) | Imports typed wire converters via `/$` (`fasbuc`) |
| [`buc`](buc.md) | [`$`](buc.md) | Target `$:` and `$%` molds validated by `;;` (`micmic`) |
| [`wut`](wut.md) | [`?`](wut.md) | Branches on parsed tags (`?-`) and guards invariants (`?>`) |
| [`sig`](sig.md) | [`~`](sig.md) | Attaches static refusal cords (`~\|`) on wire parse failure |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Trellis AST wire lowering and Pith validation rules: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`mic`)

When validating network or USB-C byte slices with `;;` or composing wire rules
with `;~` under [`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md), pair
each wire check with a descriptive `~|` refusal tag naming the exact byte floor
or ceiling so Bloom learners see why a malformed frame stopped cleanly.

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `mic`](mic.md)
**Family Ring:** Prev: [`+` `lus`](lus.md) | Next: [`~` `sig`](sig.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
