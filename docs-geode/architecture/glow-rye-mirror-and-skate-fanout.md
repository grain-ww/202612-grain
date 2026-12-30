<!-- 20261214.180700-est -- Geode #144/144: Mirror-Rye Pattern & Skate Fan-Out -->

# Canonical Mirror-Rye Layout Pattern & Pure `.glow` Skate Fan-Out Engine

> Return home: [Grain Tree Root](../../README.md) | [Docs Geode Index](../README.md) | [Tablecloth Skate Social Core (`#143`)](tablecloth-skate-sharded-social-core.md) | [Main Plan (`section1-lila-glow-parity-and-tablecloth-skate.md`)](../../active-pulp-ww/projects/section1-lila-glow-parity-and-tablecloth-skate.md)

**Geode `#144 / 144`** documents two foundational **Orbit 107** (`1,591..1,605`,
Quest 22) breakthroughs:

1. The canonical **Mirror-Rye Layout Pattern** (`<dir>/<stem>.glow` ->
   `<dir>/rye/<stem>.rye`), powered by zero-`-lc` `grain-ww glow lower`,
   keeping every pure `.glow` heart paired 1-to-1 with its auto-lowered,
   directly `rye`-importable `.rye` mirror in a sibling `rye/` subfolder.
2. The complete **`10`-bion (`#670..#679`) pure `.glow` Skate Fan-Out, Consent,
   Transparent Feed Ranking, Notification, Tier-Crossing, List, & Repost
   Engine**, compiled by self-hosted `stage2_glowc`, wired into **`94/94`
   `grain-ww service` doors**, and verified across **`305/305` isolated
   zero-vendor cold-seed flagships (`177.34 s` = `0.581 s/bion`)**!

---

## 1. The Mirror-Rye Layout Pattern (`<dir>/<stem>.glow` -> `<dir>/rye/<stem>.rye`)

Every Glow-dependent module room across `modules/<room>/`, `languages/glow/`,
and `libraries/` holds three clean layers side by side with zero symlinks:

```text
modules/tablecloth/
  tablecloth_amphora_wal.rye          <-- Hand-authored thin zero-`-lc` metal crust
  social_schema.glow                  <-- Pure .glow heart source (<= 80 cols, zero heap)
  fanout_engine.glow
  skate_feed_pipeline.glow
  ...
  rye/                                <-- Canonical lowered .rye mirror subfolder!
    social_schema.rye                 <-- Exact matching stem, auto-emitted by glowc
    fanout_engine.rye                     Header: //! LOWERED_FROM ../<stem>.glow sha3=<hex16>
    skate_feed_pipeline.rye               Sibling @import("fanout_engine.rye"), zero symlinks!
```

### How `grain-ww glow lower` Works (`languages/glow/driver/glow_build.rye`)

```sh
# Lower one .glow heart into its sibling rye/<stem>.rye mirror
./tools/.build/grain-ww glow lower modules/tablecloth/fanout_engine.glow

# Verify byte-for-byte SHA3 parity (refuses stale or edited mirrors with REFUSED MirrorDrift)
./tools/.build/grain-ww glow lower modules/tablecloth/fanout_engine.glow --check

# Compile any mirrored Rye Sheaf directly with rye (zero symlinks, zero scratch pens!)
./languages/rye/bin/rye build modules/tablecloth/rye/skate_feed_pipeline.rye \
    -femit-bin=tools/.build/tablecloth_svc/skate_pipeline
```

`grain-ww glow lower` resolves every relative `.glow` import automatically:
- **Same-directory siblings** (`/- ss=social_schema.glow`) lower cleanly to
  `@import("social_schema.rye")` inside `<dir>/rye/`.
- **Cross-room `.glow` imports** (`/- ki=../kumara/skate_identity.glow` or
  `/- gstd=../../languages/glow/std/core.glow`) lower cleanly to
  `@import("../../kumara/rye/skate_identity.rye")` and
  `@import("../../../languages/glow/std/rye/core.rye")`.
- **Thin Ring-0 metal imports** (`../../../modules/tally/metal_io.rye`) scale
  automatically to the exact depth of `<dir>/rye/`.
- **Deterministic Compiler Header:** Line 1 stamps
  `//! LOWERED_FROM ../<stem>.glow sha3=<hex16> compiler=glowc`, ensuring
  Stage-0 `glowc` on cold seeds and self-hosted `stage2_glowc` on warm piers
  produce **byte-for-byte identical** mirrors!

All **`17 / 17`** living mirrors across `languages/glow/std/rye/`,
`modules/kumara/rye/`, and `modules/tablecloth/rye/` stay guarded by
[`tools/glow/glow_rye_mirror_parity_witness.rish`](../../tools/glow/glow_rye_mirror_parity_witness.rish)
(`#677`), which runs inside the `305/305` cold-seed pen!

---

