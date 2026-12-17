# Hard Zero Public-Seed Link Wall & Ring 0..4 Metal Engines

**Language:** EN
**Stamp:** `20261214.012030` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` prose negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Living (`Room: checkable` -- verified on Oregon metal)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) -> [Glow Rune Atlas](../api/runes/README.md) ->
[`yonder-ww/`](../../yonder-ww/README.md) ->
[`active-pulp-ww/`](../../active-pulp-ww/README.md)

---

## 1. Hard Zero Public-Seed Link Wall (`ceiling = 0`)

Every markdown link projected into the public `ww` seed resolves to a real,
checked-in public file. `bion ww_seed_link_parity` runs `fusion_sow` to
materialize the exact public tree, then scans every markdown page across root
doors, [`docs-geode/`](../README.md), [`LEXICON.md`](../../LEXICON.md),
[`yonder-ww/`](../../yonder-ww/README.md), and
[`active-pulp-ww/`](../../active-pulp-ww/README.md):

- **Zero broken links locked permanently:** After closing all `33` legacy
  cross-shelf edges across `docs-geode/`, `LEXICON.md`, and `yonder-ww/open/`,
  `ww_seed_link_parity` holds `ceiling = 0` over `4,893+` verified edges.
- **Root conciseness & clean shelves:** Root `.claude/` retired into the
  Husk-generated package at
  [`yonder-ww/models/claude/dot-claude/`](../../yonder-ww/models/claude/dot-claude/README.md)
  (`20/20` synced files verified by `bion model_rules_sync`), root
  `active-husk/` retired cleanly into `active-pulp/`, and
  [Kakoune](../../gratitude/kakoune.md),
  [Clojure (`Simple Made Easy`)](../../gratitude/SimpleMadeEasy.md), and
  [Datomic (`Hammock-Driven Development`)](../../gratitude/HammockDrivenDev.md)
  stand credited in [Clean-Room Gratitude](../../gratitude/README.md).
- **Glow Rune Atlas cross-links:** Every engine specification connects directly
  to live Glow runes in [`docs-geode/api/runes/`](../api/runes/README.md),
  including Sheaf [`/~`](../api/runes/fassig.md), bind
  [`/=`](../api/runes/fastis.md), slice [`/$`](../api/runes/fasbuc.md),
  bounded loop [`|-`](../api/runes/barhep.md), gate
  [`|=`](../api/runes/bartis.md), cell pair [`:+`](../api/runes/collus.md),
  tagged union [`$%`](../api/runes/buccen.md), gate call
  [`%-`](../api/runes/cenhep.md), and branch
  [`?:`](../api/runes/wutcol.md).

## 2. Eleven Zero-Libc Comlink-Named Metal Engines (`#601..#611`)

Every module below compiles with zero `-lc` and zero heap allocation, follows
[Comlink Tendency](../api/comlink-tendency.md) and
[Stamp and Name](../api/stamp-and-name.md), exercises real Linux kernel
syscalls or cryptographic primitives, proves `10+` named refusals, and writes
byte-identical atomic Ed25519 `.kyri` receipts (`cmp -s` across x2 runs):

