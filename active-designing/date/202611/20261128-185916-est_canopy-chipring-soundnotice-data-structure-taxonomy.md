# Canopy, Chipring, and Soundnotice -- Data Structure Taxonomy

**Language:** EN
**Stamp:** `20261128.185916` (EST)
**Voice:** Kyri (Gauge + Radiant)
**Status:** Living design (`Room: checkable` for TAME bounds and
structure properties; `Room: vision` for cross-module linking patterns)
**External research:**
[`../../external-research/20261128-185916-est_treap-sorted-map-and-ring-buffer-structures.md`](../../external-research/20261128-185916-est_treap-sorted-map-and-ring-buffer-structures.md)

---

## 1. The Five Canonical Data Shapes of Grain

Grain's storage modules each represent one fundamental data structure.
Every piece of data in the system flows through one or more of these
shapes, and cross-shape references (a Tablecloth row pointing to a
Blaze digest pointing to an Amphora vessel) are the natural
composition pattern.

| Module | Shape | Metaphor | Strength |
|---|---|---|---|
| **Tablecloth** | Relational table + KV | A tablecloth laid with rows and columns | Structured queries, SQL, joins, aggregation, conservation proofs |
| **Amphora** | Sealed content-addressed vessel | A sealed clay jar carrying cargo | Immutable blob storage, large payloads, tamper-evident |
| **Blaze** | DAG of content-addressed facts | A chain of fire-branded receipts | Append-only history, Merkle verification, weave chains |
| **Canopy** | Treap / sorted-map | A tree canopy where branches find balance | Range queries, ordered iteration, merge-friendly set operations |
| **Chipring** | Bounded ring / FIFO queue | A ring of woodchips freely assembled | Streaming, buffers, ephemeral capture, backpressure |

### 1a. Why Five and Only Five

Each shape has a distinct invariant class:

- **Tablecloth:** `sum(nets) == 0` (conservation), referential integrity
- **Amphora:** Content address matches payload hash (tamper-evidence)
- **Blaze:** Each fact's hash chains to its predecessor (append-only)
- **Canopy:** BST ordering on keys AND heap ordering on priorities
- **Chipring:** `write_pos < capacity` AND lap tag monotonicity

Adding a sixth shape requires demonstrating an invariant class that
none of the five already covers. This is the TAME discipline applied
to data structures: bounded, named, and witnessed.

---

## 2. Canopy -- Treap / Sorted-Map Module

**Location:** `modules/canopy/`
**Core file:** `canopy_core.rye`

### 2a. Design Principles

- Bounded node arena: `u32`-indexed, explicit `max_nodes` capacity
  (default 4096, configurable per instance)
- Deterministic priorities from SHA3-256 of the key, so treap shape
  is reproducible across peers for identical datasets
- Split and merge as primary composition operations
- Zero unbounded persistence: one live version, old nodes recycled
  to free list
- Range queries: `range(lo, hi)` returns ordered iterator
- Ordered iteration: in-order traversal yields keys in sorted order

### 2b. TAME Bounds

| Bound | Value | Rationale |
|---|---|---|
| `max_nodes` | 4096 (default) | Bounded arena, Tally-style |
| `max_key_len` | 256 bytes | Key storage per node |
| `max_value_len` | 512 bytes | Value storage per node |
| `max_depth` | 64 | Safety cap on traversal depth |

### 2c. API Surface (Proposed)

```
pub fn init(capacity: u32) -> Canopy
pub fn insert(key, value) -> !void
pub fn remove(key) -> ?Value
pub fn get(key) -> ?*const Value
pub fn range(lo, hi) -> RangeIterator
pub fn split(key) -> (Canopy, Canopy)
pub fn merge(other: *Canopy) -> !void
pub fn count() -> u32
```

### 2d. Witnesses

- Welcome: insert + get, range query, split + merge, ordered iteration
- Refusal: insert beyond capacity, key too long, value too long,
  depth exceeded

