# Market, Loom, and Pollen -- Exchange and External Operations

**Language:** EN
**Stamp:** `20261201.154447` (EST)
**Voice:** Kyri (Teacher + Gauge)
**Style:** Radiant -- warm, clear, 0% prose negation
**Status:** Living (`Room: checkable`)
**Companion reads:**
[`../../modules/market/README.md`](../../modules/market/README.md),
[`../../modules/market/loom/README.md`](../../modules/market/loom/README.md),
[`../../modules/pollen/pollen_core.rye`](../../modules/pollen/pollen_core.rye)

---

## 1. The Market Family

The `modules/market/` directory holds four sub-faculties that together
handle all economic activity in Grain:

| Sub-Faculty | Role | Key Invariant |
|---|---|---|
| **[`dimeroll/`](../../modules/market/dimeroll/)** | Double-entry ledger (`pending` -> `post` / `void`) | `sum(nets) == 0` -- every credit matches a debit |
| **[`settlement/`](../../modules/market/settlement/)** | Signed settlement receipts and clearing verification | Receipts are content-addressed and tamper-evident |
| **[`mandi/`](../../modules/market/mandi/README.md)** | Vessel market floor -- signed Amphora vessel listings | `vessel-listing-v1` binds vessel + price under Kumara |
| **[`loom/`](../../modules/market/loom/README.md)** | Weave-sharing exchange -- naming, sharing, mirroring, selling | `weave-settle-v1` binds listing receipt + payment |

Dimeroll is the conservation engine. Settlement proves the receipts.
Mandi prices and lists vessels. Loom names and shares weaves.
Together they form a complete, auditable marketplace with visible
economics and content-addressed receipts at every step.

---

## 2. Loom -- Where Weaves Reach the World

Loom is Grain's weave-sharing surface. Every signed weave that is
named, shared, mirrored, or sold passes through Loom. The name
evokes the tool where fabric is woven -- a natural pair with
Grain's "weave" vocabulary for content bundles.

### 2a. What Loom Provides

- **Name registry:** Signed name-facts resolve `person/weave` to
  content-addressed Blaze digests.
- **Sharing and mirroring:** Weaves travel over Comlink hosted
  (ports 38496/38497) and device wire (ports 15573/15574).
- **Exchange listing:** Weaves may be priced in NALA; receipt
  digests carry amounts without identities.
- **Settlement:** `weave-settle-v1` binds a listing receipt to a
  NALA/WOV payment under Kumara seed `0x69`.

### 2b. Loom and Elder Urbit's Loom

In elder Urbit, "loom" referred to Vere's memory-mapped noun heap
-- the 2 GiB region where the Nock subject lives in the C runtime.
That is a memory mechanism. Grain's Loom is a marketplace surface
where weaves reach the world. Grain's bounded memory lives in
[Tally](../../modules/tally/README.md), which provides explicit
`u32`-indexed memory gardens with stated capacities.

The two uses of the word share etymology (a loom is a frame on which
threads are woven) and differ in domain (memory layout versus content
distribution). This document and the Loom README name the distinction
so a reader from either tradition finds their footing.

---

## 3. Pollen -- Grain's TAME Network Interface (Eyre-Inspired)

Pollen is Grain's single auditable door to the outside web. Every
outbound fetch, search, and response flows through Pollen's explicit
Pond capability fence, content-addressed via Blaze SHA3-256 so the
audit trail stays complete.

The design is inspired by Urbit's Eyre vane, which serves as the
single chokepoint where the hermetic Arvo kernel touches the HTTP
web. Pollen honors that insight and adds three Grain-native
strengths:

### 3a. Three Pollen Modules

| Module | Responsibility | TAME Bounds |
|---|---|---|
| **`pollen_fetch.rye`** | Bounded outbound HTTP (GET/POST) with URL allowlist | URLs: 512 bytes, responses: 65,536 bytes, hosts: 16, retries: 3 |
| **`pollen_search.rye`** | Structured search queries with bounded result sets | Results: 32 per query, scores: 0--1000, skill tags: 8 per talent |
| **`pollen_respond.rye`** | Outbound submissions through Pond enclosure policy | Body: 4,096 bytes, pending: 32, dispatched: 256 |

### 3b. Privacy Model (Most-Private-First)

Pollen follows the GrapheneOS principle of most-private-first
defaults. Every response is ephemeral by default -- raw bytes live
in a caller-supplied buffer and vanish when the buffer goes out of
scope. Persistence requires an explicit opt-in through the four-tier
privacy hierarchy:

1. **Ephemeral** -- the default; bytes exist only during processing
2. **Private-persisted** -- caller explicitly moves content into Blaze
3. **Selectively-disclosed** -- shared with named peers via Comlink
4. **Publicly-visible** -- listed on Loom for anyone to find

### 3c. The Talent-Recruiting Fold

Pollen composes with Pulp as a talent-recruiting surface. Bounty
discovery and talent discovery share the same lifecycle fold:

| Stage | Bounty | Talent |
|---|---|---|
| Discovered | Work found outside | Contributor found through search |
| Evaluating | Scope and reward assessed | Skills and fit assessed |
| Outreach | Claim drafted via `pollen_respond` | Introduction drafted |
| Engaged | Work in progress | Conversation active |
| Contracted | Deliverable accepted | Funded contributor |
| Completed | WOOD paid via Dimeroll | WOOD flows via ecological vision |

---

## 4. How Market, Loom, and Pollen Compose

| Flow | Modules Involved |
|---|---|
| **Discover a bounty** | Pollen searches the outside web -> result persisted in Blaze |
| **Share a weave** | Loom names it, Comlink carries it, Blaze stores it |
| **Sell a weave** | Loom lists it on exchange, Dimeroll tracks the WOOD |
| **Settle a sale** | Loom binds receipt + payment, Settlement verifies, Dimeroll posts |
| **Recruit a contributor** | Pollen discovers talent, Pulp tracks the relationship, Dimeroll funds |
| **Submit a claim** | Pollen drafts the response, Pond checks enclosure, Kumara signs |

Every flow generates content-addressed Blaze receipts. Every flow
respects Pond's capability fences. Every flow conserves
`sum(nets) == 0` through Dimeroll. The audit trail is complete from
discovery to settlement.

---

## 5. Witnesses and Verification

The Market family carries a substantial witness suite:

- **Loom:** 10 Rishi witnesses covering name registry, weave view,
  write gate, sharing, exchange, device wire, settle, and settle view
- **Mandi:** Vessel listing, floor view, settle, settle view, and
  steward demo witnesses
- **Dimeroll:** Conservation and double-entry balance witnesses
- **Pollen:** `pollen_core` (6W + 4R), `pollen_fetch` (4W + 4R),
  `pollen_search` (4W + 4R), `pollen_respond` (4W + 4R)

Every welcome witness pairs with a refusal witness proving that bad
inputs, overflows, replays, and unauthorized capabilities fail
cleanly by name.

---

*May every weave find its loom, every receipt rest quiet about who
paid, and every outside byte pass through one auditable door.*
