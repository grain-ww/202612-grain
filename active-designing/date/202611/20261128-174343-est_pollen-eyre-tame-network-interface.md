# Pollen -- Grain's TAME Network Interface (Eyre-Inspired)

**Language:** EN
**Stamp:** `20261128.174343` (EST)
**Voice:** Kyri (Radiant)
**Status:** `Room: checkable`
**Companion reads:**
[`context/RADIANT_STYLE.md`](../../../context/RADIANT_STYLE.md),
[`modules/pond/README.md`](../../../modules/pond/README.md),
[`modules/pollen/pollen_core.rye`](../../../modules/pollen/pollen_core.rye)

---

## 1. The Eyre Lineage and the Pollen Door

Urbit's Eyre vane serves as the single chokepoint where the hermetic
Arvo kernel touches the outside web. Every HTTP request and response
passes through one auditable door. Pollen carries this exact role for
Grain: **every outbound fetch, search, and response flows through
Pollen's explicit Pond capability fence**, content-addressed via Blaze
SHA3-256 so the audit trail stays complete.

The elder Eyre insight: a system that owns its own state earns the
right to be careful about which outside bytes it admits. Pollen
honors that insight and adds three Grain-native strengths:

- **Most-private-first (GrapheneOS principle):** Pollen fetches are
  ephemeral by default. A search result exists only during processing
  unless the caller explicitly persists it via Blaze. Accumulation
  requires a conscious opt-in upward through the four-tier privacy
  hierarchy: ephemeral, private-persisted, selectively-disclosed,
  publicly-visible.
- **Customs at receipt:** Every inbound response passes through
  `pond/customs.rye`'s place/hold/refuse gate before reaching
  application code. Oversized responses, unknown content types, and
  unexpected payloads each receive a named refusal.
- **TAME bounds on everything:** URLs, response bodies, concurrent
  connections, retry counts, and timeout durations all carry explicit
  finite capacities. The outside web's unboundedness halts at
  Pollen's door.

---

## 2. Three-Module Architecture

Pollen decomposes into three bounded modules, each with a single
responsibility:

### 2a. `pollen_fetch.rye` -- Bounded Outbound HTTP

The fetch module handles GET and POST requests against an explicit
URL allowlist. Every response body is capped at `max_response_bytes`
(65,536 by default), SHA3-hashed into Blaze before the caller
reads a single byte.

- **Allowlist model:** A `FetchPolicy` record names which URL
  prefixes may be contacted. Unknown hosts receive a named refusal
  (`HostRefused`). The allowlist starts with the sources Pollen
  already tracks (GitHub API, web search endpoints).
- **Ephemeral by default:** The raw response bytes live in a
  caller-supplied buffer and vanish when the buffer goes out of
  scope. Persistence requires an explicit `persist_to_blaze` call
  that moves the content-addressed blob into the Blaze store.
- **Bounded retries:** At most `max_retries` (3) attempts per
  request, with explicit backoff durations. A request that exhausts
  retries returns a named error, logged via Blaze receipt.

### 2b. `pollen_search.rye` -- Structured Search Queries

The search module wraps `pollen_fetch` with structured query
semantics: query in, bounded result set out, each result
content-addressed.

- **Result set capacity:** At most `max_results` (32) per query.
  Results beyond the capacity are acknowledged in the receipt count
  and gracefully omitted.
- **Source adapters:** GitHub Issues API, GitHub Contributors API,
  and a generic web-search adapter each parse their response format
  into a uniform `SearchHit` record (title, URL, snippet, score).
- **Talent discovery adapter:** Alongside bounty discovery, the
  search module supports talent queries: GitHub users whose
  contributions match skill patterns, ranked by relevance. This is
  the bridge to the Pulp recruiting board.

### 2c. `pollen_respond.rye` -- Outbound Submissions

The respond module handles write operations to the outside world:
PR comments, issue responses, outreach messages, and bounty claims.

- **Pond enclosure check:** Every outbound submission passes through
  `pond/enclosure_policy.rye` before dispatch. The enclosure names
  which write operations are permitted and which are held for a
  human word.
