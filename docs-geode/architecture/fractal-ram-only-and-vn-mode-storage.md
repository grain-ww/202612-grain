# Fractal RAM-Only and VN-Mode Storage (Ring-0 Tally)

**Language:** EN
**Stamp:** `20261206.151630` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight)
**Style:** `0.0%` prose negation (`radiant_zero_neg_check`), pure 7-bit ASCII,
`<= 80` columns, public-seed-safe
**Status:** Living (`Room: checkable` -- ALL `4/4` Fractal Storage layers
proven live on Oregon metal by Ring-0 Bions `#462..#464` and live
`grain-ww storage` CLI!)

**Navigation:** [docs-geode Home](../README.md) |
[Tally Ring-0 Room](../../modules/tally/README.md) |
[Conservation Equations](conservation-equations.md) |
[TAME & Civic Ring Audit](tame-and-civic-ring-audit.md) |
[Bions Tutorial `011`](../tutorials/011-bions-on-metal-registry-laps-and-confirmations.md)

---

## 1. Why Fractal Down Four More Layers

A bounded Ring-0 Tally `Region` ([`region.rye`](../../modules/tally/region.rye))
gives every module a fixed, zero-heap garden. Yet interactive tools, Conifer
buffers, SkiSlope waves, and Dimeroll ledgers need two distinct storage moods
out of the very same memory layout:

1. **RAM-Only Mode (`ram_only`)** for ephemeral bursts, live editor views, and
   scratch computation at cache-line speed (**`80 ns/op`, `12.42M ops/s`** on
   Oregon metal) keeping zero WAL serialization overhead.
2. **VN-Mode (`vn_durable`, Virtual-Nonvolatile)** for crash-proof civic state
   with SHA3-256 hash-chained WAL frames and atomic A/B ping-pong superblocks
   (**`3.55 us/op`, `282k ops/s`**, **`173k frames/s`** cold replay).

Fractalizing one contiguous `1 MiB` Tally `Region` into four power-of-two tiers
gives both modes identical `O(1)` allocation, identical `FractalHandle`
addressing, and instant live **`RAM-Only <-> VN-Mode`** promotion and demotion
keeping every open handle valid.

---

## 2. The Four-Tier Fractal Hierarchy & Dual-Mode Lifecycle

```mermaid
flowchart TD
    G["Tier 3: Garden (1 MiB = 1,048,576 B)<br/>16 Stripes, u16 garden_avail + u32 gens[16384]"]
    S["Tier 2: Stripe (64 KiB)<br/>16 Pages, u16 stripe_avail + stripe_sealed + epoch"]
    P["Tier 1: Page (4 KiB)<br/>64 Cells, u64 page_occ bitset"]
    C["Tier 0: Cell (64 B cache line)<br/>8B key + 2B len + 2B flags + 4B FNV-1a tag + 48B payload"]

    G --> S --> P --> C

    RAM["RAM-Only Mode (ram_only)<br/>80 ns/op | 12.42M ops/s | 1 MiB footprint"]
    VN["VN-Mode Durable (vn_durable)<br/>3.55 us/op | 282k ops/s | +384 KiB SHA3 WAL"]
    SB["Atomic A/B Superblocks (seq % 2)<br/>Survives single-SB power-cut fault"]
    REC["Cold Crash Recovery (recover_into)<br/>173k frames/s | RAM == VN == Replay SHA3"]

    C --> RAM
    RAM -- "promote_to_vn() (zero handle rewrite)" --> VN
    VN -- "demote_to_ram() (seals clean checkpoint)" --> RAM
    VN --> SB --> REC
```

| Tier | Name | Exact Size | Children | Bitset / Guard |
|---|---|---|---|---|
| Tier 0 | **Cell** | `64 B` (1 cache line) | `48 B` payload + `16 B` header | `u32` FNV-1a integrity tag |
| Tier 1 | **Page** | `4 KiB` (`4,096 B`) | `64` Cells | `u64` `page_occ` (`@ctz`) |
| Tier 2 | **Stripe** | `64 KiB` (`65,536 B`) | `16` Pages (`1,024` Cells) | `u16` `stripe_avail` + seal |
| Tier 3 | **Garden** | `1 MiB` (`1,048,576 B`) | `16` Stripes (`16,384` Cells) | `u16` `garden_avail` + `gens` |

Every `alloc_put` resolves an open slot in **three hardware `@ctz`
instructions** (`garden_avail` -> `stripe_avail[s]` -> `~page_occ[gpage]`),
keeping allocation strictly `O(1)` across all `16,384` cache-aligned cells.

---

## 3. TAME Order: Safety First, Performance Second, Experience Third

### Safety First (Zero Heap, Zero ABA, Zero Silent Corruption)

