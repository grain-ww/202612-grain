# TAME Core, *Spec-ulation*, and Civic Style Audit -- Ring 0, Terrarium, Parcel, Dimeroll, and Linengrow

**Language:** EN
**Stamp:** `20261205.194800` (EST)
**Voice:** Kyri / Reya
**Style:** Civic, Gauge, & Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- verified on Oregon metal across `291`
bions & `467` proofs; refreshed at the fund 870 behind walk-back nib `f5cba78a`)
**Compass Rota Bearings:** [`../../context/TAME_CORE.md`](../../context/TAME_CORE.md),
[`../../context/TAME_GUIDANCE.md`](../../context/TAME_GUIDANCE.md),
[`../../active-designing-2/tame-guidance.md`](../../active-designing-2/tame-guidance.md),
[`../../context/CIVIC_STYLE.md`](../../context/CIVIC_STYLE.md),
[`../../gratitude/Spec_ulation.md`](../../gratitude/Spec_ulation.md),
[`../../context/specs/rye-versioning-style.md`](../../context/specs/rye-versioning-style.md)

---

## 1. Ring 0, `terrarium/`, `dimeroll/`, and `linengrow/` -- TAME Metal Audit

Guided by the unified five-layer TAME Document Stack, auditing Grain's
freestanding RISC-V, ledger, and stewardship modules closed every original
finding on Oregon metal:

| Room | Live Measured Posture on Metal (`20261205`) |
|---|---|
| **`terrarium/src/`** (`45/45` live) | Every single one of `45/45` `.rye` files wakes live on RISC-V QEMU across `41` stage bions (including all `10/10` Dimeroll stages & 4-file Ring-0 integration suite); `modules/fusion/fail_word_census.kyri` seals **`44/44` holds, `0` lacks, `0` bare** on `sifive_test` `0x0001_3333` (exit `1`). |
| **Ring 0 -- `modules/aurora/`** | All `10` stages wake at 32-bit and 64-bit (`20/20` QEMU wakes) under `bion aurora_stage_hub` with production-active `0x0001_3333` fail-stop, `<= 80` cols, and `0` ring climbs. |
| **Ring 0 -- `modules/tally/region.rye`** | Single-source bounded bump region (`u32` cursor, `divide` pointer-adjacency proof, paired `// invariant:` checks in `remaining()`); `bion tally_originals_leg` GREEN. |
| **Market -- `modules/market/dimeroll/`** | Double-entry conservation (`sum(nets) == 0`, `cash == equity_booked + retained`), explicit `entries.len <= max_entries` ceiling, and all `10/10` bare-metal Dimeroll stages live on QEMU. |
| **Apps -- `modules/apps/linengrow/`** | Fixed-width Edwards25519 + SHA3-256 tier mudra (`disclosure_core.rye`) with `>= 2` `// invariant:` checks; `72` legacy waymark files archived cleanly to `yonder/linengrow-waymarks/`. |
| **Ring & Code Hygiene** | **`0` ring climbs** across all `34` seated rooms (`bion ring_census`), `16` rooms walled at `80` cols (`bion gate_table`), `65/72` code rooms pure 7-bit ASCII (`bion code_ascii_census`), and all `291` bions timed in `tools/witness/seconds.kyri` (`bion witness_seconds`). |

---

## 2. Why `Comlink Parcel` Follows *Spec-ulation* and Chronological Pins

Auditing [`../../modules/comlink/parcel/`](../../modules/comlink/parcel/README.md)
against Rich Hickey's *Spec-ulation*
([`../../gratitude/Spec_ulation.md`](../../gratitude/Spec_ulation.md)) and
[`../../context/specs/rye-versioning-style.md`](../../context/specs/rye-versioning-style.md)
confirms three enduring rules:

1. **Explicit Coordinates Over Floating Negotiation:** Callers pin exact
   `(epoch_name, chrono_stamp, sha3_nib)` coordinates in `.brix` rather than
   resolving mutable version ranges.
2. **Enduring Epoch Names (`202612-grain`):** Change splits cleanly into
   **growth** (*providing more, requiring less*) and **new enduring names**
   when an incompatible shape opens, keeping earlier callers whole beside newer
   ones.
3. **Mechanical Accretion Proof:** `verify_speculation_accretion` in
   `parcel_core.rye` mechanically refuses any later stamp under the same name
   that drops an export (`BrokenPromiseRemovedExport`), adds a `Pond`
   capability requirement (`BrokenPromiseAddedRequirement`), or expands its
   `FrameBudget` (`BrokenPromiseBudgetGrew`).

---

## 3. Civic Style Alignment Review

Evaluating Grain's public-facing modules against
[`../../context/CIVIC_STYLE.md`](../../context/CIVIC_STYLE.md) (*1. Steel-Man
Every Serious Viewpoint*, *2. Separate Mechanism From Value Choice*, *3. Plain
Public Accountability*):

- **Ledger & Economics (`modules/market/dimeroll/`):** Double-entry
  conservation (`sum(nets) == 0`) stands as a neutral mathematical mechanism;
  communities declare allocation formulas openly in `.brix` / `.kyri` tables,
  serving both institutional auditors and cooperative reciprocity ledgers.
- **Artist Stewardship & Vegan Design (`modules/apps/linengrow/`):** Privacy-
  preserving fixed-tier Edwards25519 mudras protect every citizen's financial
  dignity while our vegan and *Ahimsa* cultural ethic stands stated warmly in
  plain sight.
- **Biocyclic Ecology & Hardware Longevity (`blazepod/`, `Tally`):** Explicit
  RAM ceilings, bounded loops, and additive accretion keep ten-year-old
  hardware responsive, stated honestly in measurable milliseconds, watts, and
  bytes.
- **Public Deliberation (`modules/apps/colloquium/`):** Competing civic
  proposals resolve over shared, inspectable `Dimeroll` and `Sundial` facts.
- **Sovereign Privacy & TAME Network Door (`modules/pond/`, `modules/pollen/`,
  `modules/fusion/fusion_sow.rye`):** `Pond` grants zero ambient authority,
  `Pollen` funnels every outbound fetch/search/response through bounded queues
  and `EnclosureVerdict` (`place` / `hold` / `refuse`) with `24` paired
  witnesses, and `fusion_sow.rye` mechanically proves every public seed release
  is free of personal keys and private values.
