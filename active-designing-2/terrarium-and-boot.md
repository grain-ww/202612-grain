# Terrarium Bare-Metal Boot, Microkit Domains, and Blazepod Hardware

**Language:** EN
**Stamp:** `20261205.212136` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`Room: checkable` -- all `46/46` freestanding stages in
`terrarium/src/` execute live on RV32 and RV64 QEMU metal with `45/45`
`fail_word_census.kyri` holds, `0` lacks, and `0` bare; `bion
terrarium_fail_word`, `bion terrarium_conifer_con`,
`bion terrarium_ring0_integration`, `bion aurora_comlink_labs`, and all
ten `terrarium_dimeroll_*` bions stand GREEN on Oregon metal)
**Shelf:** hardware and boot

---

## What It Is

**Terrarium** is Grain's freestanding bare-metal proving ground. Every Ring-0
invariant -- from **Tally** bump regions and **Caravan** protection domains to
**Dimeroll** books, **Pond** wire frames, and **Conifer `con`** editing --
boots directly on `riscv32` and `riscv64` QEMU harts free of `libc`, OS
syscalls, or dynamic heap allocation, exiting `status 0` on welcome and
`status 1` via the canonical `0x0001_3333` test-finisher word on every planted
fault.

This living page perpetuates all seven remaining `hardware and boot` design
studies from `active-designing/` (`20260712-113900`, `20260717-014522`,
`20260720-223226`, `20260819-094721`, `20261104-165753`, `20261104-172718`,
and `20261105-085747`), closing the entire `hardware and boot` shelf (`8/8`
rows perpetuated, `0` open).

---

## 1. Freestanding RV32/RV64 Terrarium & Blazepod Harts (`20261105-085747`)

From the early RV32I boot journey to the wider RV64G field ledger:

1. **100% live bare-metal coverage (`46/46` stages):** Every source in
   `terrarium/src/` boots on both 32-bit and 64-bit QEMU metal across `42`
   witness wakes, including all `10/10` Dimeroll ledger/query stages,
   `ring0_integration_witness` (`aurora_framebuf_ring0`, `pond_wire_ring0`,
   `puddle_ring0`), `tally_garden`, and `conifer_con`.
2. **Fail-stop seal (`modules/fusion/fail_word_census.kyri`):** Sealed at
   `45/45` holds, `0` lacks, and `0` bare -- proving every freestanding stage
   writes `0x0001_3333` to the QEMU test finisher on fault rather than hanging.
3. **Blazepod & Glasswall posture:** Hardware privacy starts ephemeral at the
   metal seam: volatile `tally-ram` clears on power-down, write-only RLCD
   surfaces stream pixels one way, and hardware mic switches keep bystander
   consent visible.

---

## 2. Clean-Room Protection Domains & Static Boot (`20260819-094721`)

Distilling the clean-room Microkit study alongside `20261104-165753` and
`20261104-172718` (fork architecture decisions):

- **Static domains and channels (`modules/caravan/allowances.rye`):** Caravan
  declares bounded protection domains (`32` cspace slots, `32` capabilities,
  `16` channels, `48`-byte names) statically ahead of boot, staying strictly
  inside verified Microkit ceilings (`64`, `128`, `62`, `64`) while preserving
  a clean-room conceptual boundary (zero upstream kernel source in our tree).
- **Zero host escape (`20260712-113900`):** Host D-Bus and transient systemd
  escape paths stay permanently retired; virtualized testing runs strictly
  inside isolated QEMU/KVM lanes (`bion aurora_comlink_labs`).

---

## 3. Native Packaging & Canonical Surface Words

- **Native-activity packaging (`20260717-014522`):** Rather than adding a
  Kotlin transpilation layer, Grain compiles bounded native libraries directly
  into signed NativeActivity envelopes (`libglowapp.so`) for GrapheneOS and
  handheld targets, keeping the Native-6 spine (`Rye, Glow, Husk, Brix, Kyri,
  and Rishi`) thin and single-stranded.
- **Canonical shape word (`20260720-223226`):** Living Glow OS prose names a
  bounded normalizing type a **shape**, while preserving study terminology in
  historical research notes and `gratitude/`.

---

## 4. Standing Witnesses on Oregon Metal

- `tools/terrarium/terrarium_fail_word_witness.rish` (`45/45` holds, `0` bare)
- `tools/terrarium/terrarium_conifer_con_witness.rish` (RV32/RV64 + self-host)
- `tools/terrarium/terrarium_ring0_integration_witness.rish` (`aurora`/`pond`)
- `tools/terrarium/terrarium_dimeroll_*_witness.rish` (`10/10` bare-metal)
- `tools/aurora/aurora_comlink_labs_witness.rish` (`6` isolated RV64 VMs)

---

*May every hart wake bounded on bare metal, and may every fault halt cleanly
with its exact word.*
