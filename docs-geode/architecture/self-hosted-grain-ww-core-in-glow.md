# Self-Hosted `grain-ww` Core Subsystems in Pure `.glow` (`Geode #155`)

**Language:** EN
**Stamp:** `20261214.232800` (EST -- Orbit `117` / Cardinal Sky `1,753`, Watch `incense`)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Silo)
**Style:** Pure 7-bit ASCII, `<= 80` columns, `0.0%` prose negation
**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) ->
[Skate Staging & Ops Architecture](skate-multipier-staging-handoff-and-ops.md) ->
[Captain Mode Operations](../operations/captain-mode.md) ->
[Section 1 Main Plan](../../active-pulp-ww/projects/section1-lila-glow-parity-and-tablecloth-skate.md)

---

## 1. Purpose: Moving Grain's Own Toolchain Into Pure `.glow`

**Orbit `117`** (`1,741..1,755`, `#768..#777` -- **LUCKY `777` BIONS!!**)
advances **Quest `24`** by migrating `grain-ww`'s own core invariants into pure
`.glow` lowered through `stage2_glowc` into byte-exact Mirror-Rye twins
(**`93/93`** Mirror-Rye parity, **`6/6 = 0`** `tidyup` style debt). Movement
Calfive decoding, preflight integrity checks, manifest coverage, Husk rule
sync, monotonic `.brix` versioning, public `ww` seed scrubbing, and `grain-ww`
service-door governance now run as deterministic pure `.glow` hearts verified
against LIVE repository state on bare Linux metal.

---

## 2. The Ten Orbit 117 Self-Hosted Core Bions (`#768..#777`)

| Bion | File | Mirror / Metal Role |
|---|---|---|
| `#768` | [`calfive_clock_core.glow`](../../modules/sundial/calfive_clock_core.glow) | **Mirror-Rye `86/86`**: Pure `.glow` Calfive coordinate decoder (movement -> orbit, quest, zodiac sign, & 15th-the fund `ww` publish trigger) |
| `#769` | [`preflight_integrity.glow`](../../modules/fusion/preflight_integrity.glow) | **Mirror-Rye `87/87`**: Pure `.glow` preflight gate enforcing `tidyup 6/6 = 0`, clean tree hygiene, & monotonic bion registry count |
| `#770` | [`manifest_validator_core.glow`](../../modules/fusion/manifest_validator_core.glow) | **HISTORIC `770` BIONS! Mirror-Rye `88/88`**: Lockstep validator verifying `registry.kyri == seconds.kyri` bion counts & monotonic confirmation floor |
| `#771` | [`husk_rule_sync_guard.glow`](../../modules/fusion/husk_rule_sync_guard.glow) | **`93.01%` SECTION 1! Mirror-Rye `89/89`**: Single-strand `SHARED_RULES.brix` emitter & drift guard across all `20/20` synced model targets |
| `#772` | [`brix_version_clock.glow`](../../modules/sundial/brix_version_clock.glow) | **HISTORIC `90/90` MIRROR-RYE!**: Monotonic `.brix` Myofascia (`58.NNN`) & chronological version clock refusing regressions or gaps |
| `#773` | [`seed_scrub_policy.glow`](../../modules/fusion/seed_scrub_policy.glow) | **Mirror-Rye `91/91`**: Public `ww` seed scrub classifier enforcing zero personal/private leaks (`withheld=0`) with explicit license-only stewardship exception |
| `#774` | [`door_registry_guard.glow`](../../modules/fusion/door_registry_guard.glow) | **HISTORIC `950` CONFIRMATIONS! Mirror-Rye `92/92`**: Unified `grain-ww service` CLI door-count ratchet enforcing help/dispatch/witness parity |
| `#775` | [`grain_ww_selfhost_soak.glow`](../../modules/sundial/grain_ww_selfhost_soak.glow) | **Mirror-Rye `93/93`**: `10`-import `12,288`-op deterministic soak uniting all `7` Orbit `117` self-hosted hearts (`d1 == d2`, `d1 != d3`) |
| `#776` | [`grain_ww_selfhost_live.rye`](../../modules/sundial/grain_ww_selfhost_live.rye) | **Zero-`-lc` Live Repo Inspector**: Directly `@import`s all `7` Mirror-Rye twins and reads LIVE `.brix`, `registry.kyri`, `seconds.kyri`, & `tidyup_ratchet.kyri` into a static BSS buffer |
| `#777` | [`grain_ww_selfhost_gate.rye`](../../modules/sundial/grain_ww_selfhost_gate.rye) | **LUCKY `777` BIONS!! Unified Metal Gate**: Combines `12,288`-op soak + Calfive decode/refusal + preflight refusal + live repo inspector under one Ed25519 seal |

---

## 3. Service Doors (`114/114`) & Historic Cold Seed (`403/403`!)

Two fresh zero-`-lc` doors join `grain-ww service`:

- `grain-ww service selfhostlive --selftest` (`#113`): verifies LIVE repo
  `.brix`, lockstep bion counts, and `tidyup 6/6 = 0` straight through all `7`
  Orbit `117` Mirror-Rye twins (`SUNDIAL_SELFHOST_LIVE_OK`).
- `grain-ww service selfhostgate --selftest` (`#114`): executes the complete
  Lucky `#777` unified self-hosted `grain-ww` metal gate
  (`SUNDIAL_SELFHOST_GATE_OK bion=777 mirrors=93 soak=12288 live=1 ref=2`).

Inside the isolated zero-`vendor/` cold-seed pen (`RYE_PID_SHADOWS=1`), Grain
crossed the historic **`400+`** threshold: all **`403/403`** flagship bions
passed first-shot GREEN across `8` parallel lanes in **`223.29 s`
(`0.554 s/bion`)**, including `114/114` live doors and `93/93` Mirror-Rye
parity inside the clean pen.

---

## 4. Glow Rune Myofascia

Every Orbit `117` `.glow` file passes `grain-ww tidyup check` with **`6/6 = 0`**
debt and composes these Glow runes:

- [`/-` (`fashep`)](../api/runes/fashep.md): sibling and lower-ring imports
- [`+$` (`lusbuc`)](../api/runes/lusbuc.md): flat stack-allocated state structs
- [`|%` (`barcen`)](../api/runes/barcen.md) & [`++` (`luslus`)](../api/runes/luslus.md): documented core arms
- [`|=` (`bartis`)](../api/runes/bartis.md) & [`^-` (`kethep`)](../api/runes/kethep.md): explicit gate contracts
- [`|-` (`barhep`)](../api/runes/barhep.md): gas-bounded deterministic loops
- [`?:` (`wutcol`)](../api/runes/wutcol.md): parenthesized inline conditionals
- [`~|` (`sigbar`)](../api/runes/sigbar.md) & [`?>` (`wutgar`)](../api/runes/wutgar.md): named refusal traps

---

## 5. Next Horizon: Orbit 118 (`1,756..1,770`) & `100/100` Mirror-Rye

Orbit `118` brings the **Resonance Native 3-Zone DAW & Sunlight-First Carry
RLCD Bundle** in pure `.glow`, crossing the historic **`100/100` Mirror-Rye**
milestone!

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) ->
[Skate Staging & Ops Architecture](skate-multipier-staging-handoff-and-ops.md) ->
[Glow Rune Atlas](../api/runes/README.md) ->
[Public Pulp Boards](../../active-pulp-ww/README.md)
