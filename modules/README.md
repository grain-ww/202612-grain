# Modules -- Runtime Faculties, Enclaves, Storage, Studio, Market, & Civic Apps

**Language:** EN
**Stamp:** `20261205.121009` (EST)
**Voice:** Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- unified faculty ring; each faculty
co-locates pure `.glow` gates/shapes in `glow/` beside thin `.rye` metal)
**Front Doors:** [`../README.md`](../README.md) |
[`../LEXICON.md`](../LEXICON.md) | [`../MAP.md`](../MAP.md) |
[`GEMINI.md`](GEMINI.md)

---

## Faculty Ring Overview

| Ring | Module Paths | Responsibility |
|---|---|---|
| **Spine -- Six Languages** | [`../languages/`](../languages/README.md) (`brix/`, `glow/`, `husk/`, `kyri/`, `rishi/`, `rye/`) | The bounded six-language foundation seated beneath Ring 0 |
| **Ring 0 -- Boot & Memory** | [`aurora/`](aurora/README.md), [`tally/`](tally/), [`../terrarium/src/`](../terrarium/README.md) | Bare-metal RISC-V hart-0 `Glasswall` boot (`gate-riscv-hart-boot.glow`), bounded static garden memory (`gate-tally-arena-bump.glow`), and Ring-0 `terrarium/src/` stages |
| **Ring 1 -- Isolation, Crypto, & Gates** | [`caravan/`](caravan/) (`custody/`), [`pond/`](pond/README.md) (`puddle/`), [`crypto/`](crypto/), [`fusion/`](fusion/), [`winterstorm/`](winterstorm/README.md), [`tidyup/`](tidyup/README.md), [`chipring/`](chipring/chipring_core.rye) | Ephemeral TTL custody + `secureZero`, `Pond` zero-egress sanctuary (`pond_sanctuary_airlock.rye`) + roaming UDP `Puddle`, SHA3/Ed25519, `Fusion` incremental seed/preflight/`palisade` gates + Gemini 4 prompt-cache governance, `Winterstorm` TigerBeetle-inspired deterministic storm simulation fuzzer, `Tidyup` Marie Kondo & TAME Hoon-inspired Glow style linter/converter/ratchet, and `Chipring` bounded FIFO ring with lap tags and backpressure |
| **Ring 2 -- Identity & Wire** | [`kumara/`](kumara/README.md), [`comlink/`](comlink/README.md) (`parcel/`), [`amphora/`](amphora/README.md), [`synonym/`](synonym/synonym_macro.rye) | Sovereign keys, `405` Council & `Constel` mesh (`<= 3` hops), sealed vessels, and `Synonym` bijections |
| **Ring 3 -- Weaves, Tables, & AI** | [`blaze/`](blaze/src/main.rye), [`tablecloth/`](tablecloth/README.md), [`canopy/`](canopy/canopy_core.rye), [`flare/`](flare/README.md) (`lattice/`, `husk/`, `lantern/`), [`harness/`](harness/), [`loop/`](loop/README.md), [`skislope/`](skislope/README.md), [`vortex/`](vortex/README.md) | Append-only SHA3 weaves, SQL+FK+KV snapshots + tracker-free `Gleaner`, `Canopy` treap sorted-map (bounded garden, deterministic priorities, range queries), `[15..9375]` `Husk` stacks + hybrid object recall, bounded local AI faculties, the `Loop` fold over parallel lanes, `SkiSlope` Calfive descent into Fusion cache, Blaze weave, checked Pulp multithread waves, and Mycelium 6-token quorum consensus, and `Vortex` `375`-watershed ecological civic hydrology + conserved `WOOD`/`DAR`/`NALA` social-profit dividends |
| **Ring 4 -- Surfaces, Studio, Market, & Apps** | [`vantage/`](vantage/terminal/README.md), [`pond/apps/`](pond/README.md), [`brushstroke/`](brushstroke/README.md) (`skate/`), [`resonance/`](resonance/README.md) (`soundnotice/`), [`market/`](market/README.md), [`pollen/`](pollen/pollen_core.rye), [`sundial/`](sundial/sundial.rye), [`apps/`](apps/README.md), [`../terrarium/`](../terrarium/README.md), root bridges in `modules/` | Unified `Vantage` Desktop/Carry/Terminal UI, `pond/apps/` shells, `Brushstroke / Skate` Canvas & Almanac, `Resonance` 48 kHz DAW + `Soundnotice` + `WOOD`, `Pollen`, `Myofascia` + Calfive wheel, thin `terrarium/` host glass, and citizen apps |

The census [`fusion/ring_census.rye`](fusion/ring_census.rye) holds these
seats in [`fusion/ring_census.kyri`](fusion/ring_census.kyri) (answering all
five rooms from
[the seat question](../active-development/date/20261203/20261203-053435-est_the-seat-question-five-rooms-for-your-word.md)
on the steward's word of `20261203`: R1 four, R2 split, R3 spine, R4 beside,
R5 four) and counts the tracked links that climb from a lower ring to a higher
one, each pair under a ceiling that only falls (`0` climbing, `0` loose).

---

*May every faculty stand lean on metal, link cleanly to the Lexicon, and serve
human craft in plain daylight.*
