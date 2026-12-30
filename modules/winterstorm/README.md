# `modules/winterstorm/` -- Building Houses That Hold Through Every Storm

**Language:** EN
**Stamp:** `20261230.122714` (EST -- Molt Breached from elder fuzzer into `Winterstorm`)
**Voice:** Outreach Reya / Kyri (Warm, Clear, Radiant)
**Style:** Outreach Reya + Silo (`0.0%` prose negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Living (`Room: checkable` -- Ring 1 deterministic simulation storm harness)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Modules](../README.md) -> [Fusion](../fusion/README.md) ->
[Libraries](../../libraries/README.md) ->
[Lexicon (`Storm`)](../../LEXICON.md)

---

## 1. Why We Test the House Before Winter Arrives

Anyone can build a cabin that looks lovely on a calm July afternoon. The real
test of timber, joinery, foundation, and hearth arrives when the wind shifts
north and winter rolls in across the valley.

In Grain, a **storm** is our distributed-systems concept of a **red**: every
real-world failure mode that visits networked computers once they leave the
workbench. Instead of hoping the roof holds on a cold night, **`Winterstorm`**
(`modules/winterstorm/`, CLI: `grain-ww winterstorm --fuzz <seed> <ops>`)
brings every storm we can imagine right onto our deterministic test bench --
reproducible bit-for-bit from a single `64`-bit seed so every crack we discover
stays sealed forever.

---

## 2. The Seven Storm Types We Weather Deterministically

Every `Winterstorm` run drives our living systems (`Blaze`, `Amphora`,
`Comlink`, `Pond`, `Skate/Dive`, `Kresfa`, `Brushstroke`, and `Libraries`)
through bounded, seed-reproducible weather regimes:

| Storm Type | Distributed Failure Mode Simulated | Structural Invariant Held |
|---|---|---|
| **Blizzard** | Heavy message bursts, 10x traffic spikes, & queue saturation | Bounded GCRA admission, civic fairness floor (`>= 50%`), & full zero-queue drain |
| **Ice Storm** | Sudden process freezes, stalled disks, & `SIGKILL` crashes | Atomic WAL commits, crash-safe replay, & zero orphaned locks or partial writes |
| **Power Brownout** | Mid-write power loss & RAM-only Blazepod cold resets | Byte-exact Merkle archive recovery & Amber/Amphora snapshot parity |
| **Gale-Force Packet Loss** | Dropped, duplicated, reordered, & truncated UDP/USB-C frames | Idempotent replay, monotonic sequence nonces, & zero silent state drift |
| **Split-Brain Whiteout** | Asymmetric network partitions across our `375` Mycelium peers | Single-leader fencing tokens, quorum confirmation, & zero double-spends |
| **Bitrot Hail** | Flipped bytes in storage blocks, receipts, or signatures | Immediate SHA3-256 & Ed25519/WOTS+ refusal with explicit named error |
| **Clock-Skew Squall** | Forward/backward wall-clock jumps & jittered timers | Pure monotonic logical clocks & deterministic timeout ordering |

---

## 3. Running `Winterstorm` on Your Own Bench

```sh
# Run the standing per-movement 2,048-op deterministic storm suite:
./tools/.build/grain-ww winterstorm --fuzz 2296 2048

# Run the live 200k-op hyperscale storm benchmark & metal gate:
./tools/.build/grain-ww service whack100k --selftest
./tools/.build/grain-ww service whack100kgate --selftest

# Confirm the full Ring-1 Winterstorm witness suite:
./languages/rishi/bin/rishi run tools/winterstorm/winterstorm_witness.rish
```

Every storm run emits a deterministic `64`-bit digest (`WINTERSTORM_OK seed=...
ops=... faults=... holes=5 dig=...`). Passing the same seed twice always
produces the exact same storm sequence and the exact same digest, turning rare
production weather into a fast, repeatable single-line regression test.

---

## 4. Living Components in `modules/winterstorm/` (`14` Programs, Ring 1)

- **[`winterstorm.rye`](winterstorm.rye):** Core `Xoshiro256**` deterministic
  storm fuzzer & CLI engine (`grain-ww winterstorm`).
- **[`library_property_fuzzer.rye`](library_property_fuzzer.rye),
  [`orbit_dst_orchestrator.rye`](orbit_dst_orchestrator.rye), &
  [`risala_dimeroll_fuzzer.rye`](risala_dimeroll_fuzzer.rye):** Multi-shelf
  library property fuzzer, 10-child parallel storm orchestrator, & Dimeroll
  economic fuzzer.
- **Eight Pure Clear-Written `.glow` Mirror-Rye Twins (`rye/`):**
  [`hyperscale_throughput_meter.glow`](hyperscale_throughput_meter.glow),
  [`fault_injection_schedule.glow`](fault_injection_schedule.glow),
  [`zero_copy_mem_ceiling.glow`](zero_copy_mem_ceiling.glow),
  [`backpressure_burst_guard.glow`](backpressure_burst_guard.glow),
  [`merkle_replay_verifier.glow`](merkle_replay_verifier.glow),
  [`tail_latency_hist_bucket.glow`](tail_latency_hist_bucket.glow),
  [`civic_fairness_scheduler.glow`](civic_fairness_scheduler.glow), &
  [`whack_100k_hyperscale_soak.glow`](whack_100k_hyperscale_soak.glow).
- **[`whack_100k_bench_live.rye`](whack_100k_bench_live.rye) &
  [`whack_100k_gate.rye`](whack_100k_gate.rye):** Live `200k`-op bare-metal
  storm benchmark and unified Ring-1 gate.

---

## 5. Gratitude

With deep, lasting gratitude to **TigerBeetle** and **Joran Dirk Greef**
([`gratitude/TIGER_STYLE.md`](../../gratitude/TIGER_STYLE.md)) for showing the
world how deterministic simulation testing builds financial and civic systems
that weather the fiercest storms calmly, cleanly, and with zero surprises.

*Return home: [Tree Root (`README.md`)](../../README.md) &middot; [Modules (`modules/README.md`)](../README.md) &middot; [Lexicon (`LEXICON.md`)](../../LEXICON.md).*
