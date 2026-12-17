# Self-Hosted Glow Compiler (`languages/glow/compiler/`)

**Language:** EN
**Stamp:** `20261214.154500` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Twilight)
**Style:** Single-Strand Gauge (`0.0%` prose negation, pure 7-bit ASCII,
`<= 80` cols, public-seed-safe)
**Status:** Living (`Room: checkable` for the full `11`-module Stage-1
self-hosted Glow compiler `tokens` -> `ast` -> `parse_headers` ->
`parse_expr` -> `parse_core` -> `assay_types` -> `assay_bounds` ->
`emit_headers` -> `emit_expr` -> `emit_core` -> `glowc_main`, confirmed live
on Oregon bare metal across Bions `#647..#656`; `Room: vision` for Orbit 105
`Stage-2 == Stage-3` bootstrap fixed point)
**Myofascia Home:** [Tree Root](../../../README.md) ->
[Docs Geode](../../../docs-geode/README.md) ->
[Glow Language](../README.md) ->
[Authoring Production `.glow` Bions (`012`)](../../../docs-geode/tutorials/012-authoring-production-glow-bions.md) ->
[`glowc` Driver API](../../../docs-geode/api/glowc-driver.md) ->
[Wilhelm Reich Gratitude](../../../gratitude/wilhelm-reich.md) ->
[Alexander Grothendieck Gratitude](../../../gratitude/alexander-grothendieck.md)

---

## 1. Live `11`-Module Stage-1 Self-Hosted Compiler (Orbits 103-104)

Every compiler pass below is authored **100% in pure `.glow`**, builds via
`grain-ww glow build --emit-exe` into zero-`-lc` static Linux x86_64 ELFs
with zero `.rye` harness, and runs inside fixed stack gardens:

| Module | Bion | Role & Confirmed Metric |
|---|---|---|
| [`tokens.glow`](tokens.glow) | `#647` | Zero-heap lexer (`<= 80`-col guard, quote-aware `::` stripper, `27` statement kinds in `arr-u64-1024`, lexes `31+` `.glow` files in `544 ms` cold) |
| [`ast.glow`](ast.glow) | `#648` | Zero-heap AST garden (`ast-mod`, `span-list`, `arm-table`, `push-unique-span`, `push-arm`, `478 ms` cold) |
| [`parse_headers.glow`](parse_headers.glow) | -- | Parses `/!` FrameBudget, `/-`/`/+` Sheaf imports, `+$` structs, `$%` enums, and `~|` GlowError tags (`3`-layer Sheaf) |
| [`parse_expr.glow`](parse_expr.glow) | -- | Expression token cursor (`next-tok`), balanced paren/cord validator (`check-balanced`), and fuel/statement operand checker (`check-stmt`) |
| [`parse_core.glow`](parse_core.glow) | `#649` | Full `5`-module transitive Sheaf parser confirming `|% ... --`, `++`/`|=`/`^-`, nested `|-`/`??` stacks, `14/14` production `.glow` files (`570 ms` cold; `267 ms` / `50` parses = `1.12 ms/KB`) |
| [`assay_types.glow`](assay_types.glow) | -- | Static type validator (`check-type`) and per-arm mutability analyzer (`is-mut-in-arm`) matching Stage-0 1-to-1 |
| [`assay_bounds.glow`](assay_bounds.glow) | `#653` | Enforces `/! <= 1,048,576`, duplicate-arm refusal, param/ret/local types, and `|- <= 1,048,576` (`15/15` positive + `16/16` faults refused) |
| [`emit_headers.glow`](emit_headers.glow) | -- | Emits zero-`-lc` `.rye` prologue with all `_glow_*` helpers, Sheaf `@import`s, `GlowError`, `+$` structs, and `$%` enums |
| [`emit_expr.glow`](emit_expr.glow) | -- | Recursive pure `.glow` expression emitter covering all `18` binary ops, `?:`, `not`, slices, casts, qualified `new-struct`, `sha3-hash`, `ct-eql32`, `call0..5`, `try-ok4`, `~%`/`~%!` |
| [`emit_core.glow`](emit_core.glow) | -- | Complete `9`-module Sheaf `|% ... --` arm, block, fuel-loop, switch, and `glow-cli`/`glow-main` emitter (`375` lines) |
| [`glowc_main.glow`](glowc_main.glow) | `#654` | **Stage-1 Compiler CLI (`stage1_glowc`):** `/! 262144` (`64 KiB` src / `128 KiB` out) driver uniting all `10` compiler modules + Ring-0 Ed25519 (`--selftest`, `--compile`, `--receipt`) |

