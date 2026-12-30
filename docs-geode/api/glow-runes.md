# Glow Rune Book -- Canonical Reference

**Language:** EN
**Voice:** Kyri
**Style:** Teacher & Gauge at Field
**Status:** Living (`Room: checkable` -- generated)
**Myofascia Home:** [Tree Root](../../README.md) -> [Operator Geode](../README.md) -> [Glow Rune Atlas](runes/README.md)
**Companion Doors:** [Chronological Versioning](chronological-versioning.md) | [Glow Language](../../languages/glow/README.md) | [LEXICON](../../LEXICON.md) | [MAP](../../MAP.md)

## 1. Thirteen Hoon Glyph Families in Glow

| Glyph | Spoken | Domain | Disposition | Note |
|---|---|---|---|---|
| [`\|`](runes/families/bar.md) | [`bar`](runes/families/bar.md) | cores, gates, doors, loops | **carried** | Core code blocks |
| [`$`](runes/families/buc.md) | [`buc`](runes/families/buc.md) | structural shapes & unions | **carried** | Static layouts |
| [`%`](runes/families/cen.md) | [`cen`](runes/families/cen.md) | calls & functional updates | **carried** | Gate calls/recur |
| [`:`](runes/families/col.md) | [`col`](runes/families/col.md) | tuple / cell constructors | **carried** | Fixed-arity cells |
| [`^`](runes/families/ket.md) | [`ket`](runes/families/ket.md) | explicit type casts | **carried** | Compile-time cast |
| [`=`](runes/families/tis.md) | [`tis`](runes/families/tis.md) | subject bindings & state | **carried** | Pure state-thread |
| [`?`](runes/families/wut.md) | [`wut`](runes/families/wut.md) | conditionals & guards | **carried** | Tags & assertions |
| [`/`](runes/families/fas.md) | [`fas`](runes/families/fas.md) | Sheaf imports & pins | **module-mapped** | Sheaf + Brix |
| [`+`](runes/families/lus.md) | [`lus`](runes/families/lus.md) | chapter arms & shape defs | **carried** | ++ arms, +$ molds |
| [`;`](runes/families/mic.md) | [`mic`](runes/families/mic.md) | wire combinators | **module-mapped** | Wire ;~ parsers |
| [`~`](runes/families/sig.md) | [`sig`](runes/families/sig.md) | pure traces & intrinsics | **carried** | Basin ~& & ~% |
| [`!`](runes/families/zap.md) | [`zap`](runes/families/zap.md) | refusal & span trails | **carried** | Refusal breadcrumbs |
| [`.`](runes/families/dot.md) | [`dot`](runes/families/dot.md) | Nock untyped operators | **dissolved** | Replaced by Pith |

## 2. All Glow Rune Digraphs (48/48 Live Across 13 Families)

