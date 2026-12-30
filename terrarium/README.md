# Terrarium -- Bare-Metal RISC-V, Platform Shells, & Post-Glow Civic Proofs

**Language:** EN
**Stamp:** `20261205.121839` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- bare-metal `RV32IM`/`RV64GC` QEMU
harnesses, thin `Vantage` platform pipes, and post-Glow civic engineering &
air-traffic proofs)
**Home:** [`../README.md`](../README.md) | **Lexicon:**
[`../LEXICON.md`](../LEXICON.md) | **Glow Compiler:**
[`../languages/glow/README.md`](../languages/glow/README.md) | **Hardware
Board:** [`../blazepod/README.md`](../blazepod/README.md)

---

## 1. Directory Structure

| Room | Role | Key Entry Points |
|---|---|---|
| **`terrarium/glow/` & `terrarium/src/`** | Bare-metal `RV32IM` / `RV64GC` boot pills, multi-hart QEMU proofs, & M/A/F extension harnesses | `boot_witness_rv64g.rish`, `tame_boot_witness.rish`, `glow_app_witness.rish` |
| **`terrarium/app/`** | Thin macOS Swift Glasswall shell calling `Vantage` C-ABI FFI | `vantage_mac_live.swift` |
| **`terrarium/carry-tablet/`** | Thin a tablet Android Kotlin/JNI RLCD shell (`0` ad/tracking SDKs) | `AndroidManifest.xml`, `CMakeLists.txt`, `CarryActivity.kt` |
| **`terrarium/faa-atc/`** | Deterministic integer RVSM separation & 5-minute 16-track pilot's-seat conflict horizon | [`faa-atc/atc_separation.rye`](faa-atc/atc_separation.rye), [`faa-atc/pilot_sector_horizon.rye`](faa-atc/pilot_sector_horizon.rye) |
| **`terrarium/civil-engineering/`** | `>= 2.0x` load safety, `WOOD` timber carbon provenance, & `324/405` `Colloquium` bond approval | [`civil-engineering/structural_colloquium.rye`](civil-engineering/structural_colloquium.rye) |
| **`terrarium/web/` & `terrarium/tools/`** | Thin browser preview bridge & QEMU build helpers | [`web/index.html`](web/index.html), [`web/worker.js`](web/worker.js), [`tools/glow_to_rv32i.sh`](tools/glow_to_rv32i.sh), [`tools/self_compile_seal.sh`](tools/self_compile_seal.sh) |

---

## 2. Live Metal Verification (`grain-ww`)

```sh
languages/rishi/bin/grain-ww terrarium-atc
languages/rishi/bin/grain-ww terrarium-civil
languages/rishi/bin/grain-ww terrarium-horizon
languages/rishi/bin/grain-ww blazepod-check
languages/rishi/bin/grain-ww witness-all
```

The law of the room: a Ring-0 failure inside bare-metal `terrarium/` halts
by writing `0x0001_3333` (`exit 1`) to `sifive_test`, and `0x5555` stays
for proven green execution. The bion
[`terrarium_fail_word_witness.rish`](../tools/terrarium/terrarium_fail_word_witness.rish)
shows the law on metal in every lap: `tally_garden` wakes at status 0 at
32 and 64 bits, and a copy with a false assertion ends at status 1. The
table
[`fail_word_census.kyri`](../modules/fusion/fail_word_census.kyri) records
which sources of `src/` write the word. The count of sources that lack it
only falls, and the room now meets its law in full: **all `44/44` stages
hold `0x0001_3333` with `0` lacks and `0` bare stores** (`Room: checkable`,
sealed in **Scorpio 818**).

## Living Witnesses (Registry Bions)

Verified against `tools/witness/registry.kyri` on every lap:

