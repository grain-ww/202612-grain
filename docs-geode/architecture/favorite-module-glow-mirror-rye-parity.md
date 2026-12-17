# Favorite-Module `.glow` & Mirror-Rye Parity Wave (`Geode #148/148`)

**Stamp:** `20261214.200500-est` | **Orbit `111`** (`1,651..1,665`, Quest `23`) | **Voice:** Teacher Reya

Orbit `111` opens **Quest `23`** by bringing **eight** core Grain rooms into
pure `.glow` with byte-exact `<dir>/rye/<stem>.rye` Mirror-Rye twins lowered
automatically by self-hosted `stage2_glowc` through `grain-ww glow lower`.
Across `10` consecutive bions (`#708..#717`), Grain crossed **`50 / 50`
Mirror-Rye twins**, reached **`89.1%`** new-code `.glow` parity since Quest
`21` (`49` pure `.glow` hearts beside `6` thin zero-`-lc` `.rye` crusts),
opened **`102 / 102`** live `grain-ww service` doors, and set a new all-time
cold-seed speed record of **`343 / 343` flagships in `188.60 s`
(`0.550 s / bion`)** with zero `vendor/` symlinks and zero ring climbs.

---

## 1. Eight Rooms, One Canonical Layout

Every Glow-dependent module in Grain follows one repeatable shape:

```text
modules/<room>/<stem>.glow       # Pure citizen logic (<= 80 cols, zero heap)
modules/<room>/rye/<stem>.rye    # SHA3-pinned Mirror-Rye twin (`grain-ww glow lower`)
tools/<room>/<room>_<stem>_witness.rish  # Positive + negative metal confirmation
```

Thin Ring-4 Rye orchestrators (`favorite_parity_bridge.rye`, `#717`) import
directly from `../<room>/rye/<stem>.rye` with zero symlinks and zero ring
climbs.

| Bion | Room (Ring) | Pure `.glow` Source | Mirror-Rye Twin | Metal Capability Confirmed |
|---|---|---|---|---|
| `#708` | `amphora` (Ring 2) | [`compaction_policy.glow`](../../modules/amphora/compaction_policy.glow) | [`compaction_policy.rye`](../../modules/amphora/rye/compaction_policy.rye) | Tiered/leveled `L0..L3` planner, MVCC tombstone TTL guard, write-amp & IO budget cap, `6` refusals |
| `#709` | `blaze` (Ring 3) | [`dag_wave_scheduler.glow`](../../modules/blaze/dag_wave_scheduler.glow) | [`dag_wave_scheduler.rye`](../../modules/blaze/rye/dag_wave_scheduler.rye) | `6`-node diamond DAG scheduled across `4` bounded `2`-lane waves, cycle & self-loop refusal (`5` refusals) |
| `#710` | `comlink` (Ring 2) | [`peer_health_scorer.glow`](../../modules/comlink/peer_health_scorer.glow) | [`peer_health_scorer.rye`](../../modules/comlink/rye/peer_health_scorer.rye) | EWMA RTT/loss scorer + Closed/Open/Half-Open circuit breaker (`0->2->1->0`), `2`-probe recovery, `5` refusals |
| `#711` | `vantage` (Ring 4) | [`damage_rect_clipper.glow`](../../modules/vantage/damage_rect_clipper.glow) | [`damage_rect_clipper.rye`](../../modules/vantage/rye/damage_rect_clipper.rye) | `1280x800` Carry RLCD AABB dirty-rect clipper & coalescer, partial vs full (`>55%`) waveform selector, `4` refusals |
| `#712` | `canopy` (Ring 3) | [`manifest_policy.glow`](../../modules/canopy/manifest_policy.glow) | [`manifest_policy.rye`](../../modules/canopy/rye/manifest_policy.rye) | Ring-hierarchy validator, `2000->4000->8000` ms exponential backoff, flap-loop quarantine, `4` refusals |
| `#713` | `sundial` (Ring 4) | [`calfive_schedule_core.glow`](../../modules/sundial/calfive_schedule_core.glow) | [`calfive_schedule_core.rye`](../../modules/sundial/rye/calfive_schedule_core.rye) | Exact `15/75/375/1875` Orbit/Quest/Journey/Section clock (`1656 -> 111/23/5/1`, `1875 -> 125/25/5/1`), `4` refusals |
| `#714` | `caravan` (Ring 1) | [`backpressure_valve.glow`](../../modules/caravan/backpressure_valve.glow) | [`backpressure_valve.rye`](../../modules/caravan/rye/backpressure_valve.rye) | Credit AIMD window (`16->18->9`), ECN multiplicative decrease, hi/lo watermark hysteresis (`0->1->0`), `4` refusals |
| `#715` | `fusion` (Ring 1) | [`cache_key_planner.glow`](../../modules/fusion/cache_key_planner.glow) | [`cache_key_planner.rye`](../../modules/fusion/rye/cache_key_planner.rye) | Overflow-safe content-hash fold, `300 s` sliding TTL refresh/eviction, Gemini 4 cache ON/OFF governor, `4` refusals |
| `#716` | `vantage` (Ring 4) | [`favorite_modules_soak.glow`](../../modules/vantage/favorite_modules_soak.glow) | [`favorite_modules_soak.rye`](../../modules/vantage/rye/favorite_modules_soak.rye) | **`50/50` Mirror-Rye Milestone!** `11`-import `8`-room pure `.glow` Sheaf running `12,288` deterministic ops (`d1 == d2`) |
| `#717` | `vantage` (Ring 4) | [`favorite_parity_bridge.rye`](../../modules/vantage/favorite_parity_bridge.rye) | Imports all `8` `rye/` twins | Zero-`-lc`, zero-symlink `8`-room orchestrator + SHA3-256 Merkle digest + Ed25519 receipt + live `89.1%` `.glow` parity check |