| Digraph | Spoken | Family | Status | Arity / Shape | Summary |
|---|---|---|---|---|---|
| [`+$`](runes/lusbuc.md) | [`lusbuc`](runes/lusbuc.md) | [`lus`](runes/families/lus.md) | live | `name mold` | Define named shape arm |
| [`$%`](runes/buccen.md) | [`buccen`](runes/buccen.md) | [`buc`](runes/families/buc.md) | live | `arm+ ==` | Tagged union shape |
| [`$:`](runes/buccol.md) | [`buccol`](runes/buccol.md) | [`buc`](runes/families/buc.md) | live | `field+ ==` | Positional record shape |
| [`^-`](runes/kethep.md) | [`kethep`](runes/kethep.md) | [`ket`](runes/families/ket.md) | live | `mold expr` | Checked type cast |
| [`=/`](runes/tisfas.md) | [`tisfas`](runes/tisfas.md) | [`tis`](runes/families/tis.md) | live | `bind val body` | Typed lexical binding |
| [`=.`](runes/tisdot.md) | [`tisdot`](runes/tisdot.md) | [`tis`](runes/families/tis.md) | live | `wing val body` | Rebind subject purely |
| [`=*`](runes/tistar.md) | [`tistar`](runes/tistar.md) | [`tis`](runes/families/tis.md) | live | `name expr body` | Deferred expr alias |
| [`\|+`](runes/barlus.md) | [`barlus`](runes/barlus.md) | [`bar`](runes/families/bar.md) | live | `sample body` | Bounded loop gate |
| [`\|-`](runes/barhep.md) | [`barhep`](runes/barhep.md) | [`bar`](runes/families/bar.md) | live | `body` | Bounded loop / trap entry |
| [`\|%`](runes/barcen.md) | [`barcen`](runes/barcen.md) | [`bar`](runes/families/bar.md) | live | `++arm+ --` | Multi-arm module core |
| [`\|=`](runes/bartis.md) | [`bartis`](runes/bartis.md) | [`bar`](runes/families/bar.md) | live | `sample body` | Pure single-entry gate |
| [`\|^`](runes/barket.md) | [`barket`](runes/barket.md) | [`bar`](runes/families/bar.md) | live | `head ++arm+ --` | Core with default arm |
| [`++`](runes/luslus.md) | [`luslus`](runes/luslus.md) | [`lus`](runes/families/lus.md) | live | `name expr` | Named computation arm |
| [`--`](runes/hephep.md) | [`hephep`](runes/hephep.md) | [`bar`](runes/families/bar.md) | live | `(terminator)` | Close \|%, \|^, or \|_ core |
| [`/+`](runes/faslus.md) | [`faslus`](runes/faslus.md) | [`fas`](runes/families/fas.md) | live | `gate-name+` | Import pure gate or fold |
| [`?:`](runes/wutcol.md) | [`wutcol`](runes/wutcol.md) | [`wut`](runes/families/wut.md) | live | `cond yes no` | Two-branch conditional |
| [`?>`](runes/wutgar.md) | [`wutgar`](runes/wutgar.md) | [`wut`](runes/families/wut.md) | live | `cond body` | Positive assertion guard |
| [`?<`](runes/wutgal.md) | [`wutgal`](runes/wutgal.md) | [`wut`](runes/families/wut.md) | live | `cond body` | Negative assertion guard |
| [`?-`](runes/wuthep.md) | [`wuthep`](runes/wuthep.md) | [`wut`](runes/families/wut.md) | live | `subj arm+ ==` | Exhaustive tag switch |
| [`?~`](runes/wutsig.md) | [`wutsig`](runes/wutsig.md) | [`wut`](runes/families/wut.md) | live | `subj null non` | Unit / optional branch |
| [`?&`](runes/wutpam.md) | [`wutpam`](runes/wutpam.md) | [`wut`](runes/families/wut.md) | live | `expr+ ==` | Short-circuit logical AND |
| [`?\|`](runes/wutbar.md) | [`wutbar`](runes/wutbar.md) | [`wut`](runes/families/wut.md) | live | `expr+ ==` | Short-circuit logical OR |
| [`:-`](runes/colhep.md) | [`colhep`](runes/colhep.md) | [`col`](runes/families/col.md) | live | `a b` | Construct 2-tuple (pair) |
| [`:+`](runes/collus.md) | [`collus`](runes/collus.md) | [`col`](runes/families/col.md) | live | `a b c` | Construct 3-tuple (triple) |
| [`:^`](runes/colket.md) | [`colket`](runes/colket.md) | [`col`](runes/families/col.md) | live | `a b c d` | Construct 4-tuple (quad) |
| [`:~`](runes/colsig.md) | [`colsig`](runes/colsig.md) | [`col`](runes/families/col.md) | live | `elem+ ==` | Null-terminated tuple list |
| [`%-`](runes/cenhep.md) | [`cenhep`](runes/cenhep.md) | [`cen`](runes/families/cen.md) | live | `gate arg` | Call gate with 1 sample |
| [`%+`](runes/cenlus.md) | [`cenlus`](runes/cenlus.md) | [`cen`](runes/families/cen.md) | live | `gate a b` | Call gate with 2-tuple |
| [`%^`](runes/cenket.md) | [`cenket`](runes/cenket.md) | [`cen`](runes/families/cen.md) | live | `gate a b c` | Call gate with 3-tuple |
| [`%*`](runes/centar.md) | [`centar`](runes/centar.md) | [`cen`](runes/families/cen.md) | live | `mold init upd+` | Update record fields |
| [`/-`](runes/fashep.md) | [`fashep`](runes/fashep.md) | [`fas`](runes/families/fas.md) | live | `shape-name+` | Import shape via Sheaf |
| [`/=`](runes/fastis.md) | [`fastis`](runes/fastis.md) | [`fas`](runes/families/fas.md) | live | `alias target` | Brix infuse override |
| [`/*`](runes/fastar.md) | [`fastar`](runes/fastar.md) | [`fas`](runes/families/fas.md) | live | `name %aura sha3` | SHA3-verified asset |
| [`/$`](runes/fasbuc.md) | [`fasbuc`](runes/fasbuc.md) | [`fas`](runes/families/fas.md) | live | `conv-name` | Import wire converter |
| [`/%`](runes/fascen.md) | [`fascen`](runes/fascen.md) | [`fas`](runes/families/fas.md) | live | `course-name` | Pin .brix course |
| [`/~`](runes/fassig.md) | [`fassig`](runes/fassig.md) | [`fas`](runes/families/fas.md) | live | `name nib-hex` | Pin immutable SHA3 nib |
| [`\|_`](runes/barcab.md) | [`barcab`](runes/barcab.md) | [`bar`](runes/families/bar.md) | live | `state ++arm+ --` | Stateful pure door |
| [`=^`](runes/tisket.md) | [`tisket`](runes/tisket.md) | [`tis`](runes/families/tis.md) | live | `p st step b` | Thread [prod next_st] |
| [`%=`](runes/centis.md) | [`centis`](runes/centis.md) | [`cen`](runes/families/cen.md) | live | `wing upd+` | Functional update/recur |
| [`=~`](runes/tissig.md) | [`tissig`](runes/tissig.md) | [`tis`](runes/families/tis.md) | live | `stage+ ==` | Linear subject pipeline |
| [`?!`](runes/wutzap.md) | [`wutzap`](runes/wutzap.md) | [`wut`](runes/families/wut.md) | live | `expr` | Invert loob boolean |
| [`;~`](runes/micsig.md) | [`micsig`](runes/micsig.md) | [`mic`](runes/families/mic.md) | live | `glue rule+` | Bounded wire combinator |
| [`;;`](runes/micmic.md) | [`micmic`](runes/micmic.md) | [`mic`](runes/families/mic.md) | live | `mold bytes` | Validate wire slice |
| [`~&`](runes/sigpam.md) | [`sigpam`](runes/sigpam.md) | [`sig`](runes/families/sig.md) | live | `label expr` | Pure Basin debug trace |
| [`~\|`](runes/sigbar.md) | [`sigbar`](runes/sigbar.md) | [`sig`](runes/families/sig.md) | live | `cord expr` | Static refusal trail |
| [`~%`](runes/sigcen.md) | [`sigcen`](runes/sigcen.md) | [`sig`](runes/families/sig.md) | live | `%jet core` | Verified Rye intrinsic |
| [`!:`](runes/zapcol.md) | [`zapcol`](runes/zapcol.md) | [`zap`](runes/families/zap.md) | live | `expr` | Enable line:col trail |
| [`!!`](runes/zapzap.md) | [`zapzap`](runes/zapzap.md) | [`zap`](runes/families/zap.md) | live | `(crash)` | Unreachable refusal |

---

**Myofascia Home:** [Tree Root](../../README.md) -> [Operator Geode](../README.md) -> [Glow Rune Atlas](runes/README.md)
**Companion Doors:** [Chronological Versioning](chronological-versioning.md) | [Glow Language](../../languages/glow/README.md) | [LEXICON](../../LEXICON.md) | [MAP](../../MAP.md)
