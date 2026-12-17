# Glow -- Self-Hosted Hoon-Rune Systems Language for RISC-V, AArch64, & Rye

**Language:** EN
**Stamp:** `20261205.115749` (EST)
**Voice:** Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- `checkable`: `48/48` live runes in
`rune_book.rye` across `13` families with `120` measured stage gaps in
[rune-matrix.kyri](rune-matrix.kyri) (`parser 4`, `assay 48`, `mill 38`,
`witness 30`), `6/6` passes sealed `Stage 1 == Stage 2` with `rye` as maker
and Glow holding `1%` to `14%` per pass in [pass-table.kyri](pass-table.kyri),
`4` foundation gate desks holding `48` bijection vectors beside their Rye
twins with real parameter- and reason-keeping Mill lowering (`mill 2 1` for
Tally, Caravan, and Blaze; `mill 5 4` for 5-pin Glasswall Aurora) in
[ring0-gates.kyri](ring0-gates.kyri), plus live multi-parameter lowering in
`driver/glow_compile_cli.rye`; `vision`: full self-hosted Glow lowering across
all `48` runes and native-metal QEMU execution of emitted `RV64GC` + `AArch64`
images until a registered bion wakes them)
**Home:** [`../../README.md`](../../README.md) | **Lexicon:**
[`../../LEXICON.md`](../../LEXICON.md) | **Scoped Guide:**
[`../GEMINI.md`](../GEMINI.md) | **Rune Book:**
[`../../docs-geode/api/glow-runes.md`](../../docs-geode/api/glow-runes.md) |
**First Hour:**
[`../../docs-geode/tutorials/the-first-hour.md`](../../docs-geode/tutorials/the-first-hour.md)

---

## 1. Role in the Native-6 Spine & Truth Law

**Glow** is Grain's high-level, TAME-bounded systems language inspired by Hoon's
`2`-character rune discipline. **Rye** (`languages/rye/`) owns thin metal,
SIMD, cryptography, and syscall crusts; **Rishi** (`languages/rishi/`) drives
pure scripts and witnesses; **Brix** and **Kyri** hold declarative courses and
canonical records.

- **Ambient Truth:** Glow evaluates booleans cleanly in Rye/Zig semantics
  (`bool`, process exit `0` for success). Any explicit Hoon/Nock loobean
  conversion (`0 = yes`, `1 = no`) lives strictly inside
  [`truth_semantics.rye`](truth_semantics.rye).
- **Hard Desk Bounds:** Every living `.glow` desk is held to `<= 80` columns,
  strict 7-bit ASCII, inline `::` comments opening at **column 57** (`0`-based
  index `56`), `<= 32 KiB` source size, and an explicit `/!` `FrameBudget`
  garden ceiling. `glow_pass_table census` reads which citizen desks keep the
  bounds today.
- **Historical Interop Archive:** The legacy Nock study pipeline rests cleanly
  in [`../../gratitude/glow-nock-archive/`](../../gratitude/glow-nock-archive/).

---

## 2. Six-Pass Glow Mill (`48` Book Runes, `13` Families, Measured Tables)

All `48` live Glow digraphs across `13` glyph families (`!`, `$`, `%`, `&`,
`:`, `;`, `=`, `?`, `^`, `|`, `~`, `+`, `/`) stand defined once in
[`front/rune_book.rye`](front/rune_book.rye) and pass through the six-pass
**Glow Mill** (today built with `rye` as maker while Glow compiler desks hold
`1%` to `14%` of each pass):

