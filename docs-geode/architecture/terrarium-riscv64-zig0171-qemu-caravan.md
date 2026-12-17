# Terrarium `riscv64` on Zig `0.17.1` Inside QEMU Using Caravan (`Geode #165/165`)

**Language:** EN
**Stamp:** `20261215.070500` (EST -- Orbit `127` / Cardinal Sky `1,903`, Geode `#165/165`)
**Voice:** Teacher Reya / Kyri (Radiant Twilight)
**Style:** Teacher at the Door (`<= 80` cols, pure 7-bit ASCII, clickable myofascia)
**Status:** Living (`Room: checkable` -- verified live on Linux metal & `qemu-riscv64`)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Operator Geode](../README.md) ->
[Glow Rune Atlas](../api/runes/README.md) ->
[Public Dev Journal](../../active-development-ww/README.md) ->
[Standfast #1 Board](../../active-pulp-ww/projects/zig-0171-and-terrarium-riscv64-qemu-caravan.md) ->
[Prepended #2 Board](../../active-pulp-ww/projects/brix-infuse-personal-os-and-husk-bion-macro.md)

---

## 1. What Orbit `127` Achieved (`Standfast #1`)

Orbit `127` (`1,891..1,905`, **Standfast `#1`**) wired **Terrarium `riscv64`**
end-to-end onto **SHA-256-pinned Zig `0.17.1`** inside **QEMU `10.2.4`** under
**Caravan** capability supervision, crossing **five historic thresholds** in
one orbit:

- **Historic `160 -> 166 / 166` Mirror-Rye Parity** (`#867..#874`)
- **Historic `870+` Bions (`876` Bions)** & **Historic `1,050+` Confirmations (`1,052`)**
- **Historic Milestone `1,900` & `58.400` Myofascia** (`Capricorn 1,900`, `#876`)
- **`134 / 134` Live `grain-ww service` Doors** (`qemurv64` `#133`, `qemurv64gate` `#134`)
- **Historic `501 / 501` (`500+`!) Isolated Cold-Seed Bootstrap on Zig `0.17.1`** (`262.95 s` = `0.525 s/bion`)
- **`36 / 36` Rooms Locked at `100.00%`** (`2,097 / 2,097` confirmed live programs, **`0` unrun!**)
- **Public `active-development-ww/` vs Private `active-development/` Privacy Wall** with `3` public `.husk` starter templates for new users!

---

## 2. All Ten Orbit `127` Bions (`#867..#876`)

| Bion | Movement | Mirror-Rye | Bare-Metal Role (`modules/caravan/` + `terrarium/`) |
|---|---|---|---|
| `#867` | Aries `1,891` | `#159` | [`rv64_toolchain_pin.glow`](../../modules/caravan/rv64_toolchain_pin.glow): Zig `0.17.1` (`1701`), `EM_RISCV=243`, exact `zig-riscv64-linux-0.17.1` SHA-256 hi/lo (`0xb31a3fd8`/`0x3a6827dc`), `57202796` bytes, QEMU major `>= 8`, `5` refusals |
| `#868` | Taurus `1,892` | **`#160`** | [`qemu_caravan_launcher.glow`](../../modules/caravan/qemu_caravan_launcher.glow): QEMU `riscv64` user/system planner, W^X RAM `64..16384` MiB, `1..8` harts, strict `wx==1`, `5` refusals |
| `#869` | Gemini `1,893` | `#161` | [`terrarium_rv64_abi_guard.glow`](../../modules/caravan/terrarium_rv64_abi_guard.glow): `ELFCLASS64`, `ELFDATA2LSB`, `EM_RISCV=243`, RV64IM/RV64GC ISA mask `3..63`, `4096B` page, `1..64` syscall wall, `0` RWX |
| `#870` | Cancer `1,894` | `#162` | [`caravan_riscv64_supervision.glow`](../../modules/caravan/caravan_riscv64_supervision.glow) (**Historic `870` Bions!**): `1..16` slots, `1..255` cap mask, exponential backoff, mandatory `tally-ram` key-wipe before restart |
| `#871` | Leo `1,895` | `#163` | [`terrarium_ram_blazepod_rv64.glow`](../../modules/caravan/terrarium_ram_blazepod_rv64.glow): `4 GiB+` RAM-only Blazepod `riscv64` guest (`sw==0`, `ds==0`, `ml==1`, power-drop key erasure `vk -> 0`) |
| `#872` | Virgo `1,896` | `#164` | [`terrarium_virtio_gpu_brushstroke.glow`](../../modules/caravan/terrarium_virtio_gpu_brushstroke.glow): QEMU `virtio-gpu` Brushstroke `1280x800` `3`-buffer ring, `bl==0` Carry RLCD, zero-tear damage fence |
| `#873` | Libra `1,897` | `#165` | [`whack_terrarium_rv64_dst.glow`](../../modules/caravan/whack_terrarium_rv64_dst.glow): Whackatool DST over `6` Caravan/QEMU subsystems (`4,096` ops, `1,280` faults, `0` leaks, bit-exact replay) |
| `#874` | Scorpio `1,898` | `#166` | [`terrarium_rv64_caravan_soak.glow`](../../modules/caravan/terrarium_rv64_caravan_soak.glow) (**Historic `1,050` Conf!**): `10`-import `12,288`-op deterministic soak uniting all `7` hearts |
| `#875` | Sagittarius `1,899` | -- | [`terrarium_qemu_caravan_live.rye`](../../modules/caravan/terrarium_qemu_caravan_live.rye) + [`terrarium/rv64_qemu_caravan.rish`](../../terrarium/rv64_qemu_caravan.rish) + [`terrarium/src/rv64_caravan_guest.rye`](../../terrarium/src/rv64_caravan_guest.rye): compiles & runs REAL `riscv64-linux-none` ELF64 inside `qemu-riscv64`, verifies `qemu-riscv64 ./vendor/zig-toolchain-riscv64/zig version` (`0.17.1`), W^X, `SHA3-256`, & all `7` hearts |
| `#876` | Capricorn `1,900` | -- | [`terrarium_rv64_caravan_gate.rye`](../../modules/caravan/terrarium_rv64_caravan_gate.rye) (**Milestone `1,900` / `58.400`!**): `24,576` replay soak ops + live ELF64 Caravan verifier + Ed25519 receipt |

---

## 3. Public `active-development-ww/` vs Private `active-development/`

Mirroring `yonder-ww/` vs `yonder/` and `active-pulp-ww/` vs `active-pulp/`,
Orbit `127` completed the third public/private companion pair:

- **[`active-development-ww/`](../../active-development-ww/README.md)** (public,
  projected to `ww`): clean public Orbit Harvest Ledgers and open engineering
  journals.
- **`active-development/`** (private, `personal` in `template-manifest.kyri`,
  withheld from `ww`): personal steward development logs, spawned fresh for
  every new user via [`context/templates/SEED_SPAWN.kyri`](../../context/templates/SEED_SPAWN.kyri)
  from three public `.husk` templates (`ACTIVE_DEV_README.ww_template.husk`,
  `ACTIVE_DEV_LOG.ww_template.husk`, `ACTIVE_DEV_HARVEST.ww_template.husk`).

---

## 4. Verify On Real Metal

```sh
./languages/rishi/bin/rishi run terrarium/rv64_qemu_caravan.rish
./tools/.build/grain-ww service qemurv64 --selftest
./tools/.build/grain-ww service qemurv64gate --selftest
./languages/rishi/bin/rishi run tools/fusion/cold_seed_bootstrap_witness.rish
```

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Operator Geode](../README.md) ->
[Public Dev Journal](../../active-development-ww/README.md) ->
[Prepended #2 Board](../../active-pulp-ww/projects/brix-infuse-personal-os-and-husk-bion-macro.md) ->
[Private Templates Guide](../operations/private-room-templates-and-seed-spawn.md)
