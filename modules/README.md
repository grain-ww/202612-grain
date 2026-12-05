# Modules -- Runtime Faculties, Enclaves, Storage, Studio, Market, & Civic Apps

**Language:** EN
**Stamp:** `20261201.154447` (EST)
**Voice:** Kyri / Reya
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
| **Ring 0 -- Boot & Memory** | [`aurora/`](aurora/README.md), [`tally/`](tally/) | Bare-metal RISC-V hart-0 `Glasswall` boot (`gate-riscv-hart-boot.glow`) and bounded static garden memory (`gate-tally-arena-bump.glow`) |
| **Ring 1 -- Isolation, Crypto, & Gates** | [`caravan/`](caravan/) (`custody/`), [`pond/`](pond/README.md) (`puddle/`), [`crypto/`](crypto/), [`fusion/`](fusion/), [`chipring/`](chipring/chipring_core.rye) | Ephemeral TTL custody + `secureZero`, `Pond` zero-egress sanctuary (`pond_sanctuary_airlock.rye`) + roaming UDP `Puddle`, SHA3/Ed25519, `Fusion` incremental seed/preflight/`palisade` gates, and `Chipring` bounded FIFO ring with lap tags and backpressure |
| **Ring 2 -- Identity, Wire, & UI** | [`kumara/`](kumara/README.md), [`comlink/`](comlink/README.md) (`vantage/`, `parcel/`), [`amphora/`](amphora/README.md), [`synonym/`](synonym/synonym_macro.rye) | Sovereign keys, `405` Council & `Constel` mesh (`<= 3` hops), unified `Vantage` Desktop/Carry UI + live canvas FFI (`vantage_canvas_bridge.rye`) and its planned [Terminal posture](vantage/terminal/README.md), sealed vessels, and `Synonym` bijections |
| **Ring 3 -- Weaves, Tables, & AI** | [`blaze/`](blaze/src/main.rye), [`tablecloth/`](tablecloth/README.md), [`canopy/`](canopy/canopy_core.rye), [`flare/`](flare/README.md) (`lattice/`, `husk/`, `lantern/`), [`harness/`](harness/), [`loop/`](loop/README.md) | Append-only SHA3 weaves, SQL+FK+KV snapshots + tracker-free `Gleaner`, `Canopy` treap sorted-map (bounded garden, deterministic priorities, range queries), `[15..9375]` `Husk` stacks + hybrid object recall, bounded local AI faculties, and the `Loop` fold that keeps seven laws over the facts of parallel lanes |
| **Ring 4 -- Canvas, Studio, Market, & Apps** | [`brushstroke/`](brushstroke/skate/README.md) (`skate/`), [`resonance/`](resonance/README.md) (`soundnotice/`), [`market/`](market/README.md), [`pollen/`](pollen/pollen_core.rye), [`sundial/`](sundial/sundial.rye), [`apps/`](apps/README.md) | `Brushstroke / Skate` Canopy Watershed Canvas & Twilight Almanac, `Resonance` 48 kHz studio DAW + `Soundnotice` civic voice capture (earpiece molt) + `WOOD` patronage ledger, `Pollen` TAME network interface (fetch/search/respond), `Myofascia` + Calfive wheel, and citizen apps |

The census [`fusion/ring_census.rye`](fusion/ring_census.rye) holds these
seats in [`fusion/ring_census.kyri`](fusion/ring_census.kyri) and counts the
tracked links that climb from a lower ring to a higher one, each pair under a
ceiling that only falls. Five places wait for the steward's word on their
seat:
[the seat question](../active-development/date/20261203/20261203-053435-est_the-seat-question-five-rooms-for-your-word.md).

---

*May every faculty stand lean on metal, link cleanly to the Lexicon, and serve
human craft in plain daylight.*
