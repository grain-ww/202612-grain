# Glow Rune Atlas -- All 13 Families & 48 Live Runes

**Language:** EN
**Stamp:** `20261213.232500` (EST)
**Voice:** Teacher Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`Room: checkable` -- 62 dense-myofascia pages: 1 index + 13 family guides + 48 live rune pages)
**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md)
**Companion Doors:** [Chronological Versioning](../chronological-versioning.md) | [Glow Mill Measured](../../architecture/glow-mill-runes-and-passes-measured.md) | [Glow Language](../../../languages/glow/README.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)

---

## How to Navigate This Atlas

Every Glow rune is a crisp two-glyph digraph with a spoken two-syllable Hoon
name (`|=` is `bartis`, `/~` is `fassig`, `+$` is `lusbuc`). Under Grain's
phonetic spelling law, `$` always spells `buc` across every family name, rune
filename, and compiler check.

Every single page in this 62-page Atlas carries top and bottom myofascia
breadcrumbs returning all the way home to the [Tree Root](../../../README.md),
circular prev/next sibling rings, parent-family links, cross-family companion
runes, and direct links into the live Glow compiler modules on metal.

---

## 1. All 13 Hoon Glyph Families in Glow

| Glyph | Family | Disposition | Count | Member Runes (Clickable) |
|---|---|---|---|---|
| [`\|`](families/bar.md) | [`bar`](families/bar.md) | **carried** | `7` | [`\|+`](barlus.md) [`\|-`](barhep.md) [`\|%`](barcen.md) [`\|=`](bartis.md) [`\|^`](barket.md) [`--`](hephep.md) [`\|_`](barcab.md) |
| [`$`](families/buc.md) | [`buc`](families/buc.md) | **carried** | `2` | [`$%`](buccen.md) [`$:`](buccol.md) |
| [`%`](families/cen.md) | [`cen`](families/cen.md) | **carried** | `5` | [`%-`](cenhep.md) [`%+`](cenlus.md) [`%^`](cenket.md) [`%*`](centar.md) [`%=`](centis.md) |
| [`:`](families/col.md) | [`col`](families/col.md) | **carried** | `4` | [`:-`](colhep.md) [`:+`](collus.md) [`:^`](colket.md) [`:~`](colsig.md) |
| [`^`](families/ket.md) | [`ket`](families/ket.md) | **carried** | `1` | [`^-`](kethep.md) |
| [`=`](families/tis.md) | [`tis`](families/tis.md) | **carried** | `5` | [`=/`](tisfas.md) [`=.`](tisdot.md) [`=*`](tistar.md) [`=^`](tisket.md) [`=~`](tissig.md) |
| [`?`](families/wut.md) | [`wut`](families/wut.md) | **carried** | `8` | [`?:`](wutcol.md) [`?>`](wutgar.md) [`?<`](wutgal.md) [`?-`](wuthep.md) [`?~`](wutsig.md) [`?&`](wutpam.md) [`?\|`](wutbar.md) [`?!`](wutzap.md) |
| [`/`](families/fas.md) | [`fas`](families/fas.md) | **module-mapped** | `7` | [`/+`](faslus.md) [`/-`](fashep.md) [`/=`](fastis.md) [`/*`](fastar.md) [`/$`](fasbuc.md) [`/%`](fascen.md) [`/~`](fassig.md) |
| [`+`](families/lus.md) | [`lus`](families/lus.md) | **carried** | `2` | [`+$`](lusbuc.md) [`++`](luslus.md) |
| [`;`](families/mic.md) | [`mic`](families/mic.md) | **module-mapped** | `2` | [`;~`](micsig.md) [`;;`](micmic.md) |
| [`~`](families/sig.md) | [`sig`](families/sig.md) | **carried** | `3` | [`~&`](sigpam.md) [`~\|`](sigbar.md) [`~%`](sigcen.md) |
| [`!`](families/zap.md) | [`zap`](families/zap.md) | **carried** | `2` | [`!:`](zapcol.md) [`!!`](zapzap.md) |
| [`.`](families/dot.md) | [`dot`](families/dot.md) | **dissolved** | `0` | *dissolved (see Pith IR)* |

---

## 2. Complete 48/48 Live Glow Rune Directory

