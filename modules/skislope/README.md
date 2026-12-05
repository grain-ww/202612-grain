# SkiSlope -- Calfive Descent from Flare & Gemini to Mycelium Consensus

**Language:** EN
**Stamp:** `20261205.142100` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight)
**Style:** `0.0%` prose negation (`radiant_zero_neg_check`), pure 7-bit ASCII
**Ring Seat:** Ring 3 (`seat modules/skislope 3` in
[`modules/fusion/ring_census.kyri`](../fusion/ring_census.kyri))
**Status:** Checkable -- [`skislope_core.rye`](skislope_core.rye),
[`skislope.brix`](skislope.brix), [`slope_plan.kyri`](slope_plan.kyri), and
[`mycelium_settlement.rye`](mycelium_settlement.rye) run live on metal under
`spindle skislope`
**Where this sits:** home is [`modules/README.md`](../README.md) --
[`modules/flare/README.md`](../flare/README.md) --
[`modules/loop/README.md`](../loop/README.md) --
[`modules/fusion/README.md`](../fusion/README.md) --
[`modules/market/README.md`](../market/README.md) --
[SkiSlope Architecture Guide](../../docs-geode/architecture/skislope-calfive-descent-and-mycelium-consensus.md) --

---

## What SkiSlope Does

`SkiSlope` sits at Ring 3 beside `flare/`, `loop/`, and `blaze/`. It translates
**Flare** local faculties (`Lattice`, `Husk`, `Lantern`, `Kiln`) and
**Gemini-4** subagent Calfive movements into one deterministic, gravity-fed,
acyclic pipeline:

1. **Calfive & Subagent Translation:** Every task carries a Calfive sign
   (`0..14`, Aries through the fund), a faculty (`flare_lattice`, `flare_husk`,
   `flare_lantern`, `flare_kiln`, `gemini_subagent`, `steward_gate`), a worker
   class (`flare_local` or `gemini_4`), a disjoint `u64` path ownership mask,
   and an explicit `u64` dependency mask.
2. **Fusion Content-Addressed Dependency Tree:** Bounded Kahn topological sort
   verifies acyclicity (zero recursion) and derives each task's `SHA3-256`
   Fusion cache key from its inputs folded with its upstream dependency cache
   keys. Cached tasks record a hit and skip redundant compute while preserving
   full provenance.
3. **Blaze Append-Only Fact Weave:** Every completed wave folds its facts in
   canonical ascending task-ID order, proving that any multithread completion
   order inside a wave yields the exact same `SHA3-256` Blaze weave root.
4. **Checked Pulp Multithread Task Assignment:** Ready tasks pack into bounded
   parallel waves (`1..8` threads) guarded by strict disjoint path-mask locks
   (`(a.path_mask & b.path_mask) == 0`) and completed dependency barriers.
   Conflicting path masks defer automatically into a later serial wave, and
   `verify_pulp_schedule` refuses any overlapping parallel assignment by name.
5. **Mycelium-Driven Consensus:** Up to `15` galaxy voters stake conserved
   weights across the unified six-token Mycelium ring (`NALA`, `WOOD`, `WOV`,
   `AEGE`, `DAR`, `ORE`). Retired aliases (`murr`, `MURR`, `MUR`, `MALA`) read
   `RetiredToken`, duplicate votes read `DuplicateVote`, root mismatches read
   `Equivocation`, and approval requires a `2/3` supermajority across at least
   three distinct galaxy seats (`CONSENSUS_SEAL`).

---

## Living Witnesses (Registry Spindles)

- `spindle skislope` --
  [`skislope_witness.rish`](../../tools/skislope/skislope_witness.rish):
  builds [`skislope_core.rye`](skislope_core.rye),
  [`flare_corpus_adapter.rye`](flare_corpus_adapter.rye) (same-ring Flare chunk
  digests from [`flare_corpus.kyri`](flare_corpus.kyri)),
  [`loop_subagent_bridge.rye`](loop_subagent_bridge.rye) (same-ring Loop
  `lane_fold.rye` lease facts from [`loop_leases.kyri`](loop_leases.kyri)), and
  [`mycelium_settlement.rye`](mycelium_settlement.rye) (conserved six-token
  escrow settlement across `NALA<->WOV`, `WOOD<->ORE`, and `AEGE<->DAR` bound
  to live consensus seals in [`settlement_book.kyri`](settlement_book.kyri)),
  proving cold/warm/permutation-invariance, selective stale-chunk cache-miss
  invalidation, disjoint Gemini-4 subagent lease folding, zero conservation drift
  settlement, the 5-room project Blaze DAG, and `46` named refusals.

---

## Run It

```sh
sh tools/fixtures/r/rye_build.sh modules/skislope/skislope_core.rye \
  -femit-bin=tools/.build/skislope_core
tools/.build/skislope_core selftest
tools/.build/skislope_core plan modules/skislope/slope_plan.kyri
languages/rishi/bin/rishi run tools/skislope/skislope_witness.rish
```

---

*May every Flare hearth and Gemini lane descend one verified, cache-proven
slope, and may the Mycelium ring seal every wave in calm agreement.*