---

## 2. Live Service Doors & All-Time Cold-Seed Record

- **Unified Front Doors (`102 / 102`):** Aquarius `1,661` wired `compaction`
  (`#101`, built directly from `modules/amphora/rye/compaction_policy.rye`) and
  `paritybridge` (`#102`, built from `modules/vantage/favorite_parity_bridge.rye`)
  into [`languages/rishi/grain_ww_cli.rye`](../../languages/rishi/grain_ww_cli.rye),
  confirmed live by [`grain_ww_service_doors_witness.rish`](../../tools/loop/grain_ww_service_doors_witness.rish).
- **Cold-Seed Bootstrap Record (`343 / 343` in `188.60 s`):** Pisces `1,662`
  bootstrapped Rye, Rishi, `grain-ww`, `stage2_glowc`, all `50/50` Mirror-Rye
  twins, and `343` flagship bions inside an isolated zero-`vendor/` pen at
  **`0.550 s / bion`**, catching and healing three real production drifts:
  1. Renamed the 15th-movement cadence field in `calfive_schedule_core.glow` to
     `cad15` so `fusion_sow` ships both source and mirror with `withheld=0`.
  2. Synchronized the `bions 717` header line in
     [`tools/witness/seconds.kyri`](../../tools/witness/seconds.kyri) for
     `pier_doctor` parity (`PIER_DOCTOR_OK bions=717 parity=1 climbs=0`).
  3. Kept sequential `50/50` Mirror-Rye drift verification centralized in
     [`glow_rye_mirror_parity_witness.rish`](../../tools/glow/glow_rye_mirror_parity_witness.rish)
     immediately after Wave `3`, eliminating concurrent `stage2_glowc` races on
     cold pens.

---

## 3. Glow Rune Myofascia

Every Orbit `111` bion exercises the production self-hosted rune spine:

- **Frame & Sheaf Imports:** [`/-` (`fashep`)](../api/runes/fashep.md),
  [`/+` (`faslus`)](../api/runes/faslus.md),
  [`/$` (`fasbuc`)](../api/runes/fasbuc.md),
  [`/~` (`fassig`)](../api/runes/fassig.md).
- **Records, Cores, & Bounded Control:**
  [`+$` (`lusbuc`)](../api/runes/lusbuc.md),
  [`|%` (`barcen`)](../api/runes/barcen.md),
  [`++` (`luslus`)](../api/runes/luslus.md),
  [`|=` (`bartis`)](../api/runes/bartis.md),
  [`^-` (`kethep`)](../api/runes/kethep.md),
  [`=/` (`tisfas`)](../api/runes/tisfas.md),
  [`=.` (`tisdot`)](../api/runes/tisdot.md),
  [`|-` (`barhep`)](../api/runes/barhep.md),
  [`?:` (`wutcol`)](../api/runes/wutcol.md),
  [`?>` (`wutgar`)](../api/runes/wutgar.md),
  [`~|` (`sigbar`)](../api/runes/sigbar.md), and
  [`~%` (`sigcen`)](../api/runes/sigcen.md).

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) ->
[Glow Rune Atlas](../api/runes/README.md) ->
[Quest 22 Capstone Geode](quest22-capstone-tablecloth-skate-vertical-slice.md) ->
[Section 1 Main Plan](../../active-pulp-ww/projects/section1-lila-glow-parity-and-tablecloth-skate.md)