| # | Digraph | Spoken | Family | Arity / Shape | TAME Rye Lowering | Summary |
|---|---|---|---|---|---|---|
| `01` | [`+$`](lusbuc.md) | [`lusbuc`](lusbuc.md) | [`lus`](families/lus.md) | `name mold` | `pub const Shape = ...` | Define named shape arm |
| `02` | [`$%`](buccen.md) | [`buccen`](buccen.md) | [`buc`](families/buc.md) | `arm+ ==` | `union(enum) { ... }` | Tagged union shape |
| `03` | [`$:`](buccol.md) | [`buccol`](buccol.md) | [`buc`](families/buc.md) | `field+ ==` | `struct { ... }` | Positional record shape |
| `04` | [`^-`](kethep.md) | [`kethep`](kethep.md) | [`ket`](families/ket.md) | `mold expr` | `@as(Mold, expr)` | Checked type cast |
| `05` | [`=/`](tisfas.md) | [`tisfas`](tisfas.md) | [`tis`](families/tis.md) | `bind val body` | `const bind: T = val;` | Typed lexical binding |
| `06` | [`=.`](tisdot.md) | [`tisdot`](tisdot.md) | [`tis`](families/tis.md) | `wing val body` | `subj.field = val;` | Rebind subject purely |
| `07` | [`=*`](tistar.md) | [`tistar`](tistar.md) | [`tis`](families/tis.md) | `name expr body` | `inline alias expr` | Deferred expr alias |
| `08` | [`\|+`](barlus.md) | [`barlus`](barlus.md) | [`bar`](families/bar.md) | `sample body` | `fn loop_gate(b: u32)` | Bounded loop gate |
| `09` | [`\|-`](barhep.md) | [`barhep`](barhep.md) | [`bar`](families/bar.md) | `body` | `while (step < cap)` | Bounded loop / trap entry |
| `10` | [`\|%`](barcen.md) | [`barcen`](barcen.md) | [`bar`](families/bar.md) | `++arm+ --` | `pub const Core = struct` | Multi-arm module core |
| `11` | [`\|=`](bartis.md) | [`bartis`](bartis.md) | [`bar`](families/bar.md) | `sample body` | `pub fn gate(sample: S)` | Pure single-entry gate |
| `12` | [`\|^`](barket.md) | [`barket`](barket.md) | [`bar`](families/bar.md) | `head ++arm+ --` | `Core.default_arm()` | Core with default arm |
| `13` | [`++`](luslus.md) | [`luslus`](luslus.md) | [`lus`](families/lus.md) | `name expr` | `pub fn arm_name(...)` | Named computation arm |
| `14` | [`--`](hephep.md) | [`hephep`](hephep.md) | [`bar`](families/bar.md) | `(terminator)` | `} // end core` | Close \|%, \|^, or \|_ core |
| `15` | [`/+`](faslus.md) | [`faslus`](faslus.md) | [`fas`](families/fas.md) | `gate-name+` | `const gate = @import(...)` | Import pure gate or fold |
| `16` | [`?:`](wutcol.md) | [`wutcol`](wutcol.md) | [`wut`](families/wut.md) | `cond yes no` | `if (c == 0) yes else no` | Two-branch conditional |
| `17` | [`?>`](wutgar.md) | [`wutgar`](wutgar.md) | [`wut`](families/wut.md) | `cond body` | `if (c != 0) return Err` | Positive assertion guard |
| `18` | [`?<`](wutgal.md) | [`wutgal`](wutgal.md) | [`wut`](families/wut.md) | `cond body` | `if (c == 0) return Err` | Negative assertion guard |
| `19` | [`?-`](wuthep.md) | [`wuthep`](wuthep.md) | [`wut`](families/wut.md) | `subj arm+ ==` | `switch (tag) { ... }` | Exhaustive tag switch |
| `20` | [`?~`](wutsig.md) | [`wutsig`](wutsig.md) | [`wut`](families/wut.md) | `subj null non` | `if (opt == null) ...` | Unit / optional branch |
| `21` | [`?&`](wutpam.md) | [`wutpam`](wutpam.md) | [`wut`](families/wut.md) | `expr+ ==` | `and_loob(a, b)` | Short-circuit logical AND |
| `22` | [`?\|`](wutbar.md) | [`wutbar`](wutbar.md) | [`wut`](families/wut.md) | `expr+ ==` | `or_loob(a, b)` | Short-circuit logical OR |
| `23` | [`:-`](colhep.md) | [`colhep`](colhep.md) | [`col`](families/col.md) | `a b` | `Pair{ .p = a, .q = b }` | Construct 2-tuple (pair) |
| `24` | [`:+`](collus.md) | [`collus`](collus.md) | [`col`](families/col.md) | `a b c` | `Triple{ a, b, c }` | Construct 3-tuple (triple) |
| `25` | [`:^`](colket.md) | [`colket`](colket.md) | [`col`](families/col.md) | `a b c d` | `Quad{ a, b, c, d }` | Construct 4-tuple (quad) |
| `26` | [`:~`](colsig.md) | [`colsig`](colsig.md) | [`col`](families/col.md) | `elem+ ==` | `[_]Elem{ ... }` | Null-terminated tuple list |
| `27` | [`%-`](cenhep.md) | [`cenhep`](cenhep.md) | [`cen`](families/cen.md) | `gate arg` | `gate(arg)` | Call gate with 1 sample |
| `28` | [`%+`](cenlus.md) | [`cenlus`](cenlus.md) | [`cen`](families/cen.md) | `gate a b` | `gate(a, b)` | Call gate with 2-tuple |
| `29` | [`%^`](cenket.md) | [`cenket`](cenket.md) | [`cen`](families/cen.md) | `gate a b c` | `gate(a, b, c)` | Call gate with 3-tuple |
| `30` | [`%*`](centar.md) | [`centar`](centar.md) | [`cen`](families/cen.md) | `mold init upd+` | `Mold{ .f = upd }` | Update record fields |
| `31` | [`/-`](fashep.md) | [`fashep`](fashep.md) | [`fas`](families/fas.md) | `shape-name+` | `const shapes = @import(...)` | Import shape via Sheaf |
| `32` | [`/=`](fastis.md) | [`fastis`](fastis.md) | [`fas`](families/fas.md) | `alias target` | `brix_infuse(alias, tgt)` | Brix infuse override |
| `33` | [`/*`](fastar.md) | [`fastar`](fastar.md) | [`fas`](families/fas.md) | `name %aura sha3` | `sha3_embed(asset, nib)` | SHA3-verified asset |
| `34` | [`/$`](fasbuc.md) | [`fasbuc`](fasbuc.md) | [`fas`](families/fas.md) | `conv-name` | `const conv = wire_conv(...)` | Import wire converter |
| `35` | [`/%`](fascen.md) | [`fascen`](fascen.md) | [`fas`](families/fas.md) | `course-name` | `brix_pin_course(name)` | Pin .brix course |
| `36` | [`/~`](fassig.md) | [`fassig`](fassig.md) | [`fas`](families/fas.md) | `name nib-hex` | `assert_sha3_nib(nib)` | Pin immutable SHA3 nib |
| `37` | [`\|_`](barcab.md) | [`barcab`](barcab.md) | [`bar`](families/bar.md) | `state ++arm+ --` | `pub const Door = struct { s: S }` | Stateful pure door |
| `38` | [`=^`](tisket.md) | [`tisket`](tisket.md) | [`tis`](families/tis.md) | `p st step b` | `const p, st = step(st);` | Thread [prod next_st] |
| `39` | [`%=`](centis.md) | [`centis`](centis.md) | [`cen`](families/cen.md) | `wing upd+` | `continue :trap next_sample` | Functional update/recur |
| `40` | [`=~`](tissig.md) | [`tissig`](tissig.md) | [`tis`](families/tis.md) | `stage+ ==` | `pipe_s2(pipe_s1(subj))` | Linear subject pipeline |
| `41` | [`?!`](wutzap.md) | [`wutzap`](wutzap.md) | [`wut`](families/wut.md) | `expr` | `if (loob == 0) 1 else 0` | Invert loob boolean |
| `42` | [`;~`](micsig.md) | [`micsig`](micsig.md) | [`mic`](families/mic.md) | `glue rule+` | `wire_seq_bounded(glue, rules)` | Bounded wire combinator |
| `43` | [`;;`](micmic.md) | [`micmic`](micmic.md) | [`mic`](families/mic.md) | `mold bytes` | `try Mold.validate_slice(bytes)` | Validate wire slice |
| `44` | [`~&`](sigpam.md) | [`sigpam`](sigpam.md) | [`sig`](families/sig.md) | `label expr` | `basin_trace(label, val)` | Pure Basin debug trace |
| `45` | [`~\|`](sigbar.md) | [`sigbar`](sigbar.md) | [`sig`](families/sig.md) | `cord expr` | `refusal_trail(cord)` | Static refusal trail |
| `46` | [`~%`](sigcen.md) | [`sigcen`](sigcen.md) | [`sig`](families/sig.md) | `%jet core` | `intrinsic_jet(tag, core)` | Verified Rye intrinsic |
| `47` | [`!:`](zapcol.md) | [`zapcol`](zapcol.md) | [`zap`](families/zap.md) | `expr` | `span_mark(@src().line)` | Enable line:col trail |
| `48` | [`!!`](zapzap.md) | [`zapzap`](zapzap.md) | [`zap`](families/zap.md) | `(crash)` | `return error.UnreachableZapZapTrap` | Unreachable refusal |

