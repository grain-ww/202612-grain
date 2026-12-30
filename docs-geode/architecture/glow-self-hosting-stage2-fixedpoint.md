# True Glow Self-Hosting Architecture (`Stage-0 -> Stage-2 == Stage-3`, Geode `#142`)

**Language:** EN
**Stamp:** `20261214.161100` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Twilight)
**Style:** Single-Strand Gauge (`0.0%` prose negation, pure 7-bit ASCII,
`<= 80` cols, public-seed-safe)
**Status:** Living (`Room: checkable` -- ALL `7/7` Glow Blockers `B1..B7`
CLOSED and confirmed live on Oregon bare metal across Bions `#632..#660`,
`90/90` `grain-ww service` doors, and `285/285` isolated zero-vendor cold-seed
flagships!)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) ->
[Glow Language](../../languages/glow/README.md) ->
[Self-Hosted Compiler](../../languages/glow/compiler/README.md) ->
[`glowc` Driver API](../api/glowc-driver.md) ->
[Authoring Production `.glow` Bions (`012`)](../tutorials/012-authoring-production-glow-bions.md) ->
[Glow Rune Atlas](../api/runes/README.md) ->
[Wilhelm Reich Gratitude](../../gratitude/wilhelm-reich.md) ->
[Alexander Grothendieck Gratitude](../../gratitude/alexander-grothendieck.md)

---

## 1. Seeing the Whole House: Why `Stage-2 == Stage-3` Matters

Alexander Grothendieck taught us to build mathematics like a well-lit house
where every room opens cleanly onto the next, letting you see the whole forest
through the trees. Wilhelm Reich's work on living **bions** inspires our
self-contained, bounded bare-metal units: each bion holds its own fixed stack
frame, halts within explicit fuel bounds, and confirms its own work with a
repeatable cryptographic receipt.

In Quest 21 (`1,501..1,575`), Glow graduated from a handwritten Stage-0
compiler (`languages/glow/driver/glowc.rye`) into a **true self-hosted
`11`-module pure `.glow` compiler (`stage2_glowc`)** that compiles itself into
byte-identical `.rye` across every single module (`Stage-2 == Stage-3`), runs
**`2.00x` faster** than Stage-0 (`15.68 ms` vs `31.40 ms` per compile of
`emit_core.glow`), links **zero `-lc`**, allocates **zero heap**, and passes
inside our isolated zero-vendor cold-seed pen (`285/285` flagships in
`172.83 s`!).

---

## 2. The Three-Stage Bootstrap Tower (`#654`, `#657`, `#658`)

```
Stage-0: languages/glow/driver/glowc.rye  (thin zero-libc Rye seed)
   |  grain-ww glow build glowc_main.glow --stage0 --emit-exe
   v
Stage-1: stage1_glowc                     (11 pure .glow modules -> ELF, #654)
   |  grain-ww glow build glowc_main.glow --compiler=stage1_glowc --emit-exe
   v
Stage-2: stage2_glowc                     (self-compiled pure .glow ELF, #657)
   |  grain-ww glow build glowc_main.glow --compiler=stage2_glowc --emit-exe
   v
Stage-3: stage3_glowc + s3/*.rye          (byte-identical Fixed Point, #658!)
         sha3(s2/<mod>.rye) == sha3(s3/<mod>.rye) across ALL 11/11 modules!
```

### Verified Fixed-Point SHA3-256 Digests (`Taurus 1,562`, `#658`)

Every one of the `11` pure `.glow` compiler modules emits byte-identical
zero-`-lc` `.rye` from `stage1_glowc`, `stage2_glowc`, AND `stage3_glowc`
(confirmed in `5 s` cold by
[`glow_bootstrap_fixedpoint_witness.rish`](../../tools/glow/glow_bootstrap_fixedpoint_witness.rish)):

