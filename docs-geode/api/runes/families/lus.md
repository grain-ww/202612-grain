# Glow Rune Family `+` (`lus`) -- Chapter Arms and Named Shape Definitions

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **carried** (2 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `lus`](lus.md)
**Family Ring:** Prev: [`/` `fas`](fas.md) | Next: [`;` `mic`](mic.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `+` |
| Spoken Name | `lus` |
| Domain | chapter arms & shape defs |
| Disposition | **carried** |
| Short Note | ++ arms, +$ molds |
| Live Member Runes | `2` |

Carried from Hoon's `+` (`lus`) arm family. Glow retains the two clean
structural declarations: `++` (`luslus`) for named computation arms and `+$`
(`lusbuc`) for named mold/shape arms.

Every arm carries an explicit symbol name inside a static `|%`, `|^`, or `|_`
core and emits directly to a public Rye `fn` or `const` type declaration.

---

## 2. Member Runes in `lus` (2 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`+$`](../lusbuc.md) | [`lusbuc`](../lusbuc.md) | `name mold` | `pub const Shape = ...` | Define named shape arm |
| [`++`](../luslus.md) | [`luslus`](../luslus.md) | `name expr` | `pub fn arm_name(...)` | Named computation arm |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`bar`](bar.md) | [`\|`](bar.md) | Hosts every `++` and `+$` arm inside `\|%`, `\|^`, or `\|_` |
| [`buc`](buc.md) | [`$`](buc.md) | Supplies `$:` and `$%` bodies inside `+$` (`lusbuc`) |
| [`ket`](ket.md) | [`^`](ket.md) | Pins exact arm output molds with `^-` (`kethep`) |
| [`fas`](fas.md) | [`/`](fas.md) | Exports `++` gates (`/+`) and `+$` shapes (`/-`) via Sheaf |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Core arm parsing and Mill Rye emitter mapping: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`lus`)

Both live `lus` runes (`+$` named structs and `++` chapter arms) sit at the
heart of Grain's dual Clear-Written metal wall
([`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)): `+$` fields hold
clear vowel-bearing English names ([Geode `#184`](../../../architecture/clear-written-glow-zero-cryptic-repo-wide.md))
and every `++` arm carries one crisp `<= 80`-col `::` Teacher-at-the-Door
sentence directly above it ([Geode `#185`](../../../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)).

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `lus`](lus.md)
**Family Ring:** Prev: [`/` `fas`](fas.md) | Next: [`;` `mic`](mic.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