### Companion Self-Hosting Confirmation Bions (`#650..#656`)

| Bion | File | Live Confirmation |
|---|---|---|
| `#650` | [`self_parse_confirm.glow`](self_parse_confirm.glow) | `6`-module pure `.glow` Sheaf ELF parsing all `6` front-end modules including itself (`538 ms` cold) |
| `#651` | [`glow_negative_parse_corpus_witness.rish`](../../../tools/glow/glow_negative_parse_corpus_witness.rish) | `24/24` planted parser faults cleanly refused (`656 ms`) |
| `#652` | [`parser_fuzz.glow`](parser_fuzz.glow) | `8,192 x 2` (`16,384`) seeded parser mutation soak (`acc=2640 ref=5552`, `r1 == r2`, `595 ms` cold) |
| `#654` | [`glow_stage1_build_witness.rish`](../../../tools/glow/glow_stage1_build_witness.rish) | Builds zero-`-lc` `stage1_glowc` static ELF + compiles & executes `tablecloth_skate_gate`, `b5_ring0_standalone`, & `selfhost_kit` |
| `#655` | [`glow_stage1_orbit102_parity_witness.rish`](../../../tools/glow/glow_stage1_orbit102_parity_witness.rish) | Compiles all `7/7` Orbit 102 production `.glow` bions via `stage1_glowc` (`4,096`-op parity) + `19/19` deterministic byte-identical emission & SHA3 `--receipt` sweep |
| `#656` | [`stage1_diff_fuzz.glow`](stage1_diff_fuzz.glow) | `2,048 x 2` (`4,096`) full-pipeline Stage-0 == Stage-1 `whackatool` soak (`acc=1024 ref=1024`, `5.83 MiB` emitted) + Ed25519 receipt |

---

## 2. Zero-Heap Garden Memory Layout

Guided with gratitude by Grothendieck's house of clear rooms, every data table
stays compact, flat, and directly auditable:

- **`tok.TokTable` (`~24 KiB`):** `n` (token count), `ln` (source line count),
  and three parallel `arr-u64-1024` arrays (`k` kind `1..27`, `s` byte start,
  `e` byte end into `src`).
- **`ast.AstMod` (`48 B`):** `budget`, `n_imp`, `n_st`, `n_en`, `n_arm`,
  `n_err`.
- **`ast.SpanList` (`1 KiB`):** `n` plus two `arr-u64-64` arrays (`s`, `e`)
  holding up to `64` deduplicated spans.
- **`ast.ArmTable` (`2 KiB`):** `n` plus four `arr-u64-64` arrays (`ns`, `ne`,
  `lo`, `hi`) indexing every `++` arm's name slice and `[lo, hi)` statement
  range inside `tok.TokTable`.
- **`glowc_main.glow` Buffers (`/! 262144`):** `sbuf` (`64 KiB` input source)
  and `obuf` (`128 KiB` emitted `.rye`), holding all `11` compiler modules
  cleanly on stack with zero heap allocations.

---

## 3. Elder Dec 5 Sketch Stubs (Preserved for Legacy Parity)

Eight early Dec 5 arithmetic sketch files (`shapes.glow`, `front_passes.glow`,
`middle_passes.glow`, `millstones.glow`, `ring0_silicon.glow`,
`rune_48_dispatch.glow`, `rye_emitter.glow`, and `sheaf_wire.glow`) remain
intact beside the live `11`-module Stage-1 compiler so legacy witnesses
(`glow_pass_table.rye` and `glow_self_host.rye`) stay `100%` green until
Orbit 105 Gemini `1,563` upgrades `glow_self_host` directly onto `stage2_glowc`.

---

## 4. Orbit 105 Capstone Horizon (`1,561..1,575`)

1. **Aries `1,561` (`#657`):** Compile `glowc_main.glow` (and all `10`
   transitive compiler modules) using **`stage1_glowc`** -> zero-`-lc`
   **`stage2_glowc`** static ELF!
2. **Taurus `1,562` (`#658`):** Run `stage2_glowc` on all `11` compiler
   modules -> `stage3/*.emitted.rye`, confirming byte-identical
   **`sha3(stage2/<mod>.emitted.rye) == sha3(stage3/<mod>.emitted.rye)`**
   across all `11/11` modules (`Stage-2 == Stage-3` bootstrap fixed point)!

---

**Myofascia Home:** [Tree Root](../../../README.md) ->
[Docs Geode](../../../docs-geode/README.md) ->
[Glow Language](../README.md) ->
[Self-Hosted Compiler](README.md)
