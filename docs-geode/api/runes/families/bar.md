# Glow Rune Family `|` (`bar`) -- Cores, Gates, Doors, and Bounded Loops

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **carried** (7 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `bar`](bar.md)
**Family Ring:** Prev: [`.` `dot`](dot.md) | Next: [`$` `buc`](buc.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `\|` |
| Spoken Name | `bar` |
| Domain | cores, gates, doors, loops |
| Disposition | **carried** |
| Short Note | Core code blocks |
| Live Member Runes | `7` |

Carried directly from Hoon's `|` (`bar`) core family into TAME Glow. Every
executable module, pure single-entry gate, stateful pure door, and bounded loop
trap opens with a `bar` rune and seals its battery with `--` (`hephep`).

Glow enforces static loop fuel caps on `|+` and `|-`, pure explicit state
threading on `|_`, and static struct layout on `|%` and `|^` so every core
lowers cleanly to zero-heap Rye.

---

## 2. Member Runes in `bar` (7 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`\|+`](../barlus.md) | [`barlus`](../barlus.md) | `sample body` | `fn loop_gate(b: u32)` | Bounded loop gate |
| [`\|-`](../barhep.md) | [`barhep`](../barhep.md) | `body` | `while (step < cap)` | Bounded loop / trap entry |
| [`\|%`](../barcen.md) | [`barcen`](../barcen.md) | `++arm+ --` | `pub const Core = struct` | Multi-arm module core |
| [`\|=`](../bartis.md) | [`bartis`](../bartis.md) | `sample body` | `pub fn gate(sample: S)` | Pure single-entry gate |
| [`\|^`](../barket.md) | [`barket`](../barket.md) | `head ++arm+ --` | `Core.default_arm()` | Core with default arm |
| [`--`](../hephep.md) | [`hephep`](../hephep.md) | `(terminator)` | `} // end core` | Close \|%, \|^, or \|_ core |
| [`\|_`](../barcab.md) | [`barcab`](../barcab.md) | `state ++arm+ --` | `pub const Door = struct { s: S }` | Stateful pure door |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`lus`](lus.md) | [`+`](lus.md) | Declares `++` arms and `+$` shapes inside every `bar` core |
| [`cen`](cen.md) | [`%`](cen.md) | Invokes gates (`%-`, `%+`, `%^`) and drives trap recurrence (`%=`) |
| [`tis`](tis.md) | [`=`](tis.md) | Binds typed locals (`=/`) and threads door state (`=^`) |
| [`wut`](wut.md) | [`?`](wut.md) | Guards core branches (`?:`, `?-`) and static assertions (`?>`) |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Measured 48-rune matrix, 6-pass Mill, and Ring-0 gate bijection: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)
- How thin Rye metal pairs with pure Glow cores: [`docs-geode/architecture/rye-crust-and-glow-heart.md`](../../../../docs-geode/architecture/rye-crust-and-glow-heart.md)
- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`bar`)

When opening a `|%` core, `|=` gate, `|_` door, or `|-` bounded loop in
Clear-Written Glow ([`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)),
greet the reader at the top of the file with two short `::` lines stating what
the core owns, write explicit loop fuel caps (`|- 64 ...`), and place one plain
`<= 80`-col `::` sentence directly above every `++` arm
([Geode `#185`](../../../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)).

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `bar`](bar.md)
**Family Ring:** Prev: [`.` `dot`](dot.md) | Next: [`$` `buc`](buc.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
