# Market -- Balanced Double-Entry Accounting and Signed Vessel/Weave Exchange

**Language:** EN
**Stamp:** `20261202.140725` (EST)
**Voice:** Kyri
**Style:** Gauge at Door, Radiant warmth
**Status:** Living (`Room: checkable` -- unifies `dimeroll/`, `settlement/`, `mandi/`, and `loom/`)

---

## Sub-Faculties

- **[`dimeroll/`](dimeroll/)** -- TigerBeetle-inspired two-phase double-entry ledger (`pending` -> `post` / `void`) with invariant zero-sum balance checks (`dimeroll/glow/`).
- **[`settlement/`](settlement/)** -- Signed settlement receipts and clearing verification.
- **[`mandi/`](mandi/README.md)** -- *Mandi* harvest market floor for signed **Amphora** vessel listings (`vessel-listing-v1`).
- **[`loom/`](loom/)** -- Peer-to-peer **Blaze** weave exchange (`weave-settle-v1`).

## The WOOD Market On The Sky

[`dimeroll_market.rye`](dimeroll_market.rye) settles buy, sell, and gift offers for the points of the council sky in conserved WOOD (the sum of nets stays at zero), and [`dimeroll_market_e2e_witness.rye`](dimeroll_market_e2e_witness.rye) walks the whole flow from a star purchase to a gift invite. Both read the edge of the sky and the points of galaxy 3 from the geometry (`topology.rye`), so each runs in the seated sky and in a sky of five ranks: every point of the sky takes an offer, and the first point past it is refused by name (`InvalidPoint`). The bion [`sky_consumers_witness.rish`](../../tools/comlink/sky_consumers_witness.rish) runs both in the two skies and plants two faults, the edge carried by hand and a planet carried by hand.
