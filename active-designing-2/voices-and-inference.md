# Bounded Inference Voices, Lantern Contracts, and Ledger Statements

**Language:** EN
**Stamp:** `20261206.003552` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`Room: checkable` -- `modules/flare/lattice/`,
`modules/flare/lantern/`, `modules/skislope/flare_corpus_adapter.rye`,
`modules/pond/apps/graph_query.rye`, `modules/pond/apps/artifact_query.rye`,
`modules/pond/apps/corpus_query.rye`, `modules/pond/apps/ledger_query.rye`,
`modules/pond/apps/inference_query.rye`, and
`modules/pond/apps/voices_inference_375_soak.rye` stand tracked on metal;
`bion voices_inference_375`, `bion skislope`, `bion skislope_375_soak`,
`bion linengrow_375_dimeroll_soak`, and `bion vortex_375_constellation`
prove bounded Lantern routing, `0.0%` negation voice envelopes, Flare corpus
adaptation, and arrival-independent conserved ledger folds live on Oregon metal)
**Shelf:** voices and inference

---

## What It Is

A **Voice** in Grain is a bounded, honest reading layer over verified state.
Whether answering a corpus question through **Flare** (`lattice` + `lantern`),
querying a content-addressed **Blaze** graph, or rendering a per-account
**Mycelium** statement, every voice obeys one foundational law: it reads
strictly a lawful, folded state and refuses unknown operations or unverified
inputs ahead of inventing an answer.

This living page perpetuates all three `voices and inference` design studies
from `active-designing/` (`20260710-133500`, `20260813-053843`, and
`20260813-091851`), closing the entire `voices and inference` shelf (`3/3`
rows perpetuated, `0` open).

---

## 1. Local Inference Stack (`20260710-133500`)

The local inference spine separates computation into narrow, inspectable
components:

1. **Lattice (`modules/flare/lattice/`):** Bounded `f32` matrix kernels with
   explicit shape assertions at every boundary.
2. **Lantern (`modules/flare/lantern/`):** Allow-listed request/response
   contracts with explicit completion-length caps and deterministic fixture
   replays.
3. **Flare & SkiSlope corpus adapter (`flare_corpus_adapter.rye`):**
   Catalogs `.rye` and `.rish` corpus chunks into content-addressed SHA3-256
   Fusion trees verified under `bion skislope`.
4. **Thin assist surface:** Composes corpus lookup, Lantern responses, and
   Skate rendering while keeping each layer small and testable in isolation.

---

## 2. The Ledger Voice (`20260813-053843`)

A civic ledger is read thousands of times for every epoch it writes. The
**Ledger Voice** (`modules/pond/apps/ledger_query.rye`) joins the Pond query
family (`graph_query.rye`, `artifact_query.rye`, `corpus_query.rye`,
`inference_query.rye`) under the same Lantern discipline:

- **Fold before reading:** The voice folds signed Mycelium facts first; only a
  lawful fold yields readable supply state, blocking corrupt histories at the
  door.
- **Honest local floor:** A peer queries its own verified fold locally,
  refusing unknown operations by name rather than synthesizing guesses.

---

## 3. Arrival-Independent Account Statements (`20260813-091851`)

The **Statement** voice projects a resolved ledger onto one account key so any
steward can ask plain account questions and verify every figure:

- **Reconciled position:** Reports spendable `balance`, open outbound
  `reserved` holds, cumulative lawful `received` inflow, and bounded pledge
  lines carrying explicit counterparty, amount, and state (`open`, `posted`,
  `voided`, or `lapsed`).
- **Exact conservation:** An account's reported `reserved` equals the exact sum
  of its open outbound pledges, and across all accounts `sum(balance +
  reserved) == total_supply` (`drift == 0`, proven across `375` peers in
  `bion skislope_375_soak`, `bion linengrow_375_dimeroll_soak`, and
  `bion vortex_375_constellation`).
- **Order independence:** Because the underlying fold is permutation-invariant,
  identical fact sets yield byte-identical statements regardless of arrival
  order.

---

## 4. Standing Witnesses on Oregon Metal

- `tools/pond/voices_inference_375_witness.rish`
  (`bion voices_inference_375`)
- `tools/skislope/skislope_witness.rish` (`bion skislope`, Flare corpus)
- `tools/skislope/skislope_375_soak_witness.rish` (`bion skislope_375_soak`)
- `tools/market/linengrow_375_dimeroll_soak_witness.rish` (`375`-peer books)
- `tools/vortex/vortex_375_constellation_witness.rish` (tri-engine seal)

---

*May every voice speak strictly what the verified fold holds, and may every
statement reconcile to the last grain.*
