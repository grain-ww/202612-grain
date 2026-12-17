<!-- 20261214.173200-est -- Geode #143/143: Tablecloth Skate Sharded Social Core -->

# Tablecloth Skate Sharded Social Core & Sovereign Kumara Identity

> Return home: [Grain Tree Root](../../README.md) | [Docs Geode Index](../README.md) | [Glow Self-Hosting Fixed Point (`#142`)](glow-self-hosting-stage2-fixedpoint.md) | [Main Plan (`section1-lila-glow-parity-and-tablecloth-skate.md`)](../../active-pulp-ww/projects/section1-lila-glow-parity-and-tablecloth-skate.md)

**Geode `#143 / 143`** documents the **Orbit 106** (`1,576..1,590`, Quest 22)
production foundation of **Skate** (`skate-ww.com`) built directly atop
**Tablecloth**, **Amphora**, **Kumara**, and self-hosted **`stage2_glowc`**!
Every social-graph desk below compiles from pure `.glow` via `stage2_glowc`
into zero-`-lc` static Linux ELFs in under one second cold, while the
underlying persistence bridge writes crash-safe SHA3-256 framed MVCC WAL logs
and content-addressed media blobs directly onto bare metal.

---

## 1. Architecture at a Glance

```text
  [ Sovereign Kumara Identity & Creator Bootstrap (.glow) ]
    modules/kumara/skate_identity.glow          (#666, Ed25519 + WOTS+, epoch rotation)
    modules/kumara/creator_graph_import.glow    (#667, signed upstream bootstrap + exit)
                              |
                              v
  [ Tablecloth Sharded Social Core (.glow, 64 consistent-hash shards) ]
    modules/tablecloth/social_schema.glow       (#662, 5 tables + 64-shard router)
    modules/tablecloth/accounts_follows.glow    (#663, zero-heap account & follow graph)
    modules/tablecloth/posts_replies.glow       (#664, posts, replies, SHA3 media, tombstones)
    modules/tablecloth/social_query.glow        (#668, cursor pagination & 64-shard planner)
    modules/tablecloth/tablecloth_social_soak.glow (#669, 7-module 4,096-op deterministic soak)
                              |
                              v
  [ Tablecloth <-> Amphora MVCC / WAL / CAS Persistence Bridge (.rye, zero -lc) ]
    modules/tablecloth/tablecloth_amphora_wal.rye (#665, TCW1 SHA3 WAL + fsync + MVCC + 3-proc MP)
                              |
                              v
  [ Unified Operations & Verification ]
    grain-ww service tableclothwal (#91) & socialschema (#92)  -->  92 / 92 doors GREEN
    cold_seed_bootstrap_witness.rish                           --> 295 / 295 cold flagships GREEN
```

---

## 2. Orbit 106 Bion Ledger (`#662 .. #669`)

All eight Orbit 106 bions stand registered in lockstep across
[`tools/witness/registry.kyri`](../../tools/witness/registry.kyri),
[`tools/witness/seconds.kyri`](../../tools/witness/seconds.kyri),
[`tools/witness_all.rish`](../../tools/witness_all.rish), and the
`295/295` isolated zero-vendor cold-seed pen
[`tools/fusion/cold_seed_bootstrap_witness.rish`](../../tools/fusion/cold_seed_bootstrap_witness.rish):

