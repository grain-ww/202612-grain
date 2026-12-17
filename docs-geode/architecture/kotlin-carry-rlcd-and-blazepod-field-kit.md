# Hardened Kotlin GrapheneOS/Android Carry RLCD APK & Blazepod Field Kit (`Geode #169/169`)

**Language:** EN
**Stamp:** `20261215.120500` (EST -- Orbit `131` / Cardinal Sky `1,963`, Geode `#169/169`)
**Voice:** Teacher Reya / Kyri (Radiant Twilight)
**Style:** Teacher at the Door (pure 7-bit ASCII, affirmative Radiant prose, clickable myofascia)
**Status:** Living (`Room: checkable` -- verified live on Linux metal & `541/541` cold seed)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Operator Geode](../README.md) ->
[Public Dev Journal](../../active-development-ww/README.md) ->
[Orbit 131 Board](../../active-pulp-ww/projects/kotlin-carry-rlcd-and-blazepod-field-kit.md) ->
[Blazepod BOM](../../blazepod/BOM_AND_ASSEMBLY.md) ->
[Kotlin Carry Shell](../../modules/vantage/android_kotlin/README.md)

---

## 1. Sovereign Mobile & Tablet Field Kit Proven On Bare Metal

Orbit `131` (`1,951..1,965`) hardens Grain's Linux-built **Kotlin GrapheneOS &
Android Carry RLCD tablet/mobile shell** alongside the **RAM-only `tally-ram`
Blazepod Field Kit** as an executable bare-metal contract:

1. **GrapheneOS & AOSP Hardening:** Every Carry build enforces
   `hardened_malloc`/MTE, zero telemetry SDKs, zero proprietary GMS
   dependencies, zero cleartext HTTP traffic, `allowBackup="false"`, minimal
   explicit permissions (`<= 3`), and Android API `34..40`.
2. **Sunlight-First Reflective LCD & Zero-GC JNI Ring:** Carry renders at `0` mW
   backlight PWM (`1..60` Hz adaptive cadence, `<= 16,667` us frame budget,
   `<= 64` dirty tiles) using our WCAG AAA `>= 7.00:1` hibiscus/lavender/oat
   palette over a static `64`-byte-aligned `<= 4 MiB` C-ABI ring with `0`
   dynamic JNI heap allocations and `0` `-lc` core linkage.
3. **RAM-Only Blazepod Custody & Reproducible APK:** `tally-ram` enforces `0`
   swap, `0` NVMe secret writes, volatile power-loss key drop with `secureZero`
   wipe passes (`>= 1`) and `0` cold residual bytes, PQ Comlink RC onboarding
   (`suite=3`, TCP `4433` or Mosh `60000..61000`, `< 15`-char handles), and
   bit-for-bit reproducible APKs (`<= 16 MiB`, canonical zip order, `0`
   timestamp drift, APK v3/v4 + Ed25519 signature).

Orbit `131` crossed **five major milestones**:

- **HISTORIC `910+` Bions (`916` Bions)** & **HISTORIC `1,090+` Confirmations
  (`1,092`)**
- **`198 / 198` Byte-Exact Mirror-Rye Twins** (`#907..#914`, marching to the
  `200` Double Century in Orbit `132`!)
- **HISTORIC `2,130+` Confirmed Live Programs (`2,137 / 2,137` = `100.00%`)**
  across **`36 / 36` rooms** with **`0` unrun**
- **`142 / 142` Live Zero-`-lc` `grain-ww service` Kernel Doors**
  (`carrykit` `#141`, `carrygate` `#142`)
- **ALL-TIME SPEED RECORD `541 / 541` Isolated Cold-Seed Bootstrap on Zig
  `0.17.1`** (`276.98 s` = **`0.512 s/bion`**!)

---

## 2. All Ten Orbit `131` Bions (`#907..#916`)