- **ABA & Use-After-Free Protection:** Each `FractalHandle` pairs `(slot: u16,
  gen: u32)`. Calling `free(h)` zeroizes all `64` cell bytes and advances
  `gens[slot]`, so stale handles refuse by name (`StaleGeneration`).
- **Per-Cell Integrity Tags:** Every zero-copy `read_view(h)` recomputes the
  `32`-bit FNV-1a tag over `(slot, gen, key, len, payload)` and refuses single-
  bit flips by name (`ChecksumMismatch`).
- **Read-Only Stripe Epochs:** `seal_stripe(s)` locks a `64 KiB` stripe into an
  immutable snapshot (`ReadOnlyEpoch` on mutation) while advancing its epoch.
- **SHA3-256 Hash-Chained WAL (`96 B/frame`):** Every VN-Mode mutation appends
  a `96 B` frame whose `20 B` SHA3-256 chain tag commits `(prev_tip || body)`,
  refusing torn tails (`TornFrame`), tampered bytes (`CorruptWalFrame`), and
  sequence gaps (`OutOfOrderLsn`).
- **Atomic Ping-Pong A/B Superblocks:** Checkpoints alternate `sb[seq & 1]`,
  each sealed by a `32 B` SHA3-256 `self_digest`. Single-superblock power-cut
  corruption recovers from its healthy twin; dual corruption refuses by name
  (`SuperblockCorrupt`).

### Performance Second (Measured Live on Oregon Metal)

Measured by Ring-0 Bion `#464`
([`fractal_storage_bench.rye`](../../modules/tally/fractal_storage_bench.rye),
`1,000` paired cycles = `4,968` ops + `2,968` SHA3 WAL frames, zero `-lc`):

| Workload | Footprint | Elapsed | Latency | Throughput | Parity Proof |
|---|---|---|---|---|---|
| **RAM-Only** | `1,048,576 B` (`1 MiB`) | `399.9 us` | **`80 ns/op`** | **`12,424,503 ops/s`** | `sha3=6ffa2b3ed5aae015` |
| **VN-Mode** | `1 MiB` + `384 KiB` WAL + `2` SB | `17.62 ms` | **`3,546 ns/op`** | **`282,003 ops/s`** | `sha3=6ffa2b3ed5aae015` |
| **Cold Replay** | Fresh `1 MiB` `RamFractalGarden` | `17.14 ms` | **`5,776 ns/fr`** | **`173,114 frames/s`** | `RAM == VN == Replay` |

### Experience Third (One Handle, One CLI, Zero Friction)

Stewards work through one umbrella CLI (`grain-ww storage`, wired in
[`grain_ww_cli.rye`](../../languages/rishi/grain_ww_cli.rye), `92` commands):

```sh
./tools/.build/grain-ww storage help        # command map
./tools/.build/grain-ww storage ram         # Bion #462 RAM-Only selftest
./tools/.build/grain-ww storage vn          # Bion #463 VN-Mode WAL selftest
./tools/.build/grain-ww storage bench 1000  # Bion #464 live paired report
```

Live gardens start ephemeral in `ram_only`, call `promote_to_vn()` the moment a
session warrants durability (logging all live cells & sealed stripes while
keeping every `FractalHandle` intact), and call `demote_to_ram()` to seal a
clean A/B checkpoint before returning to `80 ns/op` ephemeral bursts.

---

## 4. Ring-0 Implementation & Witness Map (`modules/tally` `20/20 = 100%`)

| Layer | Ring-0 Source | Registered Bion | Warm Time | Proves |
|---|---|---|---|---|
| `1/4` | [`ram_fractal_store.rye`](../../modules/tally/ram_fractal_store.rye) | `#462` [`ram_fractal_store_witness.rish`](../../tools/aurora-tally/ram_fractal_store_witness.rish) | `188 ms` | 4-tier `O(1)` bitset, zero-copy reads, `50k` bench, `8+3` refusals |
| `2/4` | [`vn_fractal_wal.rye`](../../modules/tally/vn_fractal_wal.rye) | `#463` [`vn_fractal_wal_witness.rish`](../../tools/aurora-tally/vn_fractal_wal_witness.rish) | `129 ms` | `RAM<->VN`, `3,600` SHA3 WAL frames, A/B SB, `7+3` refusals |
| `3/4` | [`fractal_storage_bench.rye`](../../modules/tally/fractal_storage_bench.rye) | `#464` [`fractal_storage_bench_witness.rish`](../../tools/aurora-tally/fractal_storage_bench_witness.rish) | `413 ms` | Paired RAM vs VN bench, replay parity, all `5` CLI doors |
| `4/4` | This Teacher Geode guide | `link_census` + `radiant_zero_neg_check` | `< 1 s` | `0` broken links, `0.0%` negation, pure 7-bit ASCII |

---

*May every cache line hold its guard, every superblock keep its twin, and every
garden glide cleanly from eighty-nanosecond RAM to crash-proof VN-Mode stone.*
