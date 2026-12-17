<p align="center">
  <img src="../../assets/whackatool/whackatool_logo.jpg" width="460" alt="WHACKATOOL -- matte silver-titanium Kaumodaki mace with linen handle wrap, golden grain inlay, and glowing Kaustubha gem pommel bonking evil crimson-faced hissing invasive weeds (Canada thistle, pigweed, bindweed, quackgrass, curly dock)" />
</p>

# `modules/whackatool/` -- Siloed Deterministic Simulation Fuzzing

**Language:** EN
**Stamp:** `20261214.093800` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Silo)
**Style:** Gauge + Radiant (`0.0%` prose negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Living (`Room: checkable` -- Ring 1 single-strand happy-zone fuzzer)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Modules](../README.md) -> [Fusion](../fusion/) ->
[Libraries](../../libraries/README.md) ->
[Public Project](../../active-pulp-ww/projects/gemini4-prompt-cache-and-whackatool-dst.md)

---

## 1. Siloed Active Designing: Bonk the Invasive Red, Guard the Living Grain

In Grain, **Siloed Active Designing**
([`context/SILO_TECHNIQUE.md`](../../context/SILO_TECHNIQUE.md)) pairs ecological
stewardship (inspired by Helen Atthowe's biocyclic vegan farming knowledge)
with deterministic simulation testing grown natively inside our six-language
TAME garden.

Healthy grain belongs on the handle of the craftsperson's tool -- protected,
honored, and nourished in rich living humus. The mischief popping out of our
garden board holes is the creeping **invasive weed "reds"** trying to choke the
crop: spiky **Canada thistle**, bristly **pigweed (amaranth)**, twining
**field bindweed**, creeping **quackgrass**, and wavy **curly dock** -- each
flashing a mischievous crimson frown and slithery serpent hiss as our matte
silver-titanium **Kaumodaki mace** (wrapped in thick natural linen, inlaid with
a healthy golden grain stalk, and crowned by a glowing **Kaustubha gem**)
bonks every planted fault before it spreads:

- **Torn disk writes & bitflips** mid-superblock flush (Canada thistle)
- **Clock jumps, bursts, & overload storms** across rate windows (pigweed)
- **ABA reuse, stale handles, & double-free storms** in slab gardens (bindweed)
- **Zero-sum drift & out-of-order bids** in clearing ledgers (quackgrass)
- **Prefix-churn & TTL-expiry traps** in Gemini 4 cache budgets (curly dock)

On every movement, **`whackatool`** spins a pure deterministic PRNG seed
(`u64`) and hunts every creeping red across `2,048` fault-injected steps.
Whenever a planted red or real regression pops out of a hole, **`whackatool`**
halts cleanly and hands you **one single `u64` seed** that replays the exact
same sequence byte-for-byte on any machine, forever:

```text
Seed (u64) -> Deterministic Fault Schedule -> Invariant Check -> Bit-Exact Replay
```

---

## 2. Single-Strand Sameness-Macro Happy-Zone Foundation

Rather than scattering ad-hoc test harnesses across dozens of rooms,
**`whackatool`** compresses simulation fuzzing into **one single-strand,
sameness-macro engine** that plugs cleanly into the entire nearby myofascia:

| Connected Room | Happy-Zone Integration |
|---|---|
| **[`modules/fusion/`](../fusion/)** | Shares zero-`-lc` TAME discipline, Ed25519 `.kyri` receipt format, and Gemini 4 `< 240 s` TTL cadence (`< 160 ms` per movement fuzz!) |
| **[`tools/witness/`](../../tools/witness/README.md)** | Registered bion (`tools/witness/registry.kyri`) pairing welcome `2,048`-op fuzzing with planted-fault detection (`WHACKATOOL_CAUGHT`) |
| **[`libraries/`](../../libraries/README.md)** | Connects civic-ecology humus, civil-engineering stormwater, Shastra sky bijections, & Glow runes directly into deterministic property checks |
| **[`languages/rishi/`](../../languages/rishi/README.md)** | Exposed directly at the front door via `grain-ww whack [--fuzz SEED OPS]` |
| **[`.gemini/rules/`](../../.gemini/rules/README.md)** | Synced through Husk (`context/templates/model-rules/SHARED_RULES.brix`) as a standing per-movement discipline across Gemini and all `yonder-ww/models/` companions |

---

## 3. Standing Per-Movement Fuzzing Practice

1. **Seed from the movement:** Run `whackatool` with a deterministic movement
   seed (`./tools/.build/grain-ww whack --fuzz <next_count> 2048`) on every
   Calfive movement.
2. **Prove both welcome and catch:** Verify `2,048` fault-injected steps hold
   `0` invariant violations AND verify a planted fault triggers
   `WHACKATOOL_CAUGHT seed=... step=...` deterministically.
3. **Keep it fast inside the 5-minute TTL:** Complete the entire per-movement
   fuzz + Ed25519 receipt check in `< 160 ms` so agent loops stay firmly inside
   Gemini 4's `0.05x` (`95%` off) prompt-cache window.

---

## 4. Gratitude to TigerBeetle & Biocyclic Vegan Ecology

This module stands with deep, warm gratitude to **Joran Dirk Greef** and the
entire **TigerBeetle** team for teaching the systems world TigerStyle bounds,
deterministic simulation testing (*VOPR*), and the quiet joy of reproducing
the rarest distributed red byte-for-byte from a single integer seed, alongside
gratitude to **Helen Atthowe** and the biocyclic vegan ecological farming
tradition for teaching patient soil stewardship. Read our full gratitude notes
in:

- [`gratitude/TIGER_STYLE.md`](../../gratitude/TIGER_STYLE.md)
- [`gratitude/ironbeetle/`](../../gratitude/ironbeetle/)
- [`gratitude/README.md`](../../gratitude/README.md)

---

## 5. Vegan Human Disclaimer (*Ahimsa* in the Garden)

*Friendly Silo-Technique Vegan Human Disclaimer: Zero actual moles, voles,
gophers, beetles, serpents, earthworms, living plants, or sentient neighbors
were harmed, whacked, booped, startled, or mildly inconvenienced in the making
or running of **`whackatool`**. Every scowling crimson-faced invasive weed on
our wooden arcade board is a purely simulated software regression ("red")
tamed gently in digital humus so our healthy golden grain stays free to grow!*

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Modules](../README.md) -> [Libraries](../../libraries/README.md) ->
[Docs Geode](../../docs-geode/README.md) ->
[Clean-Room Gratitude](../../gratitude/README.md)