## 2. Orbit 107 Bion Ledger (`#670 .. #679`)

| Bion | Pure `.glow` Heart | Mirror-Rye Twin | Cold Time | Verified Guarantee |
| :--- | :--- | :--- | :---: | :--- |
| **#670** | [`modules/tablecloth/fanout_engine.glow`](../../modules/tablecloth/fanout_engine.glow) | [`rye/fanout_engine.rye`](../../modules/tablecloth/rye/fanout_engine.rye) | `501 ms` | Push-to-inbox `< 10,000` followers, zero-write-amplification pull-merge `>= 10,000` creators, wired as `grain-ww service fanoutengine` (`#93`) |
| **#671** | [`modules/tablecloth/consent_moderation.glow`](../../modules/tablecloth/consent_moderation.glow) | [`rye/consent_moderation.rye`](../../modules/tablecloth/rye/consent_moderation.rye) | `479 ms` | Bidirectional block enforcement, one-way mute asymmetry, followers-only reply-gate consent, abuse rate limiter |
| **#672** | [`modules/tablecloth/feed_ranker.glow`](../../modules/tablecloth/feed_ranker.glow) | [`rye/feed_ranker.rye`](../../modules/tablecloth/rye/feed_ranker.rye) | `459 ms` | Transparent reverse-chronological, open recency-decay + reply-depth, & topic-filter ranking with deterministic tie-breaking |
| **#673** | [`modules/tablecloth/notif_stream.glow`](../../modules/tablecloth/notif_stream.glow) | [`rye/notif_stream.rye`](../../modules/tablecloth/rye/notif_stream.rye) | `494 ms` | Mention/reply/follow ring with automatic block/mute suppression and monotonic read-cursor watermark ack |
| **#674** | [`modules/tablecloth/skate_feed_pipeline.glow`](../../modules/tablecloth/skate_feed_pipeline.glow) | [`rye/skate_feed_pipeline.rye`](../../modules/tablecloth/rye/skate_feed_pipeline.rye) | `532 ms` | **`850` Confirmations Milestone!** `9`-module Sheaf fusing fan-out + consent + ranker + notifications, wired as `grain-ww service skatepipeline` (`#94`) |
| **#675** | [`modules/tablecloth/creator_tier_transition.glow`](../../modules/tablecloth/creator_tier_transition.glow) | [`rye/creator_tier_transition.rye`](../../modules/tablecloth/rye/creator_tier_transition.rye) | `547 ms` | Live push->pull crossing across `10,000` followers with `0` dropped posts, `0` duplicates, and `9,000..10,000` Schmitt-trigger hysteresis |
| **#676** | [`modules/tablecloth/curated_lists.glow`](../../modules/tablecloth/curated_lists.glow) | [`rye/curated_lists.rye`](../../modules/tablecloth/rye/curated_lists.rye) | `508 ms` | User-curated custom feeds, one-click starter packs, owner-only membership ACL, & consent-filtered list feeds |
| **#677** | [`languages/glow/driver/glow_build.rye`](../../languages/glow/driver/glow_build.rye) | [`glow_rye_mirror_parity_witness.rish`](../../tools/glow/glow_rye_mirror_parity_witness.rish) | `1.2 s` | `grain-ww glow lower` + `17/17` byte-exact Mirror-Rye parity, direct zero-symlink `rye build`, & planted `REFUSED MirrorDrift` |
| **#678** | [`modules/tablecloth/fanout_consent_soak.glow`](../../modules/tablecloth/fanout_consent_soak.glow) | [`rye/fanout_consent_soak.rye`](../../modules/tablecloth/rye/fanout_consent_soak.rye) | `551 ms` | `9`-module `3 x 4,096 = 12,288`-op deterministic soak confirming identical seeded replay, fresh-seed divergence, & `100+` consent refusals |
| **#679** | [`modules/tablecloth/repost_quote.glow`](../../modules/tablecloth/repost_quote.glow) | [`rye/repost_quote.rye`](../../modules/tablecloth/rye/repost_quote.rye) | `501 ms` | Consent-checked repost & quote-post desk refusing blocked pairs, duplicate reposts, tombstoned targets, & quote-disabled posts |

---

## 3. Next Horizon: Orbit 108 (`1,606..1,620`)

**Orbit 108** opens **`modules/skate/`** — a live, zero-`-lc` HTTP/1.1 +
Server-Sent Events (SSE) Skate gateway wired directly into `grain-ww service`,
importing `../tablecloth/rye/*.rye` and `../kumara/rye/*.rye` straight from
their Mirror-Rye subfolders with zero symlinks!

---

> Return home: [Grain Tree Root](../../README.md) | [Docs Geode Index](../README.md) | [Glow Rune Atlas](../api/runes/README.md) | [Tablecloth Skate Core (`#143`)](tablecloth-skate-sharded-social-core.md)