---

## 3. Chipring -- Bounded Ring / FIFO Queue Module

**Location:** `modules/chipring/`
**Core file:** `chipring_core.rye`

### 3a. Design Principles

- Generic bounded ring parameterized by element type and capacity
- Lap-tagged slots: generation counter increments on each wrap,
  detecting stale reads by construction
- Assembly: concatenate ring contents into a linear sequence
- Disassembly: slice a linear sequence back into bounded ring segments
- Optional `secureZero` wipe for sensitive data (audio, keys)
- Explicit backpressure: ring-full returns `error.RingFull`, never
  silently overwrites

### 3b. TAME Bounds

| Bound | Value | Rationale |
|---|---|---|
| `max_capacity` | 65536 | Maximum ring size in elements |
| `max_element_bytes` | 4096 | Per-element size limit |
| `max_lap` | 2^32 - 1 | Lap counter before mandatory reset |

### 3c. API Surface (Proposed)

```
pub fn init(comptime T: type, capacity: u32) -> Chipring(T)
pub fn push(item: T) -> !void       // error.RingFull
pub fn pop() -> ?T
pub fn peek() -> ?*const T
pub fn assemble(out: []T) -> u32    // copy contents to linear
pub fn disassemble(in: []const T) -> !void  // fill ring from linear
pub fn wipe() -> void               // secureZero all slots
pub fn len() -> u32
pub fn lap() -> u32
```

### 3d. Witnesses

- Welcome: push + pop, lap wrap, assemble/disassemble round-trip, wipe
- Refusal: push when full, pop when empty, element too large

---

## 4. Soundnotice -- Civic Voice Capture (Earpiece Molt)

**Location:** `modules/resonance/soundnotice/` (from `earpiece/`)
**Core file:** `soundnotice_core.rye`

### 4a. Why Rename

"Earpiece" describes the listening end of a conversation, but the
module's defining feature is the civic *notice* requirement: the
bystander lamp that tells everyone in the room that sound is being
captured. "Soundnotice" names both what it captures (sound) and the
mechanism that makes capture ethical (notice to all present).

### 4b. Molt Plan (Mitra Accrete-Never-Break)

1. Create `modules/resonance/soundnotice/soundnotice_core.rye`
   beside `earpiece/earpiece_core.rye`
2. Prove feature parity on metal (all 4 witnesses pass)
3. Log `earpiece/` in `mitra-shed/shed-prep.md`
4. Sweep living docs: Water rule, READMEs, context docs
5. Remove `earpiece/` on door word

### 4c. Chipring Composition

Once Chipring exists, Soundnotice's internal PCM ring becomes
a `Chipring(i16)` with `capacity = 4096` and `wipe()` calling
`secureZero`. This is the natural compression: Soundnotice owns the
civic gates (hardware shutter, bystander lamp, two-party consent),
Chipring owns the bounded ring mechanics.

---

## 5. Pollen Search Result Storage (Cross-Structure Linking)

When Pollen discovers an Oregon organization via web search, the
result simultaneously inhabits multiple shapes:

| Shape | What It Stores | Example |
|---|---|---|
| **Tablecloth** | Structured fields | name=SiFive, state=Oregon, sector=RISC-V |
| **Amphora** | Sealed web snapshot | HTML of their careers page |
| **Blaze** | Discovery receipt | Timestamped, content-addressed fact |
| **Canopy** | Sorted index | Key=name, ordered for range queries |

The **state -> category** hierarchy maps naturally to Tablecloth
columns with Canopy-indexed sorted access:

```
Country: US
  State: Oregon
    Category: technology | nonprofit | cooperative | agriculture
      Entity: { name, city, sector, relevance, blaze_digest }
```

Canopy provides the range-query layer that Tablecloth's hash-based
KV lookup does not: "all Oregon entities sorted by name" or "all
entities in sectors between 'agriculture' and 'technology'."
