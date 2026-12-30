# Glow Rune Family `/` (`fas`) -- Sheaf Imports, Brix Infusions, and Chronological SHA3 Pins

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Disposition:** **module-mapped** (7 live runes)
**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `fas`](fas.md)
**Family Ring:** Prev: [`?` `wut`](wut.md) | Next: [`+` `lus`](lus.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)

---

## 1. Family Overview & TAME Guarantee

| Field | Canonical Truth (`rune_book.rye`) |
|---|---|
| Glyph | `/` |
| Spoken Name | `fas` |
| Domain | Sheaf imports & pins |
| Disposition | **module-mapped** |
| Short Note | Sheaf + Brix |
| Live Member Runes | `7` |

Module-mapped from Hoon's `/` Ford header runes into Grain's deterministic
**Sheaf** resolver and **Brix** packaging layer. Every external gate (`/+`),
shape (`/-`), Brix override (`/=`), asset (`/*`), wire converter (`/$`), course
(`/%`), and chronological SHA3-256 nib pin (`/~`) lives in `fas`.

Sheaf resolves all `fas` headers statically ahead of compilation with
cryptographic SHA3-256 nib verification, keeping builds deterministic,
offline-auditable, and anchored to `YYYYMMDD.HHMMSS` chronological stamps.

---

## 2. Member Runes in `fas` (7 Live)

| Digraph | Spoken | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|
| [`/+`](../faslus.md) | [`faslus`](../faslus.md) | `gate-name+` | `const gate = @import(...)` | Import pure gate or fold |
| [`/-`](../fashep.md) | [`fashep`](../fashep.md) | `shape-name+` | `const shapes = @import(...)` | Import shape via Sheaf |
| [`/=`](../fastis.md) | [`fastis`](../fastis.md) | `alias target` | `brix_infuse(alias, tgt)` | Brix infuse override |
| [`/*`](../fastar.md) | [`fastar`](../fastar.md) | `name %aura sha3` | `sha3_embed(asset, nib)` | SHA3-verified asset |
| [`/$`](../fasbuc.md) | [`fasbuc`](../fasbuc.md) | `conv-name` | `const conv = wire_conv(...)` | Import wire converter |
| [`/%`](../fascen.md) | [`fascen`](../fascen.md) | `course-name` | `brix_pin_course(name)` | Pin .brix course |
| [`/~`](../fassig.md) | [`fassig`](../fassig.md) | `name nib-hex` | `assert_sha3_nib(nib)` | Pin immutable SHA3 nib |

---

## 3. Companion Rune Families (Dense Myofascia)

| Companion Family | Glyph | Why These Families Pair |
|---|---|---|
| [`buc`](buc.md) | [`$`](buc.md) | Shapes imported via `/-` and validated with `/$` |
| [`cen`](cen.md) | [`%`](cen.md) | Pure gates imported via `/+` and invoked with `%-` / `%+` |
| [`mic`](mic.md) | [`;`](mic.md) | Wire parsers paired with `/$` (`fasbuc`) wire converters |
| [`sig`](sig.md) | [`~`](sig.md) | Intrinsic bridges (`~%`) and refusal trails (`~\|`) |

---

## 4. Compiler & Architecture Trail

- Canonical truth table: [`languages/glow/front/rune_book.rye`](../../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../../languages/glow/rune-matrix.kyri)
- Lexer digraph tokenizer: [`languages/glow/tokens.rye`](../../../../languages/glow/tokens.rye)
- Glow language home: [`languages/glow/README.md`](../../../../languages/glow/README.md)
- Chronological `YYYYMMDD.HHMMSS` stamps and `/~` SHA3-256 nib pins: [`docs-geode/api/chronological-versioning.md`](../../../../docs-geode/api/chronological-versioning.md)
- Brix infusion, `/=` overrides, and `/%` course pinning: [`docs-geode/operations/brix-infusion-and-jailed-custody.md`](../../../../docs-geode/operations/brix-infusion-and-jailed-custody.md)

- Clear-Written Glow standard & Bloom guide: [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) | [`Bloom Art of Programming`](../../../../modules/apps/bloom/art-of-programming/README.md)

---

## 5. Clear-Written & Bloom Teacher-at-the-Door Guidance (`fas`)

Under [`CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md), choose clear
Sheaf import aliases (`/- core=...`, `/- mio=...`, `/- rsign=...`) and place
every `/!` frame budget plus `/-` import block directly below the file's
Teacher-at-the-Door opening banner so readers see every dependency immediately.

---

**Myofascia Home:** [Tree Root](../../../../README.md) -> [Operator Geode](../../../README.md) -> [Glow Rune Book](../../glow-runes.md) -> [Glow Rune Atlas](../README.md) -> [Family `fas`](fas.md)
**Family Ring:** Prev: [`?` `wut`](wut.md) | Next: [`+` `lus`](lus.md) | [LEXICON](../../../../LEXICON.md) | [MAP](../../../../MAP.md)
