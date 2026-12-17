# Glow Rune Family `!` (`zap`) -- Refusal Traps and Deterministic Source Span Trails

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **carried** (2 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `zap`](zap.md)
**Family Ring:** Prev: [`~` `sig`](sig.md) | Next: [`.` `dot`](dot.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `!` |
| Spoken Name | `zap` |
| Domain | refusal & span trails |
| Disposition | **carried** |
| Short Note | Refusal breadcrumbs |
| Live Member Runes | `2` |

Carried from Hoon's `!` (`zap`) wild/escape family, focused in Glow on two
auditable safety runes: `!:` (`zapcol`) to enable line:col span breadcrumbs and
`!!` (`zapzap`) for explicit unreachable refusal traps.

Every `!!` trap lowers to an explicit typed Rye error return
(`error.UnreachableZapZapTrap`) rather than undefined behavior, and `!:`
records compile-time `@src()` coordinates cleanly.

---

## 2. Member Runes in `zap` (2 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`!:`](../zapcol.md) | [`zapcol`](../zapcol.md) | `expr` | `span_mark(@src().line)` | Enable line:col trail |
| [`!!`](../zapzap.md) | [`zapzap`](../zapzap.md) | `(crash)` | `return error.UnreachableZapZapTrap` | Unreachable refusal |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`sig`](sig.md) | [`~`](sig.md) | Pairs `!:` spans with `~\|` refusal cords and `~&` traces |
| [`wut`](wut.md) | [`?`](wut.md) | Seals impossible `?-` or `?:` paths with explicit `!!` |
| [`bar`](bar.md) | [`\|`](bar.md) | Wraps core bodies with `!:` during assay and witness runs |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- TAME Ring-0 fail-stop discipline and zero silent traps: [`docs-geode/architecture/tame-and-civic-ring-audit.md`](../../../../docs-geode/architecture/tame-and-civic-ring-audit.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`zap`)

Pair `!!` unreachable refusal traps with an explicit `~|` explanation and enable
`!:` source span trails during Bloom workshops so every learner sees the exact
line, column, and plain reason when an invariant halts execution cleanly
([`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `zap`](zap.md)
**Family Ring:** Prev: [`~` `sig`](sig.md) | Next: [`.` `dot`](dot.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
