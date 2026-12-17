# Glow Rune Family `=` (`tis`) -- Subject Bindings, State Threading, and Linear Pipelines

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **carried** (5 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `tis`](tis.md)
**Family Ring:** Prev: [`^` `ket`](ket.md) | Next: [`?` `wut`](wut.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `=` |
| Spoken Name | `tis` |
| Domain | subject bindings & state |
| Disposition | **carried** |
| Short Note | Pure state-thread |
| Live Member Runes | `5` |

Carried from Hoon's `=` (`tis`) subject-manipulation family. Glow provides
typed lexical faces (`=/`), pure subject wing rebinds (`=.`), deferred aliases
(`=*`), `[product next-state]` door threading (`=^`), and linear subject
pipelines (`=~`).

All `tis` mutations stay strictly pure and scoped: data flows forward in
explicit single-assignment chains that lower to verifiable SSA-style Rye
constants and struct copies.

---

## 2. Member Runes in `tis` (5 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`=/`](../tisfas.md) | [`tisfas`](../tisfas.md) | `bind val body` | `const bind: T = val;` | Typed lexical binding |
| [`=.`](../tisdot.md) | [`tisdot`](../tisdot.md) | `wing val body` | `subj.field = val;` | Rebind subject purely |
| [`=*`](../tistar.md) | [`tistar`](../tistar.md) | `name expr body` | `inline alias expr` | Deferred expr alias |
| [`=^`](../tisket.md) | [`tisket`](../tisket.md) | `p st step b` | `const p, st = step(st);` | Thread [prod next_st] |
| [`=~`](../tissig.md) | [`tissig`](../tissig.md) | `stage+ ==` | `pipe_s2(pipe_s1(subj))` | Linear subject pipeline |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`bar`](bar.md) | [`\|`](bar.md) | Threads door state (`\|_`) and loop state (`\|-`, `\|+`) |
| [`cen`](cen.md) | [`%`](cen.md) | Evaluates step functions and updates fields (`%=`, `%*`) |
| [`ket`](ket.md) | [`^`](ket.md) | Pins exact molds on intermediate pipeline products (`^-`) |
| [`wut`](wut.md) | [`?`](wut.md) | Inspects bound faces in guards (`?:`, `?-`, `?~`) |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Subject face, mutate, alias, and Trellis AST stages: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`tis`)

Give every `=/` local binding and `=^` threaded state pair a plain-English
kebab-case name (`next-cursor`, `total-bytes`, `reply-count`) and break deep
nested expressions into short, clear `=/` steps under `80` columns
([`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `tis`](tis.md)
**Family Ring:** Prev: [`^` `ket`](ket.md) | Next: [`?` `wut`](wut.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
