# Glow Rune Family `:` (`col`) -- Fixed-Arity Tuple and Cell Constructors

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **carried** (4 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `col`](col.md)
**Family Ring:** Prev: [`%` `cen`](cen.md) | Next: [`^` `ket`](ket.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `:` |
| Spoken Name | `col` |
| Domain | tuple / cell constructors |
| Disposition | **carried** |
| Short Note | Fixed-arity cells |
| Live Member Runes | `4` |

Carried from Hoon's `:` (`col`) cell family. Glow retains clean 2-tuple (`:-`),
3-tuple (`:+`), 4-tuple (`:^`), and null-ended list (`:~`) constructors for
lightweight positional data.

Tuple shapes carry static element counts and compile directly to flat Rye
structs or fixed arrays, staying stack-allocated and friendly to Ring-0
bare-metal Terrarium execution.

---

## 2. Member Runes in `col` (4 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`:-`](../colhep.md) | [`colhep`](../colhep.md) | `a b` | `Pair{ .p = a, .q = b }` | Construct 2-tuple (pair) |
| [`:+`](../collus.md) | [`collus`](../collus.md) | `a b c` | `Triple{ a, b, c }` | Construct 3-tuple (triple) |
| [`:^`](../colket.md) | [`colket`](../colket.md) | `a b c d` | `Quad{ a, b, c, d }` | Construct 4-tuple (quad) |
| [`:~`](../colsig.md) | [`colsig`](../colsig.md) | `elem+ ==` | `[_]Elem{ ... }` | Null-terminated tuple list |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`buc`](buc.md) | [`$`](buc.md) | Defines named positional record molds (`$:`) for tuples |
| [`cen`](cen.md) | [`%`](cen.md) | Passes constructed tuples directly to `%+` and `%^` gates |
| [`tis`](tis.md) | [`=`](tis.md) | Binds and updates tuple wings via `=/`, `=.`, and `=^` |
| [`wut`](wut.md) | [`?`](wut.md) | Branches on optional unit cells via `?~` (`wutsig`) |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Cell, triple, quad, and list parser + assay coverage: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`col`)

Use `:-` pairs and `:+` triples for tight two- or three-part results, and reach
for a named `+$` struct with clear vowel-bearing fields whenever a value holds
four or more domain facts
([`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md),
[Geode `#184`](../../../architecture/clear-written-glow-zero-cryptic-repo-wide.md)).

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `col`](col.md)
**Family Ring:** Prev: [`%` `cen`](cen.md) | Next: [`^` `ket`](ket.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