| Bion | Source Module | Confirmation Script | Language / Compiler | Cold Time | Verified Guarantee |
| :--- | :--- | :--- | :--- | :---: | :--- |
| **#662** | [`modules/tablecloth/social_schema.glow`](../../modules/tablecloth/social_schema.glow) | [`tablecloth_social_schema_witness.rish`](../../tools/tablecloth/tablecloth_social_schema_witness.rish) | Pure `.glow` (`stage2_glowc`) | `1 s` | `5` canonical Skate tables (`accounts`, `follows`, `posts`, `replies`, `media_refs`) + `64`-shard consistent-hash router + `grain-ww service socialschema` (`#92`) |
| **#663** | [`modules/tablecloth/accounts_follows.glow`](../../modules/tablecloth/accounts_follows.glow) | [`tablecloth_accounts_follows_witness.rish`](../../tools/tablecloth/tablecloth_accounts_follows_witness.rish) | Pure `.glow` (`3`-module Sheaf) | `4 s` | Zero-heap `acct-tbl`/`flw-tbl`, follow/unfollow, duplicate/self-follow/missing-account refusals |
| **#664** | [`modules/tablecloth/posts_replies.glow`](../../modules/tablecloth/posts_replies.glow) | [`tablecloth_posts_replies_witness.rish`](../../tools/tablecloth/tablecloth_posts_replies_witness.rish) | Pure `.glow` (`4`-module Sheaf) | `4 s` | SHA3 content-addressed `med-tbl`, append-only `post-tbl`, parent-linked `rep-tbl`, author-only tombstone guard |
| **#665** | [`modules/tablecloth/tablecloth_amphora_wal.rye`](../../modules/tablecloth/tablecloth_amphora_wal.rye) | [`tablecloth_amphora_wal_witness.rish`](../../tools/tablecloth/tablecloth_amphora_wal_witness.rish) | Zero-`-lc` Rye (`Ring 3 -> 0`) | `1 s` | `TCW1` SHA3-256 framed WAL with `fsync` + torn-tail heal, MVCC snapshots (`v3=1`/`v6=0`), SHA3 CAS tamper refusal, `3`-process OS `fork`/`waitpid` concurrent stress (`--mp-demo`), `grain-ww service tableclothwal` (`#91`) |
| **#666** | [`modules/kumara/skate_identity.glow`](../../modules/kumara/skate_identity.glow) | [`kumara_skate_identity_witness.rish`](../../tools/kumara/kumara_skate_identity_witness.rish) | Pure `.glow` (`stage2_glowc`) | `482 ms` | Ed25519 + post-quantum WOTS+ public-key binding, deterministic SHA3 handle derivation, monotonic epoch rotation, rollback/key-reuse/revoked refusals |
| **#667** | [`modules/kumara/creator_graph_import.glow`](../../modules/kumara/creator_graph_import.glow) | [`kumara_creator_graph_import_witness.rish`](../../tools/kumara/kumara_creator_graph_import_witness.rish) | Pure `.glow` (`3`-module Sheaf) | `475 ms` | Signed upstream creator bootstrap (`youtube`, `fediverse`, `web-did`) with deduplicated follower batches and cryptographic portable exit receipts |
| **#668** | [`modules/tablecloth/social_query.glow`](../../modules/tablecloth/social_query.glow) | [`tablecloth_social_query_witness.rish`](../../tools/tablecloth/tablecloth_social_query_witness.rish) | Pure `.glow` (`5`-module Sheaf) | `495 ms` | Cursor-paginated author timeline (automatically skipping tombstones), reply thread pagination, and `64`-shard scatter-gather query planner |
| **#669** | [`modules/tablecloth/tablecloth_social_soak.glow`](../../modules/tablecloth/tablecloth_social_soak.glow) | [`tablecloth_social_soak_witness.rish`](../../tools/tablecloth/tablecloth_social_soak_witness.rish) | Pure `.glow` (`7`-module Sheaf) | `522 ms` | `3 x 4,096 = 12,288`-op deterministic multi-shard social + Kumara soak confirming bit-for-bit identical replay, fresh-seed divergence, and `100+` planted refusals |

---

## 3. Design Principles: Hyperscale Open Commons with Portable Exit

1. **Pure `.glow` Business Logic + Thin Zero-`-lc` Metal Crust:**
   All `5` social tables, follow graphs, post/reply/tombstone invariants,
   cursor pagination, `64`-shard query planning, and Kumara identity + creator
   import rules compile directly from `.glow` through self-hosted
   `stage2_glowc` (`languages/glow/std/core.glow`, `#659`). Only POSIX file
   descriptors, `fsync`, and Linux `fork`/`waitpid` live in the thin Ring-3
   persistence crust (`tablecloth_amphora_wal.rye`).
2. **Sovereign Post-Quantum Identity & Lock-In-Free Creator Bootstrap:**
   Every Skate account binds both an Ed25519 signing key and a post-quantum
   WOTS+ key hash (`#666`) with strict monotonic key-epoch rotation. Creators
   importing their audience from YouTube, the Fediverse, or Web DID (`#667`)
   receive a signed **portable exit digest** binding their UID, upstream token,
   and follower graph so every steward retains full cryptographic exit rights.
3. **Crash-Safe MVCC Snapshots Under Concurrent Readers:**
   `tablecloth_amphora_wal.rye` writes atomic `80`-byte `O_APPEND` SHA3-256
   `TCW1` frames followed by `fsync`. Under `--mp-demo`, two forked read-only
   OS processes (`replay_wal_ro`) continuously replay the live WAL while the
   parent appends `32` frames, confirming `0` torn reads and exact MVCC
   snapshot isolation (`v2=1 / v34=33`).
4. **Cold-Seed Public Safety Built In:**
   Running `cold_seed_bootstrap_witness.rish` across all **`295/295`** isolated
   zero-vendor flagships (`178.62 s` = `0.605 s/bion`) caught a scrubbed handle
   literal before public seed projection, proving how cold-seed verification
   guards public `ww` hygiene on every orbit.

---

## 4. Verification Commands

```sh
# 1. Run the 7-module pure .glow 4,096-op multi-shard social soak (~0.5 s)
./languages/rishi/bin/rishi run tools/tablecloth/tablecloth_social_soak_witness.rish

# 2. Run zero-libc MVCC/WAL/CAS + 3-process concurrent OS fork stress (~1 s)
./languages/rishi/bin/rishi run tools/tablecloth/tablecloth_amphora_wal_witness.rish

# 3. Probe the two live Tablecloth doors through grain-ww service (92/92)
./tools/.build/grain-ww service tableclothwal
./tools/.build/grain-ww service socialschema
```

---

## 5. Next Horizon (Orbit 107)

**Orbit 107 (`1,591..1,605`)** builds the pure `.glow` **Hybrid Push/Pull
Fan-Out Engine** (`< 10,000` followers -> push to home inbox; `>= 10,000`
creator tier -> pull-merge on read) alongside **Consent, Block/Mute
Enforcement, & Pluggable Transparent Feed Ranking Desks** compiled natively by
`stage2_glowc`.

---

> Return home: [Grain Tree Root](../../README.md) | [Docs Geode Index](../README.md) | [Glow Rune Atlas](../api/runes/README.md) | [Rye Crust & Glow Heart](rye-crust-and-glow-heart.md)
