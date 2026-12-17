# Amphora Post-Quantum Merkle Storage & Blazepod Dual-Mode (`Geode #173/173`)

**Language:** EN
**Stamp:** `20261215.091345` (EST -- Quest `27` / Orbit `135` / Cardinal Sky `2,023`, Geode `#173/173`)
**Voice:** Teacher Reya / Kyri (Radiant Twilight)
**Style:** Teacher at the Door (pure 7-bit ASCII, affirmative Radiant prose, clickable myofascia)
**Status:** Living (`Room: checkable` -- verified live on Linux metal & `581/581` sub-`0.500 s/bion` cold seed)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Operator Geode](../README.md) ->
[Glow Rune Atlas](../api/runes/README.md) ->
[Public Dev Journal](../../active-development-ww/README.md) ->
[Orbit 135 Board](../../active-pulp-ww/projects/amphora-post-quantum-merkle-and-blazepod-dual-mode.md) ->
[Geode #172 Conifer & 375](conifer-vortex-skislope-and-375-civic-profit.md)

---

## 1. Post-Quantum Storage & Dual-Profile Blazepod Proven On Metal

Orbit `135` (`2,011..2,025`) advances **Quest `27`** inside Ring-2
[`modules/amphora/`](../../modules/amphora/README.md), uniting
[`modules/crypto/`](../../modules/crypto/README.md) and
[`modules/tally/`](../../modules/tally/README.md) into byte-exact pure
`.glow` + Mirror-Rye storage contracts proven on bare metal:

1. **Twin A/B Superblocks & WOTS+ Merkle Sync (`#947..#948`):** Locks
   adjacent monotonic A/B generations (`delta == 1`, `4,096`-B sector
   alignment, `0` torn writes, SHA3-256 checksum + FUA barrier) paired with
   hash-based SHA3-256 WOTS+ Merkle delta replication (`suite=3`, `1..256`
   chunk batch, `0` unverified roots, Merkle depth `1..32`, `0` drift).
2. **Blazepod RAM-Only & VN-Mode Dual-Profile Storage (`#949..#950`):**
   Guarantees volatile zero-disk RAM-only gardens (`64..8,192` MiB, `0` swap,
   `0` disk writes, `mlockall`, strict zeroize-on-exit, `0` persist leak)
   alongside persistent VN-mode fractal compaction (`1..6` fractal tiers,
   `<= 16,384` MiB RAM cache, `4,096`-B page granularity, `0` leak, `0`
   fragmentation drift).
3. **Content-Addressed MVCC Snapshots & Crash-Safe WAL (`#951..#952`):**
   Enforces lock-free SHA3 content-addressed MVCC isolation (`gc <= ep`, `0`
   dirty reads, `0` phantom writes, `1..1,024` concurrent readers) and
   idempotent crash-recovery WAL replay (`ls >= 1`, `0` lost commits, exact
   SHA3 frame checksum parity, `0` partial tail applies, `fsync` barrier).
4. **Whackatool DST, 12,288-Op Soak, & Zero-`-lc` Metal Gate (`#953..#956`):**
   Fuzzes all `6` invariants across `4,096` ops + `1,280` faults with `0`
   drift, unites all `7` hearts in a `10`-import `12,288`-op soak (`24,576`-op
   twin replay gate), and verifies `5` real pure-ASCII docs directly from disk.

Orbit `135` crossed **six historic milestones**:

- **HISTORIC `950+` Bions (`956` Bions, `#950` at Cancer `2,014`!)**
- **DOUBLE HISTORIC `1,130+` Confirmations (`1,132`) & `230 / 230` Byte-Exact
  Mirror-Rye Twins (`#954` at Scorpio `2,018`!)**
- **HISTORIC `2,170+` Confirmed Live Programs (`2,177 / 2,177` = `100.00%`)**
  across **`36 / 36` rooms** with **`0` unrun**
- **HISTORIC `150 / 150` Live Zero-`-lc` `grain-ww service` Kernel Doors**
  (`amphorapq` `#149`, `amphoragate` `#150`!)
- **BACK-TO-BACK SUB-`0.500 s/bion` RECORD: `581 / 581` Isolated Cold-Seed
  Bootstrap on Zig `0.17.1`** (`288.72 s` = **`0.497 s/bion`** across `8`
  parallel lanes!)
- **Prepended Orbits `136..137` Foundation:** Queued
  [Revived `Amber` Cold Archive, `Blaze` Dharma Filesystem, & USB-C Comlink Filetypes](../../active-pulp-ww/projects/amber-cold-archive-blaze-dharma-fs-and-usbc-comlink.md)
  directly behind Orbit `135`!

---

## 2. All Ten Orbit `135` Bions (`#947..#956`)

| Bion | Movement | Mirror-Rye | Bare-Metal Role (`modules/amphora/`) |
|---|---|---|---|
| `#947` | Aries `2,011` | `#223` | [`amphora_ab_superblock_guard.glow`](../../modules/amphora/amphora_ab_superblock_guard.glow): Twin A/B NVMe superblocks (`delta == 1`, `4,096`-B sector, `0` torn writes, SHA3 + FUA flush) |
| `#948` | Taurus `2,012` | `#224` | [`amphora_wots_merkle_sync_guard.glow`](../../modules/amphora/amphora_wots_merkle_sync_guard.glow): PQ SHA3-256 WOTS+ Merkle delta sync (`suite=3`, `1..256` batch, `0` unverified roots, `0` drift) |
| `#949` | Gemini `2,013` | **`#225`** | [`blazepod_ram_only_ephemeral_guard.glow`](../../modules/amphora/blazepod_ram_only_ephemeral_guard.glow) (**HISTORIC `2,170` LIVE!**): Zero-disk RAM-only Blazepod (`0` swap, `0` disk writes, `mlockall`, scrub-on-exit) |
| **`#950`** | **Cancer `2,014`** | `#226` | [`blazepod_vn_mode_fractal_guard.glow`](../../modules/amphora/blazepod_vn_mode_fractal_guard.glow) (**HISTORIC `950` BIONS!!**): Persistent VN-mode fractal compaction (`1..6` tiers, `<= 16,384` MiB, `0` leak, `0` drift) |
| `#951` | Leo `2,015` | `#227` | [`amphora_mvcc_snapshot_guard.glow`](../../modules/amphora/amphora_mvcc_snapshot_guard.glow): Lock-free SHA3 content-addressed MVCC isolation (`gc <= ep`, `0` dirty reads, `0` phantom writes) |
| `#952` | Virgo `2,016` | `#228` | [`amphora_wal_crash_recovery_guard.glow`](../../modules/amphora/amphora_wal_crash_recovery_guard.glow): Idempotent crash-safe WAL replay (`ls >= 1`, `0` lost commits, exact SHA3 frame parity, `fsync`) |
| `#953` | Libra `2,017` | `#229` | [`whack_amphora_pq_storage_dst.glow`](../../modules/amphora/whack_amphora_pq_storage_dst.glow): Whackatool DST across all `6` PQ storage & Blazepod invariants (`4,096` ops, `1,280` faults, `0` drift) |
| **`#954`** | **Scorpio `2,018`** | **`#230`** | [`amphora_pq_merkle_soak.glow`](../../modules/amphora/amphora_pq_merkle_soak.glow) (**DOUBLE HISTORIC `1,130` CONF & `230/230`!**): `10`-import `12,288`-op soak uniting all `7` Orbit `135` hearts |
| `#955` | Sagittarius `2,019` | -- | [`amphora_pq_merkle_live.rye`](../../modules/amphora/amphora_pq_merkle_live.rye): Live zero-`-lc` verifier reading `5` pure-ASCII docs on disk + driving all `7` Orbit `135` hearts + `3` refusals |
| `#956` | Capricorn `2,020` | -- | [`amphora_pq_merkle_gate.rye`](../../modules/amphora/amphora_pq_merkle_gate.rye): Unified Orbit `135` Metal Gate (`24,576` deterministic replay ops + live `5`-file verifier + Ed25519 receipt) |

---

## 3. Run Amphora PQ Merkle & Blazepod Dual-Mode On Real Metal

```sh
./tools/.build/grain-ww service amphorapq --selftest
./tools/.build/grain-ww service amphoragate --selftest
./languages/rishi/bin/rishi run tools/amphora/amphora_pq_merkle_soak_witness.rish
./languages/rishi/bin/rishi run tools/glow/glow_rye_mirror_parity_witness.rish
./languages/rishi/bin/rishi run tools/fusion/cold_seed_bootstrap_witness.rish
```

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Operator Geode](../README.md) ->
[Glow Rune Atlas](../api/runes/README.md) ->
[Geode #172 Conifer & 375](conifer-vortex-skislope-and-375-civic-profit.md) ->
[Orbit 135 Board](../../active-pulp-ww/projects/amphora-post-quantum-merkle-and-blazepod-dual-mode.md) ->
[Next Orbits 136..137 Amber & Blaze](../../active-pulp-ww/projects/amber-cold-archive-blaze-dharma-fs-and-usbc-comlink.md)
