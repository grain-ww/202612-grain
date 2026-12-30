# Glow Rune Family `%` (`cen`) -- Gate Calls, Record Updates, and Bounded Recurrence

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **carried** (5 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `cen`](cen.md)
**Family Ring:** Prev: [`$` `buc`](buc.md) | Next: [`:` `col`](col.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `%` |
| Spoken Name | `cen` |
| Domain | calls & functional updates |
| Disposition | **carried** |
| Short Note | Gate calls/recur |
| Live Member Runes | `5` |

Carried from Hoon's `%` (`cen`) call family. Glow keeps explicit arity calls
(`%-`, `%+`, `%^`) for clarity, `%*` for structured record updates, and `%=`
for bounded tail recurrence inside traps.

Each call resolves statically to a typed Rye function invocation or labeled
trap `continue`, keeping stack depth bounded and call targets auditable ahead
of execution.

---

## 2. Member Runes in `cen` (5 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`%-`](../cenhep.md) | [`cenhep`](../cenhep.md) | `gate arg` | `gate(arg)` | Call gate with 1 sample |
| [`%+`](../cenlus.md) | [`cenlus`](../cenlus.md) | `gate a b` | `gate(a, b)` | Call gate with 2-tuple |
| [`%^`](../cenket.md) | [`cenket`](../cenket.md) | `gate a b c` | `gate(a, b, c)` | Call gate with 3-tuple |
| [`%*`](../centar.md) | [`centar`](../centar.md) | `mold init upd+` | `Mold{ .f = upd }` | Update record fields |
| [`%=`](../centis.md) | [`centis`](../centis.md) | `wing upd+` | `continue :trap next_sample` | Functional update/recur |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`bar`](bar.md) | [`\|`](bar.md) | Defines the gates (`\|=`), doors (`\|_`), and traps (`\|-`) called here |
| [`col`](col.md) | [`:`](col.md) | Packages multi-field tuples passed into gate samples |
| [`tis`](tis.md) | [`=`](tis.md) | Captures call outputs in typed bindings (`=/`, `=^`) |
| [`fas`](fas.md) | [`/`](fas.md) | Imports pure external gates via `/+` (`faslus`) |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Ring-0 gate calls and Mill pass emission: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`cen`)

When calling gates (`%-`, `%+`, `%^`) or constructing updated records (`%*`,
`%=`) under [`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md), bind
intermediate arguments with readable `=/` names so every call site reads like a
plain sentence for both Bloom students and systems auditors
([Geode `#185`](../../../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)).

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `cen`](cen.md)
**Family Ring:** Prev: [`$` `buc`](buc.md) | Next: [`:` `col`](col.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
