<!-- 20261214.191700-est -- modules/skate/README.md (Ring 4 Skate Gateway & Surfaces) -->

# `modules/skate/` -- Zero-`-lc` Skate Social Gateway, SPSC IPC, & Quest 22 Vertical Slice

> Return home: [Grain Tree Root](../../README.md) | [Skate HTTP/SSE (`#145`)](../../docs-geode/architecture/skate-http-sse-gateway-over-mirror-rye.md) | [Live Skate Surfaces (`#146`)](../../docs-geode/architecture/live-skate-surfaces-conifer-realidream-and-spsc-ipc.md) | [Mirror-Rye & Fan-Out (`#144`)](../../docs-geode/architecture/glow-rye-mirror-and-skate-fanout.md) | [Main Plan](../../active-pulp-ww/projects/section1-lila-glow-parity-and-tablecloth-skate.md)

**Ring Seat:** Ring `4` (application gateway & surface hub; imports cleanly into
Ring `4` peers `modules/vantage/rye/` & `modules/brushstroke/rye/`, Ring `3`
`modules/tablecloth/rye/`, Ring `2` `modules/kumara/rye/`, and Ring `0`
`modules/tally/` with **`0` ring climbs** and **`0` symlinks**!).

## Mirror-Rye Layout (`<stem>.glow` -> `rye/<stem>.rye`)

- **Pure `.glow` Hearts (`modules/skate/*.glow`, `13` modules):**
  - Gateway core (`Orbit 108`): `skate_router.glow` (`#680`), `sse_framer.glow`
    (`#682`), `session_auth.glow` (`#683`), `gateway_rate_guard.glow` (`#684`),
    `gateway_soak.glow` (`#685`), `media_upload_guard.glow` (`#686`),
    `cursor_codec.glow` (`#687`), `webhook_bridge.glow` (`#688`).
  - Surface SPSC IPC (`Orbit 109`): `pond_spsc_ipc.glow` (`#691`).
  - Cluster resilience, federation, & capstone (`Orbit 110`):
    `cluster_slo_guard.glow` (`#703`), `shard_sync_pack.glow` (`#704`),
    `appeal_ledger.glow` (`#705`), `export_bundle.glow` (`#706`),
    `quest22_capstone_attestor.glow` (`#707`).
- **Auto-Lowered Mirror-Rye Subfolder (`modules/skate/rye/*.rye`):** Every pure
  `.glow` heart is paired 1-to-1 with its SHA3-pinned exact-stem `.rye` mirror
  via `grain-ww glow lower`, guarded inside the **`41 / 41` Mirror-Rye parity**
  bion (`#677`).
- **Thin Zero-`-lc` Metal Crusts (`modules/skate/*.rye`):**
  - [`skate_http_sse.rye`](skate_http_sse.rye) (`#681`, `grain-ww service skategateway` `#95`) -- live OS loopback HTTP/1.1 + SSE gateway importing `9` Mirror-Rye twins.
  - [`pond_surface_shm.rye`](pond_surface_shm.rye) (`#692`, `grain-ww service pondshm` `#97`) -- live Linux `memfd_create` + `mmap(SHARED)` + `eventfd` + `fork` SPSC surface bridge importing `3` Mirror-Rye twins.
  - [`quest22_vertical_slice.rye`](quest22_vertical_slice.rye) (`#702`, `grain-ww service quest22slice` `#100`) -- end-to-end Quest 22 attestor importing `13` Mirror-Rye twins across `5` rooms!

## Live Front Doors (`100 / 100` `grain-ww service` + `grain-ww con --skate`)

```sh
./tools/.build/grain-ww con --skate
./tools/.build/grain-ww service skategateway
./tools/.build/grain-ww service skaterouter
./tools/.build/grain-ww service pondshm
./tools/.build/grain-ww service coniferskate
./tools/.build/grain-ww service shardsplit
./tools/.build/grain-ww service quest22slice
```

## HTTP/1.1 & SSE Endpoints

| Method | Path | Purpose |
| :---: | :--- | :--- |
| `GET` | `/health` | Live node readiness, shard count, & bion heartbeat |
| `GET` | `/feed` | Consent-filtered, transparently ranked hybrid push/pull home feed |
| `POST` | `/post` | Publish post into sharded Tablecloth + fan-out engine |
| `POST` | `/reply` | Consent-checked parent-linked reply |
| `GET` | `/events` | Server-Sent Events (`text/event-stream`) live push timeline (`Last-Event-ID`) |
| `GET` | `/profile` | Sovereign Kumara Ed25519 + WOTS+ profile & follower counts |
| `POST` | `/follow` | Follow graph edge with duplicate & self-follow guards |
| `POST` | `/consent` | Bidirectional block, one-way mute, & reply-gate policy update |