---

## 3. Verified Compiler & Witness Sources

- Generated canonical reference: [`docs-geode/api/glow-runes.md`](../glow-runes.md)
- Chronological versioning & `/~` nib pins: [`docs-geode/api/chronological-versioning.md`](../chronological-versioning.md)
- Single rune truth table: [`languages/glow/front/rune_book.rye`](../../../languages/glow/front/rune_book.rye)
- 48-rune Rye lowering rules: [`languages/glow/rune_48_lower.rye`](../../../languages/glow/rune_48_lower.rye)
- 7-stage compiler matrix: [`languages/glow/rune-matrix.kyri`](../../../languages/glow/rune-matrix.kyri)
- Zero-drift rune book witness: [`tools/glow/glow_rune_book_witness.rish`](../../../tools/glow/glow_rune_book_witness.rish)
- Dense myofascia atlas witness: [`tools/glow/glow_rune_atlas_myofascia_witness.rish`](../../../tools/glow/glow_rune_atlas_myofascia_witness.rish)

---

## 4. Clear-Written Glow & Bloom Teacher-at-the-Door Standard

Every rune in this `62`-page Atlas pairs directly with
[`context/CLEAR_WRITING.md`](../../../context/CLEAR_WRITING.md) so an
eighth-grader opening
[Bloom Art of Programming](../../../modules/apps/bloom/art-of-programming/README.md)
and a veteran systems engineer read the exact same live `.glow` source with
ease:

1. **Plain-English Names (`0/0` Zero-Cryptic Wall):** Every `+$` struct field
   and `=/` binding carries clear vowel-bearing English names (`frame-count`,
   `shard-id`, `chain-hash`), enforced repo-wide across all `894+` living
   `.glow` files ([Geode `#184`](../../architecture/clear-written-glow-zero-cryptic-repo-wide.md)).
2. **Teacher-at-the-Door `::` Headers (`0/0` Zero-Boilerplate Wall):** Every
   `++` arm opens with one concise `<= 80`-col `::` sentence stating what the
   arm computes and guards ([Geode `#185`](../../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)).
3. **Human Refusal Sentences (`~|`):** Every `~|` tag explains the violated
   rule in plain words (`'shard-count-must-be-positive'`), lowering cleanly
   through `grain-ww glow lower` into zero-`-lc` Rye!

---

**Myofascia Home:** [Tree Root](../../../README.md) -> [Operator Geode](../../README.md) -> [Glow Rune Book](../glow-runes.md) -> [Glow Rune Atlas](README.md)
**Companion Doors:** [Clear-Written Canon](../../../context/CLEAR_WRITING.md) | [Bloom Curriculum](../../../modules/apps/bloom/art-of-programming/README.md) | [Chronological Versioning](../chronological-versioning.md) | [Glow Mill Measured](../../architecture/glow-mill-runes-and-passes-measured.md) | [Glow Language](../../../languages/glow/README.md) | [LEXICON](../../../LEXICON.md) | [MAP](../../../MAP.md)
