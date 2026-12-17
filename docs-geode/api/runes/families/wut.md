# Glow Rune Family `?` (`wut`) -- Conditionals, Exhaustive Tag Switches, and Loob Guards

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **carried** (8 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `wut`](wut.md)
**Family Ring:** Prev: [`=` `tis`](tis.md) | Next: [`/` `fas`](fas.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `?` |
| Spoken Name | `wut` |
| Domain | conditionals & guards |
| Disposition | **carried** |
| Short Note | Tags & assertions |
| Live Member Runes | `8` |

Carried from Hoon's `?` (`wut`) test and branching family, preserving Hoon's
`loob` convention (`0` = yes/true, `1` = false) across `?:`, `?>`, `?<`, `?-`,
`?~`, `?&`, `?|`, and `?!`.

Every `?-` switch proves full exhaustiveness across all union variants at
compile time, and `?>` / `?<` assertions compile to fail-stop TAME guards with
named error returns.

---

## 2. Member Runes in `wut` (8 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`?:`](../wutcol.md) | [`wutcol`](../wutcol.md) | `cond yes no` | `if (c == 0) yes else no` | Two-branch conditional |
| [`?>`](../wutgar.md) | [`wutgar`](../wutgar.md) | `cond body` | `if (c != 0) return Err` | Positive assertion guard |
| [`?<`](../wutgal.md) | [`wutgal`](../wutgal.md) | `cond body` | `if (c == 0) return Err` | Negative assertion guard |
| [`?-`](../wuthep.md) | [`wuthep`](../wuthep.md) | `subj arm+ ==` | `switch (tag) { ... }` | Exhaustive tag switch |
| [`?~`](../wutsig.md) | [`wutsig`](../wutsig.md) | `subj null non` | `if (opt == null) ...` | Unit / optional branch |
| [`?&`](../wutpam.md) | [`wutpam`](../wutpam.md) | `expr+ ==` | `and_loob(a, b)` | Short-circuit logical AND |
| [`?\|`](../wutbar.md) | [`wutbar`](../wutbar.md) | `expr+ ==` | `or_loob(a, b)` | Short-circuit logical OR |
| [`?!`](../wutzap.md) | [`wutzap`](../wutzap.md) | `expr` | `if (loob == 0) 1 else 0` | Invert loob boolean |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`buc`](buc.md) | [`$`](buc.md) | Provides `$%` tagged unions matched exhaustively by `?-` |
| [`sig`](sig.md) | [`~`](sig.md) | Attaches static refusal cords (`~\|`) to `?>` and `?<` |
| [`zap`](zap.md) | [`!`](zap.md) | Marks unreachable arms (`!!`) and source spans (`!:`) |
| [`bar`](bar.md) | [`\|`](bar.md) | Controls loop termination inside `\|-` and `\|+` traps |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Truth semantics, conditional lowering, and bounds assay: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`wut`)

Always precede each `?>` assertion guard with a plain-English `~|` refusal cord
and prefer exhaustive `?-` enum switches over raw magic numbers so Bloom
learners trace every branch and refusal directly from the source
([`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)).

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `wut`](wut.md)
**Family Ring:** Prev: [`=` `tis`](tis.md) | Next: [`/` `fas`](fas.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