| Bion | Module | Ring | Core Kernel / Protocol Invariants | Warm |
|---|---|---|---|---|
| `#601` | `modules/vantage/conifer_selection_engine.rye` | Ring 4 | Kakoune `object -> verb` multi-cursor algebra (`%`/`s`/`S`/`y`/`d`/`c`/`p`/`u`) | `149 ms` |
| `#602` | `modules/caravan/pipe_ring_relay.rye` | Ring 1 | Real Linux `pipe2` + `tee(2)` + `splice(2)` + `epoll` 32 KiB zero-copy relay | `151 ms` |
| `#603` | `modules/loop/eventfd_barrier_pool.rye` | Ring 3 | Real 4-fork `eventfd(EFD_SEMAPHORE)` + `pipe2` + `epoll` 2-phase barrier | `151 ms` |
| `#604` | `modules/market/batch_clearing_auction.rye` | Ring 4 | Six-token Linengrow uniform-price pro-rata batch auction (`sum(nets) == 0`) | `146 ms` |
| `#605` | `modules/comlink/token_bucket_tcp_shaper.rye` | Ring 2 | 2-proc loopback `TCP_NODELAY` + `epoll` + `CLOCK_MONOTONIC` rate shaper | `202 ms` |
| `#606` | `modules/amphora/double_buffered_superblock.rye` | Ring 2 | Real `open`/`pwrite`/`pread`/`fsync` A/B 4 KiB NVMe superblock + heal | `181 ms` |
| `#607` | `modules/crypto/threshold_multisig_quorum.rye` | Ring 1 | Dual-tier `3-of-5` + `4-of-5` Ed25519 quorum, Epoch 1 -> 2, `secureZero` | `311 ms` |
| `#608` | `modules/tally/slab_freelist_garden.rye` | Ring 0 | 64-slot `64 B` `O(1)` freelist, 32-bit ABA handles, 64-bit canary guards | `149 ms` |
| `#609` | `modules/sundial/sliding_window_rate_ledger.rye` | Ring 4 | 16-bucket sliding window + 32-bin P50/P95/P99 under live `CLOCK_MONOTONIC` | `148 ms` |
| `#610` | `modules/fusion/orbit_spindle_attestor.rye` | Ring 1 | Live `fork`+`execve`+`waitpid` attestor over `#601..#609` + 16-leaf Merkle | `968 ms` |
| `#611` | `modules/vantage/conifer_command_router.rye` | Ring 4 | Conifer `:` command parser (`:e`,`:b`,`:w`,`:q`,`:wq`,`:grep`,`:fmt`,`:set`) | `144 ms` |

## 3. Multi-Ring Composite Merkle Attestation (`Bion #610`)

`modules/fusion/orbit_spindle_attestor.rye` binds all five architectural rings
into one reproducible cryptographic witness while keeping zero ring climbs
(`ring_census` = `0` climbs across `35` seated rooms):

1. **Real OS isolation:** For each of the `9` sibling engines (`#601..#609`),
   the Ring-1 attestor forks and executes `--demo` followed by `--verify`
   (`18` child processes per run, `36` child runs across x2 parity).
2. **Domain-separated Merkle root:** Every child `.kyri` receipt hashes under
   `SHA3-256("osa-leaf-v1|" || name || "|" || bytes)` into a padded 16-leaf
   binary Merkle tree (`4` levels), sealing composite root
   `cef6b9581c2235be...` with `9/9` verified inclusion proofs.
3. **Byte-identical composite receipt:** Independent runs into separate work
   directories emit identical Ed25519-signed composite receipts (`cmp -s`),
   while `10` internal faults plus `5` live metal/tamper faults refuse by name.

## 4. Conifer Self-Hosting Editor Core (`#601` & `#611`)

Together, `conifer_selection_engine.rye` (`#601`) and
`conifer_command_router.rye` (`#611`) anchor Grain's self-hosted Kakoune-style
editor (`con`) directly over Caravan and Tally:

- **Selection algebra (`#601`):** Multi-cursor `object -> verb` selections with
  deterministic undo/redo, register yank/paste, and bounded cursor invariants.
- **Command prompt & tab router (`#611`):** Bounded 16-buffer table routing
  `:e`/`:edit`, `:b`/`:buffer`, `:bn`, `:bp`, `:bd`, `:bd!`, `:w`/`:write`,
  `:q`/`:quit`, `:q!`, `:wq`, `:grep`, `:fmt`, and `:set` (`tabstop`,
  `wrap_cols`, `readonly`) with dirty-buffer (`UnsavedBuffers`) and read-only
  (`ReadOnlyBuffer`) safety guards.

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) -> [Glow Rune Atlas](../api/runes/README.md) ->
[`yonder-ww/`](../../yonder-ww/README.md) ->
[`active-pulp-ww/`](../../active-pulp-ww/README.md)
