# Treap / Sorted-Map and Bounded Ring Buffer -- External Research

**Language:** EN
**Stamp:** `20261128.185916` (EST)
**Voice:** Kyri (Gauge + Radiant)
**Silo:** Clean-room external research -- zero copied code, zero
imported implementation. Grain's own modules are authored fresh from
first-principles understanding.
**Sources:** CMU 15-210 treap notes, UMD CMSC 420, Baeldung CS,
Wikipedia (Treap), Haskell `treap` package docs, USACO Guide,
Seidel & Aragon 1989 (origin paper).

---

## 1. Treap (Tree + Heap)

A treap is a randomized binary search tree invented by Raimund Seidel
and Cecilia Aragon in 1989. Each node carries two values:

- A **key** that satisfies BST ordering (left < node < right)
- A **priority** (random) that satisfies max-heap ordering (parent >= children)

Once priorities are assigned, the tree shape is fully determined --
no separate rebalancing rules are needed. Random priorities make
degenerate shapes exponentially unlikely.

### 1a. Complexity (Expected)

| Operation | Expected | Worst Case |
|---|---|---|
| Search | O(log n) | O(n) |
| Insert | O(log n) | O(n) |
| Delete | O(log n) | O(n) |
| Split | O(log n) | O(n) |
| Merge | O(log n) | O(n) |
| Union | O(m log(n/m)) | -- |

The expected bounds hold when priorities are drawn from a range much
larger than n (at least n-squared is sufficient).

### 1b. Core Operations

**Insert:** Insert as in a plain BST by key, assign a random priority,
then rotate upward while the max-heap property is violated. Each
rotation is constant time.

**Delete:** Find the node by key, rotate it downward (always rotating
with the higher-priority child) until it becomes a leaf, then remove.

**Split(k):** Divide the treap into two treaps: one with all keys < k
and one with all keys >= k. This is the foundation for set operations.

**Merge(L, R):** Given two treaps where all keys in L < all keys in R,
combine them by comparing root priorities and recursing on the
appropriate subtree.

### 1c. Implicit Treap Variant

An implicit treap replaces explicit keys with implicit indices
derived from subtree sizes. This gives an array-like interface with
logarithmic split, merge, take, drop, and rotate -- useful for
sequence operations.

### 1d. Persistence via Path Copying

A persistent treap returns a new root on every update, sharing all
unchanged nodes with the previous version. Only O(log n) nodes are
cloned per operation (the root-to-leaf path). Unbounded version
history grows memory without limit -- bounding requires explicit
node recycling or version-count limits.

### 1e. Grain Relevance (Canopy)

For Grain's Canopy module, the key design choices are:

- **Bounded node arena** (Tally-style `u32`-indexed, stated capacity)
- **Deterministic priorities** from content hashes (SHA3-based) rather
  than runtime randomness, so the treap shape is reproducible across
  peers for the same dataset
- **No unbounded persistence** -- Canopy maintains at most one live
  version; old nodes return to the free list
- **Split and merge** as the primary composition operations, enabling
  efficient range queries and ordered iteration

---

## 2. Bounded Ring Buffer (FIFO Queue)

A ring buffer is a fixed-size circular array with head and tail
pointers. When the tail wraps past the end, it continues at index 0.

### 2a. Properties

- Constant-time enqueue and dequeue
- Bounded memory (capacity is fixed at creation)
- Natural fit for streaming data, audio capture, network packets
- Lap tags (a generation counter that increments on each wrap) prevent
  stale reads by construction

### 2b. Existing Grain Precedent

Grain already uses bounded ring buffers in:

- `earpiece_core.rye` (now proposed as `soundnotice/`): PCM audio
  ring with `max_samples = 4096` and `secureZero` wipe
- `mikrophone/`: Audio capture ring in Resonance

### 2c. Grain Relevance (Chipring)

For Grain's Chipring module, the key design choices are:

- **Generic bounded ring** parameterized by element type and capacity
- **Lap-tagged slots** (generation counter per wrap) to detect stale
  reads, following the earpiece precedent
- **Assembly and disassembly** -- chips can be freely composed into
  longer sequences (concatenation of ring contents) and decomposed
  back into bounded segments
- **Cryptographic wipe** (`secureZero`) as an optional trait for
  rings carrying sensitive data (audio, keys, nonces)
- **Streaming interface** -- producer/consumer with explicit
  backpressure (ring full returns a named error, never overwrites)

---

## 3. Data Structure Taxonomy for Grain

| Module | Structure | Access Pattern | Existing? |
|---|---|---|---|
| **Tablecloth** | Relational table + KV | SQL queries, joins, aggregation | Yes |
| **Amphora** | Sealed content-addressed vessels | Blob store, immutable payloads | Yes |
| **Blaze** | DAG / content-addressed facts | Hash-linked append-only chains | Yes |
| **Canopy** | Treap / sorted-map | Range queries, ordered iteration, merge | Proposed |
| **Chipring** | Bounded ring / FIFO queue | Streaming, buffers, ephemeral capture | Proposed |

Each module represents one canonical data shape with its own
invariants, witnesses, and TAME bounds. Cross-structure linking
(a Tablecloth row referencing a Blaze digest referencing an Amphora
vessel) is the natural composition pattern.
