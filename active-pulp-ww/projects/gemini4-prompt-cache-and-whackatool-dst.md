# Gemini 4 Prompt-Cache Fusion Optimization & `whackatool` Deterministic Fuzzing

**Language:** EN
**Stamp:** `20261214.024445` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` prose negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Living (`Room: checkable` -- prepended top Calfive public project)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Public Pulp Projects](../README.md) -> [Docs Geode](../../docs-geode/README.md)
-> [`modules/whackatool/`](../../modules/whackatool/README.md) ->
[Glow Rune Atlas](../../docs-geode/api/runes/README.md)

---

## 1. Mission & Steward Authorization

Prepended at **Orbit 48 (`Gemini 1458`)** with full steward liberty to unify,
merge, and single-strand Grain's build cache, Calfive loop rules, chat print
patterns, and deterministic testing libraries into one low-cost, high-velocity,
happy-zone foundation across two interlocking tracks:

1. **Gemini 4 Prompt-Cache Alignment (effective `2027-01-12`):** Capture the
   full **95% (`0.05x`) cache read discount** across repeated `kg` Calfive
   orbits while eliminating silent `1.25x` cache-write churn and opting out
   cleanly on single-turn prompts.
2. **`modules/whackatool/` Deterministic Simulation Fuzzing:** Establish a
   TigerBeetle-inspired seeded fault-injection simulator (`Seed -> Fault ->
   Invariant -> Replay`) run **every movement** as a standing Husk-synced rule,
   integrated across `modules/fusion/`, `libraries/`, `tools/witness/`, and
   `grain-ww`.

---

## 2. Track A -- Gemini 4 Prompt-Cache Economics & Architecture

### 2.1 Exact Pricing Mechanics (Effective January 12, 2027)

| Workload Pattern | Cache Write (`1.25x`) | Cache Read (`0.05x`) | Net Prefix Cost vs Uncached (`1.0x`) |
|---|---|---|---|
| **Single-turn / unique prompt** (default) | `1.25x` | `0` hits | **`+25.0%` penalty** -> MUST opt out! |
| **Single-turn with opt-out (`mode: off`)** | `1.00x` base | `0` hits | **`0.0%` surcharge** (optimal for 1-shots) |
| **2-turn reuse inside 5-min TTL** | `1.25x` | `1 * 0.05x` | `1.30x` vs `2.00x` = **`-35.0%` savings** |
| **15-movement Calfive Orbit (`< 240 s`/turn)** | `1.25x` | `14 * 0.05x` | `1.95x` vs `15.00x` = **`-87.0%` savings** |
| **Prefix-thrashed Orbit (churned rules)** | `15 * 1.25x` | `0` hits | `18.75x` vs `1.95x` = **`9.6x` cost blow-up** |

### 2.2 Five Mechanical Laws for Lower Cost & Higher Velocity

1. **Tier-0 Orbit-Frozen Static Prefix:** Keep `GEMINI.md`, `.gemini/rules/*`,
   `context/templates/model-rules/SHARED_RULES.brix`, and stable tool schemas
   **byte-frozen across all 15 movements of an orbit** (zero per-round
   timestamps or counters inside Tier-0 rules).
2. **Tier-1 Orbit-Frozen Head + Compact Dynamic Tail (`LOOP_PROMPT.md`):**
   Separate stable Calfive score & orbit architecture (top, frozen across the
   orbit) from per-movement volatile deltas (`stamp`, `count`, `latest landing`,
   bottom `<= 28` lines) so prompt prefixes stay hot at `0.05x`.
3. **5-Minute TTL Keepalive Cadence (`< 240 s` Turn Budget):** Each `kg`
   movement completes well inside the `300 s` TTL refresh window (with `10 s`
   wake spacing). Guard long suites such as `cold_seed_bootstrap` (`210.45 s`)
   explicitly under a **`240 s` TTL safety ceiling** in `prefix_cache_governor`.
4. **Explicit Single-Turn Opt-Out (`Flare` & One-Shot Tools):** Whenever
   `expected_reuses < 2`, emit exact Gemini 4 opt-out payloads:
   - Interactions API: `"cache_control": { "mode": "off" }`
   - generateContent API: `"cacheControl": { "mode": "OFF" }`
5. **Compact Chat Print Pattern (`<= 18` Lines):** Report every movement in a
   crisp, warm Gauge summary (`<= 18` lines: header, landed files with clickable
   `file://` links, compact gauge line, `Recommend`, and 4-line `Kirtan`),
   eliminating repeated boilerplate tokens while preserving full clarity.

---

## 3. Track B -- `modules/whackatool/` Deterministic Simulation Fuzzing

Built in Grain's **Silo Technique** ([`context/SILO_TECHNIQUE.md`](../../context/SILO_TECHNIQUE.md))
with warm gratitude to **TigerBeetle** ([`gratitude/TIGER_STYLE.md`](../../gratitude/TIGER_STYLE.md))
as a single-strand, sameness-macro, happy-zone foundation:

- **Module Door & Visual Identity:** [`modules/whackatool/README.md`](../../modules/whackatool/README.md)
  featuring our Whac-A-Mole grain-stalks logo graphic
  ([`assets/whackatool/whackatool_logo.jpg`](../../assets/whackatool/whackatool_logo.jpg)),
  Siloed Active Designing guide, TigerBeetle gratitude, and vegan ahimsa note.
- **Zero-Libc Deterministic Simulation Engine (`#612`):**
  `modules/whackatool/whackatool.rye` runs a SplitMix64/Xoshiro256** seeded
  fault-injection simulator over five live Grain invariants (Tally slab
  freelist ABA/canary, Amphora A/B superblock torn-write failover, Sundial
  monotonic rate window, Market 6-token zero-sum conservation, and Fusion
  Gemini-4 prefix-cache TTL/cost model) in `< 160 ms` (`2,048` seeded ops,
  100% bit-exact seed replay, planted red catcher `WHACKATOOL_CAUGHT`, atomic
  Ed25519 `.kyri` receipt).
- **Per-Movement Standing Rule:** Synced through `SHARED_RULES.brix` into all
  `20/20` Husk-generated model files (`.gemini/rules/*` and
  `yonder-ww/models/*`) and wired into `grain-ww whack` so every movement runs
  seeded deterministic fuzzing in milliseconds.

---

## 4. Orbit 48 Execution Queue (Checkable Milestones)

- [x] **Gemini 1458 (`3/15` Orbit 48):** Prepend this Calfive public project,
  paint & install `assets/whackatool/whackatool_logo.jpg`, author Silo-Techniqued
  `modules/whackatool/README.md`, and sync Gemini 4 prompt-cache + `whackatool`
  rules across all `20/20` Husk-generated model files.
- [x] **Cancer 1459 (`4/15` Orbit 48 -- Bion `#612`):** Ship Ring-1 zero-`-lc`
  `modules/whackatool/whackatool.rye` + witness, seat `modules/whackatool 1` in
  `ring_census.kyri`, wall at `80` cols in `gates.kyri`, and wire `grain-ww whack`.
- [x] **Leo 1460 (`5/15` Orbit 48 -- Bion `#613`):** Ship Ring-1 zero-`-lc`
  `modules/fusion/prefix_cache_governor.rye` + witness (Gemini 4 cost proof,
  Tier-0 prefix stability hash, `< 240 s` TTL ceiling check, opt-out JSON
  emitter) and refactor `modules/loop/LOOP_PROMPT.md` into Orbit-Frozen Head +
  Compact Dynamic Tail.
- [x] **Virgo 1461 (`6/15` Orbit 48 -- Bion `#614`):** Ship Ring-4 zero-`-lc`
  `modules/vantage/conifer_pty_canvas.rye` (real Linux `/dev/ptmx` Conifer
  canvas) verified under our new per-movement `whackatool` fuzzing rule.
- [ ] **Libra 1462 .. the fund 1470 (`#615..#620` + Geode + Auto `ww` Publish):**
  Integrate `whackatool` fuzz adapters with `libraries/` and `cold_seed_bootstrap`,
  refresh `build_census`, author Orbit 48 Geode guide (`134/134`), run Fixed
  Sky Rota Audit, and auto-publish clean `ww` at **the fund 1470**.

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Public Pulp Projects](../README.md) ->
[`modules/whackatool/`](../../modules/whackatool/README.md) ->
[Docs Geode](../../docs-geode/README.md) ->
[Glow Rune Atlas](../../docs-geode/api/runes/README.md)
