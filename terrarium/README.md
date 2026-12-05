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
for proven green execution. The hub
[`terrarium_fail_word_witness.rish`](../tools/terrarium/terrarium_fail_word_witness.rish)
shows the law on metal in every lap: `tally_garden` wakes at status 0 at
32 and 64 bits, and a copy with a false assertion ends at status 1. The
table
[`fail_word_census.kyri`](../modules/fusion/fail_word_census.kyri) records
which sources of `src/` write the word. The count of sources that lack it
only falls, and the room meets its law in full when that count reads zero
(`Room: vision`).

## Living Witnesses (Registry Spindles)

Verified against `tools/witness/registry.kyri` on every lap:

- `spindle terrarium_fail_word` -- wakes `tally_garden` at 32 and 64 bits under QEMU, verifies fail-stop `0x0001_3333` on planted assertions, and holds `fail_word_census.kyri`.
- `spindle terrarium_aurora_console` -- wakes `aurora_console` at 32 and 64 bits under QEMU, verifying Tally framebuffer bounds (`307,200` of `311,296` bytes), ceiling refusal, and `exit 1` (`0x0001_3333`) on planted false assertion and short garden budget.
- `spindle terrarium_blaze_log` -- wakes `blaze_log` at 32 and 64 bits under QEMU, verifying Kumara-keyed append-only replay (`0x422768a3`), 32-fact ceiling refusal, and `exit 1` (`0x0001_3333`) on forged replay tag and planted false assertion.
- `spindle terrarium_self_compile` -- wakes `self_compile` at 32 and 64 bits under QEMU, verifying embedded Glow compilation (`^- @u32 42`, djb2 `0x079080d9`) at status 0 and `exit 1` (`0x0001_3333`) on altered Glow source and planted false assertion.
- `spindle terrarium_amphora_seal` -- wakes `amphora_seal` at 32 and 64 bits under QEMU, verifying 4 KiB Amphora vessel seal (`0x3f401b51`) and tamper detection (`0x369f8870`) at status 0 and `exit 1` (`0x0001_3333`) on forged cargo and planted false assertion.
- `spindle terrarium_caravan_cap` -- wakes `caravan_cap` at 32 and 64 bits under QEMU, verifying 9 capability/lease/revoke/ceiling proofs (`11` Blaze facts `0xcb853e4a`, `880/4096` Tally bytes) at status 0 and `exit 1` (`0x0001_3333`) on W xor X breach and planted false assertion.
- `spindle terrarium_caravan_supervision` -- wakes `caravan_supervision` at 32 and 64 bits under QEMU, verifying 11 process-supervision proofs (`10` Blaze facts `0x40a03a12`, `540/2048` supervisor Tally bytes, `ProcessTableFull at 4`) at status 0 and `exit 1` (`0x0001_3333`) on worker overbudget and planted false assertion.
- `spindle terrarium_comlink_content` -- wakes `comlink_content` over UART stdio at 32 and 64 bits under QEMU, verifying `3` CREQ/CRESP claims (`djb2` `0f923099`/`0f88d053` + 404 refusal) at status 0 and `exit 1` (`0x0001_3333`) on forged digest and unexpected 200.
- `spindle terrarium_dimeroll_cashflow` -- wakes `dimeroll_cashflow` at 32 and 64 bits under QEMU, verifying `18/18` Blaze cash-flow derivation & replay proofs (`0xe9cf083f`, `TOTAL 15750`) at status 0 and `exit 1` (`0x0001_3333`) on tampered price and forged Blaze hash.
- `spindle terrarium_dimeroll_inventory` -- wakes `dimeroll_inventory` at 32 and 64 bits under QEMU, verifying `18/18` Blaze inventory derivation & replay proofs (`0xe9cf083f`, `tomatoes 95 / peppers 15 / leaves 30`) at status 0 and `exit 1` (`0x0001_3333`) on tampered qty and forged Blaze hash.
- `spindle terrarium_dimeroll_ledger` -- wakes `dimeroll_ledger` at 32 and 64 bits under QEMU, verifying `14/14` Aurora ledger journal, inventory, cash-flow, & replay proofs (`0xe9cf083f`, `95/15750`) at status 0 and `exit 1` (`0x0001_3333`) on tampered price and forged Blaze hash.
- `spindle terrarium_dimeroll_price` -- wakes `dimeroll_price` at 32 and 64 bits under QEMU with FPU enabled, verifying `8/8` `f64` price arithmetic checksums (`revenue 129.00`, `expense 70.00`, `net 59.00`, `tax 6.45`) at status 0 and `exit 1` (`0x0001_3333`) on tampered price and tax rate.
- `spindle terrarium_dimeroll_seal` -- wakes `dimeroll_seal` at 32 and 64 bits under QEMU, verifying `16/16` daily Amphora vessel seal & tamper proofs (`0xb3db1acd`, `DSEAL:0xb3db1acd,359,9`, `0xe9cf083f`) at status 0 and `exit 1` (`0x0001_3333`) on tampered cargo and inverted tamper check.
- `spindle terrarium_dimeroll_query_account` -- wakes `dimeroll_query_account` at 32 and 64 bits under QEMU, verifying `19/19` account query & plain-text export proofs (`0xe9cf083f`, `12000/3750/15750`) at status 0 and `exit 1` (`0x0001_3333`) on tampered price and forged Blaze hash.
- `spindle terrarium_dimeroll_query_date` -- wakes `dimeroll_query_date` at 32 and 64 bits under QEMU, verifying `20/20` date-range query & completeness proofs (`0xe9cf083f`, `7+2=9`) at status 0 and `exit 1` (`0x0001_3333`) on shifted day and forged Blaze hash.
- `spindle terrarium_dimeroll_query_subject` -- wakes `dimeroll_query_subject` at 32 and 64 bits under QEMU, verifying `19/19` subject query & completeness proofs (`0xe9cf083f`, `4+3+1+1=9`) at status 0 and `exit 1` (`0x0001_3333`) on tampered qty and forged Blaze hash.
- `spindle terrarium_dimeroll_query_verb` -- wakes `dimeroll_query_verb` at 32 and 64 bits under QEMU, verifying `19/19` verb query & completeness proofs (`0xe9cf083f`, `2+3+2+1+1=9`) at status 0 and `exit 1` (`0x0001_3333`) on altered verb and forged Blaze hash (completing all `9/9` Dimeroll stages).
- `spindle ring0_cross_compile` -- proves bare-metal Ring-0 RISC-V cross-compilation.
- `spindle atc_separation` -- proves bounded FAA ATC separation logic on metal.
- `spindle structural_colloquium` -- proves structural engineering bounds on metal.

---

*May every shell stay thin, every metal proof speak truth at exit, and every
civic system serve human safety in plain daylight.*