| Pass | Role | Rye / Glow Lines (`Share`) | Primary Sources |
|---|---|---|---|
| **1. `Sheaf`** | Content-addressed imports (`/-`, `/+`, `/~`), Doors (`|_`, `~%`), & Wire (`;;`) | `357` / `21` (`5%`) | [`sheaf/sheaf_resolve.rye`](sheaf/sheaf_resolve.rye), [`sheaf/sheaf_wire_doors.rye`](sheaf/sheaf_wire_doors.rye), [`compiler/sheaf_wire.glow`](compiler/sheaf_wire.glow) |
| **2. `Thresh`** | Bounded 2-character rune lexer & source spans | `815` / `16` (`1%`) | [`tokens.rye`](tokens.rye), [`thresh/thresh_parse.rye`](thresh/thresh_parse.rye), [`compiler/front_passes.glow`](compiler/front_passes.glow) |
| **3. `Trellis`** | Explicit fixed-depth AST parser (`depth <= 64`) | `216` / `37` (`14%`) | [`trellis/trellis_ast.rye`](trellis/trellis_ast.rye), [`compiler/front_passes.glow`](compiler/front_passes.glow), [`compiler/shapes.glow`](compiler/shapes.glow) |
| **4. `Assay`** | Static `/!` `FrameBudget`, loop ceiling, & shape audit | `291` / `20` (`6%`) | [`assay/assay_types.rye`](assay/assay_types.rye), [`assay/assay_bounds.rye`](assay/assay_bounds.rye), [`compiler/middle_passes.glow`](compiler/middle_passes.glow) |
| **5. `Pith`** | Narrow-waist SSA IR (`<= 16` ops) & `48`-rune lowering table | `357` / `39` (`9%`) | [`pith/pith_ir.rye`](pith/pith_ir.rye), [`rune_48_lower.rye`](rune_48_lower.rye), [`compiler/middle_passes.glow`](compiler/middle_passes.glow), [`compiler/rune_48_dispatch.glow`](compiler/rune_48_dispatch.glow) |
| **6. `Mill`** | Parameter- and reason-keeping TAME `.rye` emitter & dual-silicon `RV64GC` + `AArch64` stubs | `942` / `50` (`5%`) | [`mill/mill_emit.rye`](mill/mill_emit.rye), [`mill/glow_to_rye_emitter.rye`](mill/glow_to_rye_emitter.rye), [`mill/ring0_glow_to_rye.rye`](mill/ring0_glow_to_rye.rye), [`mill/ring0_dual_silicon.rye`](mill/ring0_dual_silicon.rye), [`compiler/millstones.glow`](compiler/millstones.glow), [`compiler/ring0_silicon.glow`](compiler/ring0_silicon.glow) |

Self-hosting parity (`sha3(Stage 1) == sha3(Stage 2)`, maker `rye`) runs pass
by pass over the `8` compiler desks via
[`driver/glow_self_host.rye`](driver/glow_self_host.rye) and
[`driver/glow_pass_table.rye`](driver/glow_pass_table.rye). The live compile
driver [`driver/glow_compile_cli.rye`](driver/glow_compile_cli.rye)
(`grain-ww glow`) lowers single- and multi-parameter gates (`++` arms and
bracketed cell samples) into Rye and builds them end to end
(`grain_ww_glow_resonance`).

**Measured readings (`Room: checkable`, read `20261205`):**

- [`rune-matrix.kyri`](rune-matrix.kyri) -- `48` runes across seven stages
  (`book 0`, `lexer 0`, `parser 4`, `assay 48`, `pith 0`, `mill 38`,
  `witness 30` -> `120` gaps total), held by
  `tools/glow/glow_matrix_and_pass_table_witness.rish`
- [`pass-table.kyri`](pass-table.kyri) -- `6` passes with Rye lines, Glow
  desk lines (`1%` to `14%`), `maker rye`, and equal `Stage 1`/`Stage 2`
  bundle digests (`8` desks)
- [`ring0-gates.kyri`](ring0-gates.kyri) -- `4` foundation gate desks beside
  their Rye twins: surface, `48` vectors, real Mill readings (`mill 2 1` for
  Tally, Caravan, and Blaze; `mill 5 4` for Aurora), and `8` four-word
  stub images, held by `tools/glow/glow_ring0_bijection_witness.rish`
- [`../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md`](../../docs-geode/architecture/glow-mill-runes-and-passes-measured.md)
  -- how to read both tables

---

## 3. Foundation Gate Desks & Dual-Silicon Horizon

Four Ring-0 foundation gate desks hold `48` verified behavior vectors beside
their hand-written Rye twins and real parameter- and reason-keeping Mill
lowerings (`mill 2 1` / `mill 5 4`, `ring0-gates.kyri`, `Room: checkable`),
while QEMU execution of emitted `RV64GC` + `AArch64` images remains
`Room: vision` until a registered bion wakes each image and checks its return
register:

- **Aurora:** [`../../modules/aurora/glow/gate-riscv-hart-boot.glow`](../../modules/aurora/glow/gate-riscv-hart-boot.glow)
- **Tally:** [`../../modules/tally/glow/gate-tally-garden-bump.glow`](../../modules/tally/glow/gate-tally-garden-bump.glow) (elder alias [`gate-tally-arena-bump.glow`](../../modules/tally/glow/gate-tally-arena-bump.glow))
- **Caravan:** [`../../modules/caravan/glow/gate-vault-lease.glow`](../../modules/caravan/glow/gate-vault-lease.glow)
- **Blaze:** [`../../modules/blaze/glow/gate-blaze-weave-step.glow`](../../modules/blaze/glow/gate-blaze-weave-step.glow)

