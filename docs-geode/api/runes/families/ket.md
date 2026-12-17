# Glow Rune Family `^` (`ket`) -- Explicit Compile-Time Type Casts

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **carried** (1 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `ket`](ket.md)
**Family Ring:** Prev: [`:` `col`](col.md) | Next: [`=` `tis`](tis.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `^` |
| Spoken Name | `ket` |
| Domain | explicit type casts |
| Disposition | **carried** |
| Short Note | Compile-time cast |
| Live Member Runes | `1` |

Carried from Hoon's `^` (`ket`) cast family, distilled in Glow to the crisp
checked cast `^-` (`kethep`). Authors declare the exact mold expected from a
gate body, branch, or record literal.

The Glow Assay type checker proves every `^-` cast statically ahead of Rye code
emission (`@as(Mold, expr)`), turning shape mismatches into crisp compile-time
refusals.

---

## 2. Member Runes in `ket` (1 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`^-`](../kethep.md) | [`kethep`](../kethep.md) | `mold expr` | `@as(Mold, expr)` | Checked type cast |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`buc`](buc.md) | [`$`](buc.md) | Supplies the `$:` and `$%` molds checked by `^-` |
| [`lus`](lus.md) | [`+`](lus.md) | Names reusable molds with `+$` (`lusbuc`) |
| [`bar`](bar.md) | [`\|`](bar.md) | Pins exact return molds on `\|=` gates and `++` arms |
| [`tis`](tis.md) | [`=`](tis.md) | Pairs with `=/` typed lexical bindings |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Assay static type proofs across all 48 runes: [`docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`ket`)

Every `++` arm in Clear-Written Glow
([`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)) opens with an
explicit `^-` return-shape line right under `|=` so Bloom students and
reviewers immediately know the exact output contract before reading the body.

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `ket`](ket.md)
**Family Ring:** Prev: [`:` `col`](col.md) | Next: [`=` `tis`](tis.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