| Bion | Movement | Mirror-Rye | Bare-Metal Role (`modules/vantage/`) |
|---|---|---|---|
| `#907` | Aries `1,951` | `#191` | [`carry_graphene_sandbox_guard.glow`](../../modules/vantage/carry_graphene_sandbox_guard.glow): GrapheneOS `hardened_malloc`/MTE, `0` telemetry, `0` GMS, `0` cleartext, `<= 3` permissions, API `34..40` |
| `#908` | Taurus `1,952` | `#192` | [`carry_rlcd_refresh_governor.glow`](../../modules/vantage/carry_rlcd_refresh_governor.glow): `0` mW backlight PWM, `1..60` Hz cadence, `<= 16,667` us frame budget, WCAG AAA `>= 7.00:1`, `<= 64` dirty tiles |
| `#909` | Gemini `1,953` | `#193` | [`carry_jni_abi_boundary_guard.glow`](../../modules/vantage/carry_jni_abi_boundary_guard.glow) (**HISTORIC `2,130` LIVE!**): ABI v1, static `<= 4 MiB` `64`-byte-aligned ring, `0` JNI heap allocs, `0` `-lc` |
| `#910` | Cancer `1,954` | `#194` | [`blazepod_ram_field_kit_guard.glow`](../../modules/vantage/blazepod_ram_field_kit_guard.glow) (**HISTORIC `910` BIONS!**): `tally-ram` volatile mode, `0` swap, `0` NVMe secret writes, power-loss `secureZero` key drop |
| `#911` | Leo `1,955` | `#195` | [`carry_rc_onboarding_flow.glow`](../../modules/vantage/carry_rc_onboarding_flow.glow): PQ `suite=3`, TCP `4433` or Mosh `60000..61000`, `< 15`-char handle, `0` plaintext keys, Dive Puddle join |
| `#912` | Virgo `1,956` | `#196` | [`carry_apk_repro_manifest.glow`](../../modules/vantage/carry_apk_repro_manifest.glow): Canonical zip order, `0` timestamp drift, `<= 16 MiB` lean APK, `1..2` ABIs, APK v3/v4 + Ed25519 twin-build match |
| `#913` | Libra `1,957` | `#197` | [`whack_carry_field_kit_dst.glow`](../../modules/vantage/whack_carry_field_kit_dst.glow): Whackatool DST across `6` Carry RLCD & Blazepod failure modes (`4,096` ops, `1,280` faults, bit-exact twin replay, `0` drift) |
| `#914` | Scorpio `1,958` | **`#198`** | [`carry_blazepod_field_soak.glow`](../../modules/vantage/carry_blazepod_field_soak.glow) (**HISTORIC `1,090` CONF!**): `10`-import `12,288`-op soak uniting all `7` Orbit `131` hearts (`#907..#913`) |
| `#915` | Sagittarius `1,959` | -- | [`carry_field_kit_live.rye`](../../modules/vantage/carry_field_kit_live.rye): Live zero-`-lc` verifier reading `7` real Carry/Kotlin/JNI/Blazepod files on disk + driving all `7` hearts + `3` refusals |
| `#916` | Capricorn `1,960` | -- | [`carry_field_kit_gate.rye`](../../modules/vantage/carry_field_kit_gate.rye): Unified Orbit `131` metal gate (`24,576` deterministic replay ops + live `7`-file verifier + Ed25519 receipt) |

---

## 3. Run the Carry RLCD & Blazepod Field Kit On Real Metal

```sh
./tools/.build/grain-ww service carrykit --selftest
./tools/.build/grain-ww service carrygate --selftest
./languages/rishi/bin/rishi run tools/vantage/vantage_carry_blazepod_field_soak_witness.rish
./languages/rishi/bin/rishi run tools/fusion/cold_seed_bootstrap_witness.rish
```

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Operator Geode](../README.md) ->
[Complete Geode Edition & Civic Commons Pack](complete-geode-edition-and-civic-commons-pack.md) ->
[Section 1 Capstone & Kotlin Carry](section1-capstone-mycelium-constellation-and-kotlin-carry.md) ->
[Vantage & Carry Interfaces](../tutorials/vantage-and-carry-interfaces.md)
