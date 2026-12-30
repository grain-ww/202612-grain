<!-- 20261214.183100-est -- Geode #145/145: Skate HTTP/1.1 + SSE Gateway Over Mirror-Rye -->

# Skate HTTP/1.1 + SSE Gateway Over Zero-Symlink Mirror-Rye Twins

> Return home: [Grain Tree Root](../../README.md) | [Docs Geode Index](../README.md) | [Mirror-Rye & Skate Fan-Out (`#144`)](glow-rye-mirror-and-skate-fanout.md) | [Tablecloth Skate Core (`#143`)](tablecloth-skate-sharded-social-core.md) | [Main Plan (`section1-lila-glow-parity-and-tablecloth-skate.md`)](../../active-pulp-ww/projects/section1-lila-glow-parity-and-tablecloth-skate.md)

**Geode `#145 / 145`** documents **Orbit 108** (`1,606..1,620`, Quest 22 `3/5`):
the opening of Ring-4 room [`modules/skate/`](../../modules/skate/README.md) and
the live, zero-`-lc` **Skate HTTP/1.1 + Server-Sent Events (SSE) Gateway** that
imports **`9` pure `.glow` Mirror-Rye twins** straight from sibling `rye/`
subfolders with zero symlinks, proving **`96 / 96` `grain-ww service` doors**,
**`25 / 25` byte-exact Mirror-Rye twins**, and **`314 / 314` isolated
zero-vendor cold-seed flagships** in **`179.91 s` (`0.573 s/bion`)**.

---

## 1. Thin Zero-`-lc` Metal Crust Over `9` Pure `.glow` Mirror-Rye Twins

[`modules/skate/skate_http_sse.rye`](../../modules/skate/skate_http_sse.rye)
demonstrates the canonical **Rye Crust + Glow Heart** architecture running on
real Linux TCP loopback sockets (`AF_INET`, `SOCK_STREAM`, `:0` ephemeral port,
OS `fork`/`waitpid` client/server harness, zero `-lc`, zero heap allocations):

```text
modules/skate/
  README.md                    <-- Room front door (Ring 4, 0.0% Radiant)
  skate_http_sse.rye           <-- Thin zero-`-lc` HTTP/1.1 + SSE metal crust
  skate_router.glow            <-- Pure .glow heart (8 endpoints, <= 80 cols)
  sse_framer.glow                  Pure .glow 64-slot SSE ring + Last-Event-ID
  session_auth.glow                Pure .glow Ed25519+WOTS+ session MAC
  gateway_rate_guard.glow          Pure .glow weighted GCRA token bucket
  gateway_soak.glow                Pure .glow 7-mod 12,288-op soak
  media_upload_guard.glow          Pure .glow MIME/quota/SHA3 CAS guard
  cursor_codec.glow                Pure .glow MAC-authenticated opaque cursor
  webhook_bridge.glow              Pure .glow federation webhook + backoff DLQ
  rye/                         <-- Auto-lowered Mirror-Rye subfolder (grain-ww glow lower)
    skate_router.rye               Direct @import("rye/skate_router.rye")
    sse_framer.rye                 Direct @import("rye/sse_framer.rye")
    session_auth.rye               Direct @import("rye/session_auth.rye")
    gateway_rate_guard.rye         Direct @import("rye/gateway_rate_guard.rye")
    gateway_soak.rye
    media_upload_guard.rye
    cursor_codec.rye
    webhook_bridge.rye
```

Inside `skate_http_sse.rye`, the thin Linux socket crust directly imports **`9`
Mirror-Rye twins** spanning three rooms with zero symlinks and zero ring climbs:

1. [`modules/skate/rye/skate_router.rye`](../../modules/skate/rye/skate_router.rye)
2. [`modules/skate/rye/sse_framer.rye`](../../modules/skate/rye/sse_framer.rye)
3. [`modules/skate/rye/session_auth.rye`](../../modules/skate/rye/session_auth.rye)
4. [`modules/skate/rye/gateway_rate_guard.rye`](../../modules/skate/rye/gateway_rate_guard.rye)
5. [`modules/kumara/rye/skate_identity.rye`](../../modules/kumara/rye/skate_identity.rye)
6. [`modules/tablecloth/rye/accounts_follows.rye`](../../modules/tablecloth/rye/accounts_follows.rye)
7. [`modules/tablecloth/rye/posts_replies.rye`](../../modules/tablecloth/rye/posts_replies.rye)
8. [`modules/tablecloth/rye/fanout_engine.rye`](../../modules/tablecloth/rye/fanout_engine.rye)
9. [`modules/tablecloth/rye/consent_moderation.rye`](../../modules/tablecloth/rye/consent_moderation.rye)

Over live OS loopback TCP, the `8`-request confirmation exercises health checks,
live authenticated feed reads, post creation routed through `fanout_engine`,
`Last-Event-ID: 1` SSE cursor resume streaming missed events cleanly, strict
HTTP `401 Unauthorized` refusal for forged session tokens, and HTTP `429 Too
Many Requests` enforcement from the pure `.glow` GCRA bucket.

---

## 2. Orbit 108 Bion Ledger (`#680 .. #688`)