---

## 4. Alignment with Active `Husk` Projects & `terrarium/` Directory Structure

- **Active `Husk` Direction:** Glow architecture and prepend-to-front movement
  stacks live in
  and
- **`terrarium/` Directory Structure:** Glow executes on bare-metal RISC-V and
  post-Glow civic surfaces across `terrarium/`:
  - `terrarium/glow/` & `terrarium/src/` -- bare-metal `RV32IM` / `RV64GC`
    QEMU pill & kernel harnesses (`boot_witness_rv64g.rish`,
    `tame_boot_witness.rish`, `glow_app_witness.rish`)
  - `terrarium/app/` & `terrarium/carry-tablet/` -- thin Glasswall macOS Swift
    and a tablet Kotlin/JNI pipes over `Vantage`
  - `terrarium/faa-atc/` -- deterministic pilot's-seat RVSM separation &
    5-minute multi-track horizon (`atc_separation.rye`,
    `pilot_sector_horizon.rye`)
  - `terrarium/civil-engineering/` -- `2.0x` load safety, `WOOD` timber
    provenance, & `324/405` `Colloquium` bond works (`structural_colloquium.rye`)
  - `terrarium/web/` & `terrarium/tools/` -- thin browser & QEMU build helpers
  - Sibling hardware manifest: [`../../blazepod/rv64_glasswall_boot.rye`](../../blazepod/rv64_glasswall_boot.rye)

---

## 5. Live Metal Verification Commands (`tools/glow/` & `grain-ww`)

```sh
# Run the complete metal witness suite across all 16 semantic tools/ rooms
languages/rishi/bin/grain-ww witness-all

# Verify 48/48 Glow runes, Sheaf/Doors/Wire, Ring-0 Glow->Rye, & Dual Silicon
languages/rishi/bin/grain-ww glow-48
languages/rishi/bin/grain-ww glow-doors
languages/rishi/bin/grain-ww glow-emit-rye
languages/rishi/bin/grain-ww ring0-glow
languages/rishi/bin/grain-ww ring0-silicon

# Run dedicated tools/glow/ Rishi witnesses directly
languages/rishi/bin/rishi run tools/glow/glow_rune_book_witness.rish
languages/rishi/bin/rishi run tools/glow/glow_mill_pipeline_witness.rish
languages/rishi/bin/rishi run tools/glow/glow_citizen_ring_and_selfhost_witness.rish
languages/rishi/bin/rishi run tools/tidyup/tidyup_clear_written_prose_gate_witness.rish
```

---

## Clear-Written Glow Standard & Bloom Doors

Every living `.glow` file in Grain stands behind a dual zero-`-lc` metal wall
([`context/CLEAR_WRITING.md`](../../context/CLEAR_WRITING.md)):

- **Zero-Cryptic Fields (`0/0`):** Plain vowel-bearing English struct fields across all `894+` `.glow` files ([Geode `#184`](../../docs-geode/architecture/clear-written-glow-zero-cryptic-repo-wide.md)).
- **Zero-Boilerplate Teacher Headers (`0/0`):** Warm `<= 80`-col `::` explanations above every `++` arm ([Geode `#185`](../../docs-geode/architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)).
- **Beginner-to-Veteran Docs (`76/76`):** [Bloom Clear-Written Walkthrough](../../docs-geode/tutorials/bloom-clear-written-glow-walkthrough.md), [62-Page Glow Rune Atlas](../../docs-geode/api/runes/README.md), & [Bloom Art of Programming (`00..12`)](../../modules/apps/bloom/art-of-programming/README.md)!

---

*May every rune stay plain on disk, may every budget stand clear before compile
time, and may one Glow source lower honestly onto RISC-V, Apple Silicon, and
Rye alike.*

*Return home:* [Tree Root (`README.md`)](../../README.md) &middot; [Clear-Written Canon](../../context/CLEAR_WRITING.md) &middot; [62-Page Glow Rune Atlas](../../docs-geode/api/runes/README.md) &middot; [Operator Geode](../../docs-geode/README.md)
