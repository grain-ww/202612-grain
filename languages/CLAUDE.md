# `languages/` -- Scoped Claude Code Instructions

1. **Rye (`languages/rye/`):** Thin metal, SIMD, crypto, and syscall crust.
   Keep `<= 80` cols, explicit `u32`/`u64` widths, and `>= 2` `// invariant:`
   assertions per function. Never embed literal PEM private headers in source.
2. **Glow (`languages/glow/`):** Pure citizen functional kernel (`Sheaf ->
   Thresh -> Trellis -> Assay -> Pith -> Mill`). Every `.glow` desk declares a
   positive `/!` `FrameBudget`, aligns inline `::` comments at **column 57**,
   stays `<= 80` columns and `< 32 KiB`, and uses plain descriptive file names
   without ascending serial numbers.
3. **Rishi (`languages/rishi/`):** Witness steward and `grain-ww` umbrella CLI
   (`grain_ww_cli.rye`). Witness scripts in `tools/<letter>/` take plain
   feature names (`*_witness.rish`), never milestone counts.
4. **Brix & Kyri (`languages/brix/`, `languages/kyri/`):** Declarative recipes
   and canonical data records; chronological `YYYYMMDD.HHMMSS` stamps only.
5. **Husk (`languages/husk/`):** The page language: Markdown templates
   (`.husk`) lowered to `.md` by `grain-ww brix build` (elder verb:
   `husk-lower`). Use `{{ binding }}` for live-computed values (myofascia,
   commit-count, orbit, sign, version-stamp) and `{# comment #}` for stripped
   comments. Single-source metrics -- define once and let the lowering sync.
6. **Kresfa (`languages/kresfa/`):** Grain's seventh system language (`.kres`)
   for Mycelium linear smart contracts: Sui-Move-inspired linear resource
   objects (`key`/`store`/`copy`/`drop`), explicit capabilities, and atomic
   PTBs fused with Clear-Written Glow runes (`grain-ww kresfa check`).
