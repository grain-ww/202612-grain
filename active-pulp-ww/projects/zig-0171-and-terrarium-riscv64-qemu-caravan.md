# Standfast #1: Zig `0.17.1` & Terrarium `riscv64` in QEMU Using Caravan

**Language:** EN
**Stamp:** `20261215.055000` (EST -- Standfast #1 Silo Board, Watch `incense`)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Silo)
**Style:** Single-Strand Silo (`0.0%` prose negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Completed (Standfast #1 SEALED across Orbit `127`, `1,891..1,905` -- `#867..#876`, `166/166` Mirror-Rye, Milestone `1,900` / `58.400`, `134/134` live doors, **Historic `501/501` cold seed**, Geode `#165`!)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Public Pulp Boards](../README.md) ->
[Geode #164](../../docs-geode/architecture/zero-debt-100-percent-room-coverage-and-zig-0171.md) ->
[Prepended #2 Board](brix-infuse-personal-os-and-husk-bion-macro.md) ->
[Terrarium & Vantage Board](terrarium-vantage-and-resonance-studio.md)

---

## 1. Mission & Already-Verified Metal Ground

By explicit steward standfast directive (`20261215`), Grain upgrades every
compiler toolchain to **Zig `0.17.1`** and wires **all Terrarium execution** to
use the native **`zig-riscv64-linux-0.17.1`** toolchain inside **QEMU**
(`qemu-riscv64` / `qemu-system-riscv64`) supervised by **Caravan**:

- **Host `x86_64-linux` `0.17.1` LIVE (`1,887`):** SHA-256 pinned
  (`3581863e3cbcfd0fce0efc682ce7e9e93da96668a977791d356a26d2a7e9b17a`) in
  [`tools/fixtures/f/fetch_toolchain_scan.sh`](../../tools/fixtures/f/fetch_toolchain_scan.sh),
  driving `rye`, `rishi`, `grain-ww`, `fusion_sow`, and our all-time record
  **`491 / 491`** isolated cold-seed bootstrap (`254.96 s` = `0.519 s/bion`).
- **Terrarium `riscv64-linux` `0.17.1` LIVE (`1,887`):** SHA-256 pinned
  (`b31a3fd8b42b614cb68f93f18aab11c1721336654a9c8dd389ff7bab3a6827dc`),
  installed in `vendor/zig-toolchain-riscv64/`, and verified live inside QEMU
  `10.2.4` (`qemu-riscv64 ./vendor/zig-toolchain-riscv64/zig version` prints
  `0.17.1`).

---

## 2. Orbit `127` Bare-Metal Execution Plan (`1,891..1,905`)

Every movement follows **bion macro** discipline (single-stranding, sameness
macroing, `tidyup 6/6=0`, byte-exact Mirror-Rye, `36/36` rooms `100.00%`, and
`whackatool` DST fuzzing):

| Movements | Sign | Bare-Metal Deliverable (`modules/caravan/` + `terrarium/`) |
|---|---|---|
| `1,891` (`#867`) | Aries | Pure `.glow` + Mirror-Rye `rv64_toolchain_pin.glow`: SHA-256 pin validator, `0.17.1` chronological guard, & `riscv64-linux` ABI seal |
| `1,892` (`#868`) | Taurus | Pure `.glow` + Mirror-Rye `qemu_caravan_launcher.glow`: bounded QEMU `riscv64` argument planner, W^X memory ceiling, & deterministic exit codes |
| `1,893` (`#869`) | Gemini | Pure `.glow` + Mirror-Rye `terrarium_rv64_abi_guard.glow`: ELF64 `e_machine=243` header check, RV64GC/RV64IM feature mask, & syscall wall |
| `1,894` (`#870`) | Cancer | Pure `.glow` + Mirror-Rye `caravan_riscv64_supervision.glow`: Caravan capability supervisor for QEMU guests, restart backoff, & `tally-ram` wipe |
| `1,895` (`#871`) | Leo | Pure `.glow` + Mirror-Rye `terrarium_ram_blazepod_rv64.glow`: RAM-only Blazepod guest envelope (`4 GiB+`, zero-disk secret custody) |
| `1,896` (`#872`) | Virgo | Pure `.glow` + Mirror-Rye `terrarium_virtio_gpu_brushstroke.glow`: Brushstroke framebuffer ring over QEMU `virtio-gpu` + Carry RLCD surface |
| `1,897` (`#873`) | Libra | Pure `.glow` + Mirror-Rye `whack_terrarium_rv64_dst.glow`: deterministic simulation fuzzer for Caravan + QEMU `riscv64` fault recovery |
| `1,898` (`#874`) | Scorpio | Pure `.glow` + Mirror-Rye `terrarium_rv64_caravan_soak.glow`: `8`-import `12,288`-op multi-module soak uniting all Orbit `127` hearts |
| `1,899` (`#875`) | Sagittarius | Live zero-`-lc` `terrarium_qemu_caravan_live.rye`: compiles real RISC-V ELF using `qemu-riscv64 ./vendor/zig-toolchain-riscv64/zig` (and updates `terrarium/*.rish` + helper scripts) under Caravan supervision! |
| `1,900` (`#876`) | Capricorn | Unified Orbit `127` Terrarium `riscv64` QEMU + Caravan Metal Gate (`terrarium_rv64_caravan_gate.rye`, **Milestone `1,900`!**) |
| `1,901` | Aquarius | Wire `rv64caravan` (`#133`) & `rv64gate` (`#134`) into `grain-ww service` (`134 / 134` live doors!) |
| `1,902` | Pisces | Expand isolated cold-seed bootstrap to **`501 / 501`** flagship bions (**HISTORIC `500+` COLD SEED!!**) on Zig `0.17.1` |
| `1,903` | Cardinal Sky | Author **Geode `#165/165`** (`docs-geode/architecture/terrarium-riscv64-zig0171-qemu-caravan.md`) |
| `1,904` | Fixed Sky | Mark Orbit `127` DONE & pass all `15/15` standing censuses (`36/36` rooms `100.00%`, `0` unrun, `6/6=0` tidyup) |
| `1,905` | the fund | Orbit `127` Harvest Ledger + clean scrubbed `ww` publish (`--force-seed`) -> launch **Orbit `128`**! |

---

## 3. Multi-Horizon Trajectory

- **Immediate (`Orbit 127`):** `zig-riscv64-linux-0.17.1` running inside QEMU
  under Caravan supervision with `100%` Terrarium script alignment and `500+`
  cold-seed confirmations.
- **Next (`Orbit 128`):** Unified bion-macroed `Brix + Husk` Fusion engine &
  declarative Personal Private OS via `*.ww_template.brix`.
- **Far Horizon (`Orbits 129..132`):** Full hardware Blazepod `RV64GC` board
  bring-up, Kotlin GrapheneOS/Android Carry RLCD APK, and Apple Swift Terrarium
  handoff.

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Public Pulp Boards](../README.md) ->
[Prepended #2 Board](brix-infuse-personal-os-and-husk-bion-macro.md) ->
[Geode #164](../../docs-geode/architecture/zero-debt-100-percent-room-coverage-and-zig-0171.md) ->
[Spellbook](../../context/SPELLBOOK.md)