- **Kumara signature:** Every outbound message carries a Kumara
  signature over its canonical form, so the sender's identity is
  provable and the message is tamper-evident.
- **Draft-then-send lifecycle:** A submission starts as a Pollen
  draft (already in `pollen_core.rye`), advances to `reviewed`,
  then `dispatched`. The dispatch step is the only moment bytes
  leave Grain's boundary.

---

## 3. Pollen-Pulp Composition (Talent Recruiting Surface)

Pollen and Pulp compose naturally because **bounty discovery and
talent discovery are the same fold**: both are "valuable things
found outside, tracked inside, funded through WOOD."

### 3a. The Shared Lifecycle Fold

| Stage | Bounty | Talent |
|---|---|---|
| Discovered | Work found in the outside world | Contributor found through search |
| Evaluating | Scope and reward assessed | Skills and fit assessed |
| Outreach | Claim drafted via `pollen_respond` | Introduction drafted via `pollen_respond` |
| Engaged | Work in progress | Conversation active |
| Contracted | Deliverable accepted | Funded contributor |
| Completed | WOOD paid via Dimeroll | WOOD flows through ecological vision |

### 3b. Pulp Board Integration

The Pulp living board already tracks projects as prepend-to-front
entries. The talent recruiting surface adds a `DiscoveredTalent`
entry type alongside the existing `DiscoveredBounty`:

- **Same Blaze audit:** Every talent discovery and outreach message
  generates a content-addressed receipt.
- **Same Dimeroll conservation:** Funding flows through WOOD with
  `sum(nets) == 0`, visible receipts, labeled sponsorship.
- **Same the fund governance:** The 405-seat Council oversees funding
  decisions at the `324/405` constitutional threshold for ecological
  vision commitments.

### 3c. The Ecological Vision Bridge

the fund funds contractors whose work advances the ecological vision:
TAME infrastructure, open-source contributions, cooperative
tooling, and civic technology. Pollen discovers the talent, Pulp
tracks the relationship, Dimeroll moves the WOOD, and Council
governs the allocation. Each step generates a Blaze-auditable
receipt with visible economics.

---

## 4. Composition with Existing Modules

| Module | Pollen's Relationship |
|---|---|
| **Pond** | Pollen operates inside Pond's enclosure. Every fetch, search, and response honors the enclosure policy. |
| **Comlink** | Comlink handles Grain-to-Grain communication (TAME on both sides). Pollen handles Grain-to-outside (TAME on Grain's side only). They share Pond's capability fence. |
| **Blaze** | Every Pollen operation generates a SHA3-256 content-addressed receipt. The audit trail is complete. |
| **Kumara** | Outbound submissions carry Kumara signatures. Inbound responses are verified against expected content types. |
| **Conifer** | Conifer (the input module) may receive outside data that Pollen fetched. Pollen hands bytes to Conifer through Pond customs. |
| **Dimeroll** | Revenue from completed bounties and contractor payments flow through Dimeroll-conserved WOOD. |

---

## 5. Single-Stranding Compression Opportunity

The `DiscoveredBounty` and `DiscoveredTalent` lifecycle patterns
share identical structure: discovery, evaluation, outreach, engagement,
completion, and Blaze audit. A `PollenDiscovery(comptime Kind)` generic
compresses both into one parameterized type, with `Kind` selecting
the domain-specific fields (reward amount for bounties, skill tags for
talent). This is the natural sameness macro for external discovery.

---

## 6. Implementation Sequence

1. `pollen_fetch.rye` -- the bounded HTTP door (selftest with
   deterministic mock responses, paired welcome and refusal witnesses)
2. `pollen_search.rye` -- structured queries over `pollen_fetch`
   (GitHub adapter, talent adapter, bounded result sets)
3. `pollen_respond.rye` -- outbound submissions through Pond
   enclosure and Kumara signature
4. `DiscoveredTalent` in `pollen_core.rye` -- the talent lifecycle
   alongside the existing bounty lifecycle
5. Pulp board integration -- talent entries on the living board
