# Glow Rune Family `$` (`buc`) -- Structural Shapes and Tagged Unions (`$` -> `buc`)

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **carried** (2 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `buc`](buc.md)
**Family Ring:** Prev: [`|` `bar`](bar.md) | Next: [`%` `cen`](cen.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `$` |
| Spoken Name | `buc` |
| Domain | structural shapes & unions |
| Disposition | **carried** |
| Short Note | Static layouts |
| Live Member Runes | `2` |

Carried from Hoon's `$` shape family under Grain's canonical `$` -> `buc`
phonetic spelling law (enforced mechanically by `verify_buc_spelling` in
`rune_book.rye`). Every static record layout and tagged sum type in Glow begins
here.

Every `$:` record and `$%` tagged union resolves at compile time to a
fixed-size, cache-aligned Rye `struct` or `union(enum)` with explicit bounds
and zero dynamic type discovery.

---

## 2. Member Runes in `buc` (2 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`$%`](../buccen.md) | [`buccen`](../buccen.md) | `arm+ ==` | `union(enum) { ... }` | Tagged union shape |
| [`$:`](../buccol.md) | [`buccol`](../buccol.md) | `field+ ==` | `struct { ... }` | Positional record shape |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`lus`](lus.md) | [`+`](lus.md) | Names `buc` shapes as chapter arms via `+$` (`lusbuc`) |
| [`ket`](ket.md) | [`^`](ket.md) | Checks expressions against `buc` molds via `^-` (`kethep`) |
| [`wut`](wut.md) | [`?`](wut.md) | Dispatches exhaustively over `$%` tags via `?-` (`wuthep`) |
| [`col`](col.md) | [`:`](col.md) | Builds positional tuples matching `$:` field shapes |
| [`mic`](mic.md) | [`;`](mic.md) | Validates wire byte slices into `buc` molds via `;;` |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Assay type proofs and Mill lowering for static shapes: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`buc`)

Under Grain's permanent `0/0` Zero-Cryptic wall
([`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)), every `$%` tagged
union variant and `$:` / `+$` struct field spells out clear vowel-bearing
English words (`queued`, `delivered`, `dead-letter`, `shard-count`) so Bloom
eighth-graders read data shapes directly on sight
([Geode `#184`](../../../architecture/clear-written-glow-zero-cryptic-repo-wide.md)).

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `buc`](buc.md)
**Family Ring:** Prev: [`|` `bar`](bar.md) | Next: [`%` `cen`](cen.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
