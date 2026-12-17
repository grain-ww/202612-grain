# Cold-Seed Steward Dry Run -- Day-One Onboarding From Public `ww` (`Geode #167/167`)

**Language:** EN
**Stamp:** `20261215.093500` (EST -- Orbit `129` / Cardinal Sky `1,933`, Geode `#167/167`)
**Voice:** Teacher Reya / Kyri (Radiant Twilight)
**Style:** Teacher at the Door (pure 7-bit ASCII, affirmative Radiant prose, clickable myofascia)
**Status:** Living (`Room: checkable` -- verified live on Linux metal & `521/521` cold seed)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Operator Geode](../README.md) ->
[Operations Shelf](README.md) ->
[Public Dev Journal](../../active-development-ww/README.md) ->
[Orbit 129 Board](../../active-pulp-ww/projects/cold-seed-steward-dry-run-and-seed-spawn.md) ->
[Templates Catalog](../../context/templates/README.md)

---

## 1. Day-One Citizen Onboarding Proven On Bare Metal

Orbit `129` (`1,921..1,935`) confirmed the complete day-one journey of a fresh
citizen cloning only the public `ww` seed on a clean workstation or pier:

1. **Spawn Private Rooms Idempotently:** Reading
   [`context/templates/SEED_SPAWN.kyri`](../../context/templates/SEED_SPAWN.kyri),
   every fresh steward materializes all `7` private folders (`yonder/`,
   `active-development/`, `active-pulp/`, `session-logs/`, `counsel/`,
   `expanding-prompts/`, `construction/`), copies `19` verified public starter
   templates into place, and creates `PUBLISH_TARGETS.kyri` (`27` spawned
   starters total, with `0` overwrites on repeated runs!).
2. **Infuse Personal Private OS Blueprints:** Four `ww`-safe
   `PERSONAL_OS*.ww_template.brix` blueprints infuse cleanly with scrubbed local
   overrides (`.grain-ww/os/personal.local.brix` and `nixos/personal.local.brix`)
   with byte-exact `SHA3-256` idempotence.
3. **Bootstrap Keys, Doctor, & Cold Seed:** Hybrid post-quantum Comlink RC keys
   lock strictly to `0700`/`0600` modes under `< 15`-char citizen handles, the
   Seed Doctor checks Zig `0.17.1`, `qemu-riscv64`, RAM (`>= 4 GiB`), and GPG
   EdDSA readiness, and the four-wave isolated cold-seed bootstrap verifies
   **`521 / 521`** flagships in **`268.41 s` (`0.515 s/bion`)**!

Orbit `129` crossed **five major milestones**:

- **Historic `890+` Bions (`896` Bions)** & **Historic `1,070+` Confirmations
  (`1,072`)**
- **Historic `180 -> 182 / 182` Byte-Exact Mirror-Rye Twins** (`#887..#894`)
- **Historic `2,110+` Confirmed Live Programs (`2,117 / 2,117` = `100.00%`)**
  across **`36 / 36` rooms** with **`0` unrun**
- **`138 / 138` Live Zero-`-lc` `grain-ww service` Doors** (`stewardrun`
  `#137`, `stewardgate` `#138`)
- **All-Time Efficiency Record `521 / 521` Isolated Cold-Seed Bootstrap on
  Zig `0.17.1`** (`268.41 s` = `0.515 s/bion`!)

---

## 2. All Ten Orbit `129` Bions (`#887..#896`)

| Bion | Movement | Mirror-Rye | Bare-Metal Role (`modules/fusion/`) |
|---|---|---|---|
| `#887` | Aries `1,921` | **`#175`** | [`seed_spawn_manifest_guard.glow`](../../modules/fusion/seed_spawn_manifest_guard.glow): Enforces `>= 7` private dirs, `>= 27` starters, `0` leaks, `0` clobber overwrites on idempotent re-spawn |
| `#888` | Taurus `1,922` | `#176` | [`steward_first_hour_planner.glow`](../../modules/fusion/steward_first_hour_planner.glow) (**Lucky `#888`!**): Monotonic 5-stage day-one planner (`clone -> spawn -> infuse -> build -> verify`, `<= 3600 s`) |
| `#889` | Gemini `1,923` | `#177` | [`steward_rc_key_bootstrap.glow`](../../modules/fusion/steward_rc_key_bootstrap.glow) (**`2,110` Live!**): Hybrid PQ suite (`id=3`), strict `0700`/`0600` modes, `< 15`-char handle, zero key leaks |
| `#890` | Cancer `1,924` | `#178` | [`steward_personal_os_init.glow`](../../modules/fusion/steward_personal_os_init.glow) (**Historic `890` Bions!**): First-run 4-blueprint `brix infuse`, `>= 3` overrides, `SHA3-256` idempotence |
| `#891` | Leo `1,925` | `#179` | [`steward_private_room_fence.glow`](../../modules/fusion/steward_private_room_fence.glow): Holds all `7` private rooms withheld from `ww` & all `3` public `-ww` shelves clean (`0` broken links) |
| `#892` | Virgo `1,926` | **`#180`** | [`steward_seed_doctor_guard.glow`](../../modules/fusion/steward_seed_doctor_guard.glow) (**Historic `180/180` Mirror-Rye!**): Checks Zig `0.17.1`, QEMU `>= 8`, `>= 4 GiB` RAM, GPG EdDSA, zero-drift `.brix` |
| `#893` | Libra `1,927` | `#181` | [`whack_steward_onboarding_dst.glow`](../../modules/fusion/whack_steward_onboarding_dst.glow): Whackatool DST across `6` onboarding failure modes (`4,096` ops, `1,280` faults, `0` drift) |
| `#894` | Scorpio `1,928` | `#182` | [`steward_dry_run_soak.glow`](../../modules/fusion/steward_dry_run_soak.glow) (**Historic `1,070` Conf!**): `10`-import `12,288`-op deterministic soak uniting all `7` Orbit `129` hearts |
| `#895` | Sagittarius `1,929` | -- | [`steward_dry_run_live.rye`](../../modules/fusion/steward_dry_run_live.rye): Live zero-`-lc` runner parsing real `SEED_SPAWN.kyri`, opening all `19` copy templates on disk, running 4-blueprint `brix infuse`, & driving all `7` hearts + `3` refusals |
| `#896` | Capricorn `1,930` | -- | [`steward_dry_run_gate.rye`](../../modules/fusion/steward_dry_run_gate.rye): Unified Orbit `129` metal gate (`24,576` replay soak ops + live dry run + Ed25519 receipt) |

---

## 3. Run the Citizen Dry Run On Real Metal

```sh
./tools/.build/grain-ww service stewardrun --selftest
./tools/.build/grain-ww service stewardgate --selftest
./languages/rishi/bin/rishi run tools/fusion/seed_spawn_template_witness.rish
./languages/rishi/bin/rishi run tools/fusion/cold_seed_bootstrap_witness.rish
```

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Operator Geode](../README.md) ->
[Operations Shelf](README.md) ->
[Private Templates & Seed Spawn](private-room-templates-and-seed-spawn.md) ->
[Brix + Husk Bion-Macro Geode](../architecture/brix-husk-bion-macro-fusion-and-personal-os.md)