| Bion | Source Heart / Crust | Mirror-Rye Twin | Cold Time | Verified Guarantee |
| :--- | :--- | :--- | :---: | :--- |
| **#680** | [`modules/skate/skate_router.glow`](../../modules/skate/skate_router.glow) | [`rye/skate_router.rye`](../../modules/skate/rye/skate_router.rye) | `506 ms` | **`680` Bions Milestone!** `8`-endpoint pure `.glow` HTTP/SSE route table wired as `grain-ww service skaterouter` (`#96`) directly from Mirror-Rye |
| **#681** | [`modules/skate/skate_http_sse.rye`](../../modules/skate/skate_http_sse.rye) | Imports `9` `rye/` twins | `468 ms` | Live zero-`-lc` Linux loopback HTTP/1.1 + SSE gateway wired as `grain-ww service skategateway` (`#95`), proving `8` requests (`Last-Event-ID`, `401`, `429`) |
| **#682** | [`modules/skate/sse_framer.glow`](../../modules/skate/sse_framer.glow) | [`rye/sse_framer.rye`](../../modules/skate/rye/sse_framer.rye) | `463 ms` | `64`-slot sliding SSE ring with monotonic IDs, `Last-Event-ID` catch-up framing, and evicted-gap / future-cursor refusals |
| **#683** | [`modules/skate/session_auth.glow`](../../modules/skate/session_auth.glow) | [`rye/session_auth.rye`](../../modules/skate/rye/session_auth.rye) | `502 ms` | **`20/20` Mirror-Rye Milestone!** Kumara Ed25519+WOTS+ session MAC validation with replay-nonce, expiry, and epoch-rotation guards |
| **#684** | [`modules/skate/gateway_rate_guard.glow`](../../modules/skate/gateway_rate_guard.glow) | [`rye/gateway_rate_guard.rye`](../../modules/skate/rye/gateway_rate_guard.rye) | `470 ms` | **`860` Confirmations Milestone!** Weighted GCRA token bucket (`read=1`, `write=5`, `sse=2`) enforcing HTTP `429` burst limits and deterministic refill |
| **#685** | [`modules/skate/gateway_soak.glow`](../../modules/skate/gateway_soak.glow) | [`rye/gateway_soak.rye`](../../modules/skate/rye/gateway_soak.rye) | `512 ms` | `7`-module pure `.glow` Sheaf executing `3 x 4,096 = 12,288` deterministic gateway operations with seeded replay parity |
| **#686** | [`modules/skate/media_upload_guard.glow`](../../modules/skate/media_upload_guard.glow) | [`rye/media_upload_guard.rye`](../../modules/skate/rye/media_upload_guard.rye) | `463 ms` | Strict MIME allowlist (`png`/`webp`/`opus`/`mp4`), `1 B .. 16 MiB` size ceiling, per-account storage quota, and SHA3 CAS digest pin |
| **#687** | [`modules/skate/cursor_codec.glow`](../../modules/skate/cursor_codec.glow) | [`rye/cursor_codec.rye`](../../modules/skate/rye/cursor_codec.rye) | `502 ms` | MAC-authenticated opaque timeline pagination cursor refusing cross-viewer token theft, tampered payloads, and stale epochs |
| **#688** | [`modules/skate/webhook_bridge.glow`](../../modules/skate/webhook_bridge.glow) | [`rye/webhook_bridge.rye`](../../modules/skate/rye/webhook_bridge.rye) | `466 ms` | **`25/25` Mirror-Rye Milestone!** ActivityPub/Fediverse SHA3-pinned webhook outbox with capped `2..16..32 s` exponential backoff, `5`-retry DLQ, and idempotency log |

---

## 3. Verified Standing Gauges & Cold-Seed Confirmation

- **Mirror-Rye Parity (`#677`):** [`tools/glow/glow_rye_mirror_parity_witness.rish`](../../tools/glow/glow_rye_mirror_parity_witness.rish) verifies all **`25 / 25`** Mirror-Rye twins (`languages/glow/std/rye/`, `modules/kumara/rye/`, `modules/tablecloth/rye/`, `modules/skate/rye/`) byte-for-byte with SHA3 headers plus direct zero-symlink `rye build` inside the cold pen.
- **Unified Front Doors (`grain-ww service`):** **`96 / 96`** live doors GREEN including `skategateway` (`#95`) and `skaterouter` (`#96`).
- **Isolated Zero-Vendor Cold Seed:** **`314 / 314`** flagships GREEN first-shot across `8` parallel lanes in **`179.91 s` (`0.573 s/bion`)**, proving every Orbit 108 Skate bion (`#680..#688`) compiles and runs cleanly from a fresh scrubbed seed!

---

## 4. Next Horizon: Orbit 109 (`1,621..1,635`)

**Orbit 109** brings the live **Skate** network onto human-facing surfaces:
- **`grain-ww con --skate`:** Interactive Conifer terminal timeline and composer
  speaking straight to the live Skate gateway over loopback TCP.
- **Vantage Realidream / Brushstroke Timeline Renderer:** Pure `.glow` +
  Mirror-Rye card layout and sunlight-first Carry RLCD projection.
- **Unified Pond Skate SPSC Shared-Memory IPC:** Closing the `terrarium-vantage`
  Silo item with zero-copy ring transport beside `grain-ww service` (`96 -> 98`
  doors).

---

> Return home: [Grain Tree Root](../../README.md) | [Docs Geode Index](../README.md) | [Skate Room](../../modules/skate/README.md) | [Mirror-Rye & Fan-Out (`#144`)](glow-rye-mirror-and-skate-fanout.md)