| # | Compiler Module (`languages/glow/compiler/`) | Role | Confirmed `Stage-2 == Stage-3` SHA3-256 Prefix |
|---|---|---|---|
| `1` | [`tokens.glow`](../../languages/glow/compiler/tokens.glow) | Zero-heap `<= 80`-col lexer (`27` statement kinds) | `b640133667c35a59...` |
| `2` | [`ast.glow`](../../languages/glow/compiler/ast.glow) | Zero-heap `ast-mod`, `span-list`, `arm-table` gardens | `4330437635f80510...` |
| `3` | [`parse_headers.glow`](../../languages/glow/compiler/parse_headers.glow) | `/!`, `/-`/`/+`, `+$`, `$%`, `~|` header parser | `2cdc1834ace330b2...` |
| `4` | [`parse_expr.glow`](../../languages/glow/compiler/parse_expr.glow) | Expression cursor, balanced parens/cords, stmt check | `d822c4bf99539d7c...` |
| `5` | [`parse_core.glow`](../../languages/glow/compiler/parse_core.glow) | `|% ... --` multi-arm & nested block parser | `44b10f75b7194967...` |
| `6` | [`assay_types.glow`](../../languages/glow/compiler/assay_types.glow) | Static type check & per-arm mutability analyzer | `82468c34df3dc780...` |
| `7` | [`assay_bounds.glow`](../../languages/glow/compiler/assay_bounds.glow) | `/! <= 1 MiB`, dup-arm refusal, `|- <= 1 MiB` | `0d901cc879558740...` |
| `8` | [`emit_headers.glow`](../../languages/glow/compiler/emit_headers.glow) | Zero-`-lc` `.rye` prologue, Sheaf imports, types | `8ec76837711d5e91...` |
| `9` | [`emit_expr.glow`](../../languages/glow/compiler/emit_expr.glow) | Recursive lowering for all `18` binops, calls, `~%` | `8474c39ee1ca2b3b...` |
| `10` | [`emit_core.glow`](../../languages/glow/compiler/emit_core.glow) | Multi-arm `|%`, loops, switches, `glow-cli`/`main` | `e0fdbbd8f4ae4027...` |
| `11` | [`glowc_main.glow`](../../languages/glow/compiler/glowc_main.glow) | CLI driver (`--selftest`, `--compile`, `--receipt`) | `b2909f2434f368eb...` |

---

## 3. Daily Operator Commands (All Zero-`-lc`)

```sh
# Default build (automatically uses 2.00x-faster self-hosted stage2_glowc!)
./tools/.build/grain-ww glow build languages/glow/std/core.glow \
  -femit-bin=tools/.build/glow_compiler/std_core --emit-exe

# Explicitly require self-hosted stage2_glowc or Stage-0 glowc.rye
./tools/.build/grain-ww glow build my_bion.glow -femit-bin=out --emit-exe --selfhost
./tools/.build/grain-ww glow build my_bion.glow -femit-bin=out --emit-exe --stage0

# Inspect the unified service doors (Doors #89 & #90 of 90/90!)
./tools/.build/grain-ww service glowstage1
./tools/.build/grain-ww service glowstage2

# Re-run the full 3-stage Stage-2 == Stage-3 fixed-point confirmation (5 s cold)
./languages/rishi/bin/rishi run tools/glow/glow_bootstrap_fixedpoint_witness.rish
```

---

## 4. Standard Prelude & Cross-Room Sheaf Composition (`#659`)

Beside the compiler, [`languages/glow/std/core.glow`](../../languages/glow/std/core.glow)
delivers Glow's first reusable zero-heap standard prelude (`min-u64`, `max-u64`,
`clamp-u64`, `sat-sub`, `abs-diff`, `lcg-next`, `ring-next`, `ring-len`,
`bytes-sum32`, `ring-span`). Both
[`modules/caravan/ring_pacer_std.glow`](../../modules/caravan/ring_pacer_std.glow)
and
[`modules/tablecloth/shard_clamp_std.glow`](../../modules/tablecloth/shard_clamp_std.glow)
import it cross-room via [`/-` (`fashep`)](../api/runes/fashep.md) and compile
natively with `stage2_glowc`.

---

## 5. Runes & Closures Exercised by the Self-Hosted Compiler

- **Module & Frame Boundaries:** [`/-` (`fashep`)](../api/runes/fashep.md),
  [`/+` (`faslus`)](../api/runes/faslus.md),
  [`/!` (`FrameBudget`)](../api/glowc-driver.md)
- **Data & Control:** [`+$` (`lusbuc`)](../api/runes/lusbuc.md),
  [`$%` (`buccen`)](../api/runes/buccen.md),
  [`|%` (`barcen`)](../api/runes/barcen.md),
  [`|-` (`barhep`)](../api/runes/barhep.md),
  [`?-` (`wuthep`)](../api/runes/wuthep.md)
- **Guards & Ring-0 Doors:** [`~|` (`sigbar`)](../api/runes/sigbar.md),
  [`?>` (`wutgar`)](../api/runes/wutgar.md),
  [`~%` (`sigcen`)](../api/runes/sigcen.md)

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) ->
[Glow Language](../../languages/glow/README.md) ->
[Self-Hosted Compiler](../../languages/glow/compiler/README.md) ->
[True Glow Self-Hosting (`#142`)](glow-self-hosting-stage2-fixedpoint.md)