- `bion terrarium_fail_word` -- wakes `tally_garden` at 32 and 64 bits under QEMU, verifies fail-stop `0x0001_3333` on planted assertions, and holds `fail_word_census.kyri`.
- `bion terrarium_aurora_console` -- wakes `aurora_console` at 32 and 64 bits under QEMU, verifying Tally framebuffer bounds (`307,200` of `311,296` bytes), ceiling refusal, and `exit 1` (`0x0001_3333`) on planted false assertion and short garden budget.
- `bion terrarium_blaze_log` -- wakes `blaze_log` at 32 and 64 bits under QEMU, verifying Kumara-keyed append-only replay (`0x422768a3`), 32-fact ceiling refusal, and `exit 1` (`0x0001_3333`) on forged replay tag and planted false assertion.
- `bion terrarium_self_compile` -- wakes `self_compile` at 32 and 64 bits under QEMU, verifying embedded Glow compilation (`^- @u32 42`, djb2 `0x079080d9`) at status 0 and `exit 1` (`0x0001_3333`) on altered Glow source and planted false assertion.
- `bion terrarium_amphora_seal` -- wakes `amphora_seal` at 32 and 64 bits under QEMU, verifying 4 KiB Amphora vessel seal (`0x3f401b51`) and tamper detection (`0x369f8870`) at status 0 and `exit 1` (`0x0001_3333`) on forged cargo and planted false assertion.
- `bion terrarium_caravan_cap` -- wakes `caravan_cap` at 32 and 64 bits under QEMU, verifying 9 capability/lease/revoke/ceiling proofs (`11` Blaze facts `0xcb853e4a`, `880/4096` Tally bytes) at status 0 and `exit 1` (`0x0001_3333`) on W xor X breach and planted false assertion.
- `bion terrarium_caravan_supervision` -- wakes `caravan_supervision` at 32 and 64 bits under QEMU, verifying 11 process-supervision proofs (`10` Blaze facts `0x40a03a12`, `540/2048` supervisor Tally bytes, `ProcessTableFull at 4`) at status 0 and `exit 1` (`0x0001_3333`) on worker overbudget and planted false assertion.
- `bion terrarium_comlink_content` -- wakes `comlink_content` over UART stdio at 32 and 64 bits under QEMU, verifying `3` CREQ/CRESP claims (`djb2` `0f923099`/`0f88d053` + 404 refusal) at status 0 and `exit 1` (`0x0001_3333`) on forged digest and unexpected 200.
- `bion terrarium_dimeroll_cashflow` -- wakes `dimeroll_cashflow` at 32 and 64 bits under QEMU, verifying `18/18` Blaze cash-flow derivation & replay proofs (`0xe9cf083f`, `TOTAL 15750`) at status 0 and `exit 1` (`0x0001_3333`) on tampered price and forged Blaze hash.
- `bion terrarium_dimeroll_inventory` -- wakes `dimeroll_inventory` at 32 and 64 bits under QEMU, verifying `18/18` Blaze inventory derivation & replay proofs (`0xe9cf083f`, `tomatoes 95 / peppers 15 / leaves 30`) at status 0 and `exit 1` (`0x0001_3333`) on tampered qty and forged Blaze hash.
- `bion terrarium_dimeroll_ledger` -- wakes `dimeroll_ledger` at 32 and 64 bits under QEMU, verifying `14/14` Aurora ledger journal, inventory, cash-flow, & replay proofs (`0xe9cf083f`, `95/15750`) at status 0 and `exit 1` (`0x0001_3333`) on tampered price and forged Blaze hash.
- `bion terrarium_dimeroll_price` -- wakes `dimeroll_price` at 32 and 64 bits under QEMU with FPU enabled, verifying `8/8` `f64` price arithmetic checksums (`revenue 129.00`, `expense 70.00`, `net 59.00`, `tax 6.45`) at status 0 and `exit 1` (`0x0001_3333`) on tampered price and tax rate.
- `bion terrarium_dimeroll_seal` -- wakes `dimeroll_seal` at 32 and 64 bits under QEMU, verifying `16/16` daily Amphora vessel seal & tamper proofs (`0xb3db1acd`, `DSEAL:0xb3db1acd,359,9`, `0xe9cf083f`) at status 0 and `exit 1` (`0x0001_3333`) on tampered cargo and inverted tamper check.
- `bion terrarium_dimeroll_query_account` -- wakes `dimeroll_query_account` at 32 and 64 bits under QEMU, verifying `19/19` account query & plain-text export proofs (`0xe9cf083f`, `12000/3750/15750`) at status 0 and `exit 1` (`0x0001_3333`) on tampered price and forged Blaze hash.
- `bion terrarium_dimeroll_query_date` -- wakes `dimeroll_query_date` at 32 and 64 bits under QEMU, verifying `20/20` date-range query & completeness proofs (`0xe9cf083f`, `7+2=9`) at status 0 and `exit 1` (`0x0001_3333`) on shifted day and forged Blaze hash.
- `bion terrarium_dimeroll_query_subject` -- wakes `dimeroll_query_subject` at 32 and 64 bits under QEMU, verifying `19/19` subject query & completeness proofs (`0xe9cf083f`, `4+3+1+1=9`) at status 0 and `exit 1` (`0x0001_3333`) on tampered qty and forged Blaze hash.
- `bion terrarium_dimeroll_query_verb` -- wakes `dimeroll_query_verb` at 32 and 64 bits under QEMU, verifying `19/19` verb query & completeness proofs (`0xe9cf083f`, `2+3+2+1+1=9`) at status 0 and `exit 1` (`0x0001_3333`) on altered verb and forged Blaze hash (completing all `9/9` Dimeroll stages).
- `bion terrarium_hello` -- wakes founding `hello` (RV32I) and `hello64` (RV64I) under QEMU, verifying exact UART greeting banners at status 0 and `exit 1` (`0x0001_3333`) on planted assertion faults.
- `bion terrarium_wire` -- wakes `wire` over UART stdio at 32 and 64 bits under QEMU, verifying `WIRE:fact=terrarium.orbit.10` / `WIRE ROUND-TRIP CONFIRMED` at status 0 and `exit 1` (`0x0001_3333`) on forged and short ACK payloads.
- `bion terrarium_glow_m_ext` -- wakes `glow_m_ext` at RV32IM and RV64IM under QEMU, verifying `6/6` hardware `mul`/`div` expressions at status 0 and `exit 1` (`0x0001_3333`) on tampered multiply and division expectations.
- `bion terrarium_glow_txn` -- wakes `glow_txn` at 32 and 64 bits under QEMU, verifying `27/27` five-verb Glow transaction grammar & Blaze proofs at status 0 and `exit 1` (`0x0001_3333`) on tampered sell price and harvest quantity.
- `bion terrarium_glow_txn_eval` -- wakes `glow_txn_eval` at 32 and 64 bits under QEMU, verifying `26/26` signed Blaze fact encoding & dual-region replay identity proofs at status 0 and `exit 1` (`0x0001_3333`) on tampered fact and inverted replay.
- `bion terrarium_glow_fp` -- wakes `glow_fp` at RV32IMFD and RV64IMFD under QEMU, verifying `8/8` IEEE 754 `f64` hardware `fadd.d`/`fsub.d`/`fmul.d`/`fdiv.d` proofs at status 0 and `exit 1` (`0x0001_3333`) on tampered multiply and division expectations.
- `bion terrarium_glow_app` -- wakes `glow_app` at 32 and 64 bits under QEMU, verifying Steward + Caravan supervision, `10/10` Glow bytecode expressions, and `40/1024` Tally bounds at status 0 and `exit 1` (`0x0001_3333`) on tampered expression and shrunk budget.
- `bion terrarium_steward` -- wakes `steward` at 32 and 64 bits under QEMU, verifying Caravan root + Steward Brix manifest boot (`2` domains UP, `4` total, Tally bounds) at status 0 and `exit 1` (`0x0001_3333`) on console and compute overbudget faults.
- `bion terrarium_resonance_audio` -- wakes `resonance_audio` at RV32IMFD and RV64IMFD under QEMU, verifying `6/6` `256`-sample triangle-wave audio gain proofs (`gain 0.50`, `sum 64.00`) at status 0 and `exit 1` (`0x0001_3333`) on tampered gain and sum.
- `bion terrarium_realidream` -- wakes `realidream_witness` over UART stdio at 32 and 64 bits under QEMU, verifying `48` CREQ/CRESP claims (`47` pages across `8` Bloom galaxies, `235` bytes, `djb2 0f923099` + `404` refusal) at status 0 and `exit 1` (`0x0001_3333`) on forged digest and unexpected 200.
- `bion terrarium_framebuf` -- wakes `framebuf` at 32 and 64 bits under QEMU with `-device ramfb`, verifying 320x240 XRGB8888 RAM paint, `etc/ramfb` `fw_cfg` discovery, DMA completion, and `FRAMEBUFFER READY` at status 0 plus `exit 1` (`0x0001_3333`) on absent `ramfb` and planted assertion (closing `fail_word_census.kyri` at `44/44` holds and `0` lacks).
- `bion terrarium_bounded` -- wakes `bounded` at 32 and 64 bits under QEMU, verifying fixed-budget array invariants (`budget=8 len=8 values=0,2,4,6,8,10,12,14`) at status 0 and `exit 1` (`0x0001_3333`) on tampered element and altered budget (`30`th Terrarium stage waking).
- `bion terrarium_atomic_cap` -- wakes `atomic_cap` at RV32IMA and RV64IMA under QEMU, verifying `7` hardware A-extension capability proofs (`lr/sc`, `amoswap`, `amoadd`, `active count: 5`, `8/8 slots consistent`) at status 0 and `exit 1` (`0x0001_3333`) on tampered census and contested-grant inversion (`31`st Terrarium stage waking).
- `bion terrarium_dimeroll_tx` -- wakes `dimeroll_tx` at 32 and 64 bits under QEMU, verifying the five-verb farm closing gate (`9` transactions, inventory `95/15/30`, cash flow `15750`, Blaze replay identity, Aurora display) at status 0 and `exit 1` (`0x0001_3333`) on tampered inventory and cash-flow total (`32`nd Terrarium stage waking; all `10/10` Dimeroll stages).
- `bion terrarium_multi_hart` -- wakes `multi_hart` at RV32IMA and RV64IMA under QEMU (`-smp 2`), verifying two-hart `mhartid` boot, ticket spinlock UART serialization, `7 * 6 = 42` work handoff, and `done_count: 2` at status 0 plus `exit 1` (`0x0001_3333`) on `-smp 1` timeout and tampered hart 1 work (`33`rd Terrarium stage waking).
- `bion terrarium_preempt` -- wakes `preempt` at RV64IMA under QEMU, verifying M-mode CLINT timer preemption across two round-robin domains (`domain A = 15`, `domain B = 515`, `>5` context switches, 31 GP regs + `mepc` intact) at status 0 and `exit 1` (`0x0001_3333`) on tampered Domain A and Domain B checksums (`34`th Terrarium stage waking).
- `bion terrarium_fp_context` -- wakes `fp_context` at RV64IMAFD under QEMU, verifying Caravan 65-slot (`520`-byte) GP + FP (`f0-f31` + `fcsr`) preemptive save/restore across two `f64` domains (`A = 18.75 / 1875`, `B = 157.50 / 15750`, `>5` switches) at status 0 and `exit 1` (`0x0001_3333`) on tampered Domain A and Domain B checksums (`35`th Terrarium stage waking).
- `bion terrarium_rishi_boot` -- wakes `rishi_boot` at 32 and 64 bits under QEMU, verifying sequential three-stage boot (`memory`, `bounded`, `identity` -> `all 3 stages passed`) at status 0 and fail-stop `exit 1` (`0x0001_3333`) on tampered `memory` and `identity` stages (`36`th Terrarium stage waking).
- `bion terrarium_atomic_registry` -- wakes `atomic_registry` at RV32IMA and RV64IMA under QEMU, verifying `8` hardware A-extension domain-registry proofs (`lr/sc`, `amoswap`, `amoadd`, `amosub`, `3 active`, `5/5 hashes`, `8/8 slots consistent`) at status 0 and `exit 1` (`0x0001_3333`) on tampered census and double-shutdown inversion (`37`th Terrarium stage waking).
- `bion terrarium_blaze_wire` -- wakes `blaze_wire` over UART stdio at 32 and 64 bits under QEMU, verifying 5-fact Kumara-signed `BlazeLog`, `local replay: MATCH`, `MSEED`/`MFACT`/`MSTATE` wire export, and `MVERIFY:ok` at status 0 plus `exit 1` (`0x0001_3333`) on `MVERIFY:fail` and forged replies (`38`th Terrarium stage waking).
- `bion terrarium_glow_cashflow` -- wakes `glow_cashflow` at 32 and 64 bits under QEMU, verifying dual inventory (`95/15/30`) and cash-flow (`12000/3750`, total `15750`) views of one 9-fact Blaze log plus replay identity at status 0 and `exit 1` (`0x0001_3333`) on tampered inventory and revenue totals (`39`th Terrarium stage waking).
- `bion terrarium_glow_inventory` -- wakes `glow_inventory` at 32 and 64 bits under QEMU, verifying 7 five-verb farm transactions, running inventory balances (`135/35/30` across `3` subjects, `rainfall` untouched), and Blaze replay identity at status 0 plus `exit 1` (`0x0001_3333`) on tampered tomato and pepper balances (`40`th Terrarium stage waking).
- `bion terrarium_ring0_integration` -- wakes the 4-file Ring-0 suite (`aurora_framebuf_ring0` + `pond_wire_ring0` + `puddle_ring0` + `ring0_integration_witness`) at 32 and 64 bits under QEMU, verifying bounded framebuffer offsets, Pond UART wire framing, and Puddle peer/replay/signature refusals at status 0 plus `exit 1` (`0x0001_3333`) on tampered framebuffer and peer checks (`41`st stage).
- `bion terrarium_conifer_con` -- wakes `conifer_con` at 32 and 64 bits under QEMU, verifying freestanding Tally Region conservation (`1024/2048 B`), Kakoune multi-selection replace (`2 sel`, `12/512 B`, `djb2=0xd9ccadc2`), Caravan `BufferFull` checkpoint rollback (`restarts=1`), and `exit 1` (`0x0001_3333`) on edit mismatch and false assertion, plus self-hosted `con` editing `con_caravan.rye` cleanly (`42`nd stage -- `46/46` = `100%` of `terrarium/src/` live on RISC-V metal!).
- `bion ring0_cross_compile` -- proves bare-metal Ring-0 RISC-V cross-compilation.
- `bion atc_separation` -- proves bounded FAA ATC separation logic on metal.
- `bion structural_colloquium` -- proves structural engineering bounds on metal.

---

*May every shell stay thin, every metal proof speak truth at exit, and every
civic system serve human safety in plain daylight.*
