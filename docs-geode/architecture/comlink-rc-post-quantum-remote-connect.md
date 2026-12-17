# Comlink RC: Post-Quantum Remote Connect, Mosh Pier Guide, & `1,000+` Confirmations (`Geode #160`)

**Language:** EN
**Stamp:** `20261215.015000` (EST -- Orbit `122` / Cardinal Sky `1,828`, Watch `incense`)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Silo)
**Style:** Pure 7-bit ASCII, `0.0%` prose negation
**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) ->
[Hyperscale Benchmark Geode #159](hyperscale-benchmark-and-100k-whackatool-audit.md) ->
[Prepended Dive/RC Board](../../active-pulp-ww/projects/dive-brushstroke-smilies-rc-and-mosh.md) ->
[Active Designing 2](../../active-designing-2/dive-brushstroke-smilies-and-rc.md)

---

## 1. Purpose: Sovereign Post-Quantum Remote Connect & `1,000+` Confirmations

**Orbit `122`** (`1,816..1,830`, `#818..#827`) launches Phase 1 of the prepended
Dive, Brushstroke, Smilies, & Comlink RC project by building Grain's own
post-quantum, TAME-guided remote access suite: **`grain-ww comlink rc`**.

During Orbit `122`, Grain crossed **HISTORIC `1,000` CONFIRMATIONS** on metal
(`827` bions / `1,003` confirmations), reached **`133 / 133` Mirror-Rye twins**,
wired **`124 / 124` live `grain-ww service` doors**, and verified **`453 / 453`
isolated cold-seed flagships in `243.91 s` (`0.538 s/bion`)** -- matching our
all-time fastest per-bion throughput across all eight parallel CPU lanes.

---

## 2. The Ten Orbit 122 Comlink RC Bions (`#818..#827`)

| Bion | File | Mirror / Post-Quantum Remote Connect Role |
|---|---|---|
| `#818` | [`rc_config_brix_parser.glow`](../../modules/comlink/rc_config_brix_parser.glow) | **Orbit `122` Dawn! Mirror-Rye `126/126`**: Validates `.grain-ww/comlink/rc/config.brix` endpoints, UDP roam (`60000..65535`), TCP fallback (`1024..65535`), PQ suite `>= 1`, & mandatory `scrub=1` |
| `#819` | [`rc_auth_keys_pq.glow`](../../modules/comlink/rc_auth_keys_pq.glow) | **Mirror-Rye `127/127`**: Verifies `.grain-ww/comlink/rc/authorized_keys.brix`, enforces strict `1..14`-char (`< 15`) unique handles, role bounds, & mandatory `ram=1` for Blazepod peers |
| `#820` | [`rc_pq_handshake_fsm.glow`](../../modules/comlink/rc_pq_handshake_fsm.glow) | **HISTORIC `820` BIONS & `128/128` MIRROR-RYE!!**: Mutual hybrid `Ed25519` + `SHA3`-WOTS / `ML-KEM`-ready handshake FSM enforcing strict `0->1->2->3->4` progression & monotonic anti-replay nonces |
| `#821` | [`rc_roam_transport_guard.glow`](../../modules/comlink/rc_roam_transport_guard.glow) | **`97.01%` Section 1! Mirror-Rye `129/129`**: Starts on roaming UDP (`mode=1`), automatically switches to TCP `4433` fallback (`mode=2`) after `>= 3` missed probes, preserving monotonic sequence across `3` IP roams with `drops=0` |
| `#822` | [`rc_terrarium_onboard_flow.glow`](../../modules/comlink/rc_terrarium_onboard_flow.glow) | **HISTORIC `130/130` MIRROR-RYE!!**: Four-stage Terrarium Getting Started flow (PQ `< 15`-char identity -> scrubbed `config.brix` -> pinned pier PQ fingerprint `>= 256` bits -> deterministic testing Puddle Dive dial) |
| `#823` | [`rc_ram_only_zeroize.glow`](../../modules/comlink/rc_ram_only_zeroize.glow) | **`999` Confirmations! Mirror-Rye `131/131`**: `tally-ram` Blazepod session key zeroize & zero-disk-write seal (`dwr=0`, `3`-pass scrub to `keyw=0`/`live=0`, refuses post-zeroize reuse) |
| `#824` | [`rc_mosh_pier_diag.glow`](../../modules/comlink/rc_mosh_pier_diag.glow) | **HISTORIC `1,000` CONFIRMATIONS!! Mirror-Rye `132/132`**: Pier Mosh UDP `60000..61000` / `en_US.UTF-8` / `mosh-server` preflight + `comlink rc` TCP `4433` fallback readiness resolver |
| `#825` | [`rc_soak.glow`](../../modules/comlink/rc_soak.glow) | **Mirror-Rye `133/133`**: `10`-import `12,288`-op (`1,536 x 8`) deterministic soak uniting all `7` Orbit `122` Comlink RC hearts |
| `#826` | [`comlink_rc_live.rye`](../../modules/comlink/comlink_rc_live.rye) | **LIVE Zero-`-lc` PQ Loopback Client/Server**: Parses real `.brix` templates from disk, forks a live loopback TCP Puddle Dive pier, proves hybrid `Ed25519` + 16-step `SHA3-256` WOTS + `ChaCha20-Poly1305` (`PUDDLE_DIVE_READY`), planted unauthorized handle & AEAD tamper refusals, RAM `secureZero`, & `zombies=0` |
| `#827` | [`comlink_rc_gate.rye`](../../modules/comlink/comlink_rc_gate.rye) | **Orbit `122` Unified Metal Gate**: Unites `12,288`-op soak, `4` cross-heart planted refusals, & live loopback PQ client/server under one Ed25519 seal |

---

## 3. Privacy Wall, Public Templates, & Seed Spawning

Personal pier IP addresses and post-quantum keys stay strictly inside each
operator's private `.grain-ww/comlink/rc/` folder (withheld from `ww` by
`personal .grain-ww` in `template-manifest.kyri` and ignored by `.gitignore`).
Fresh public seed spawns instantiate safe synthetic copies via
`context/SEED_SPAWN.kyri` (documented in
[Private Room Templates & Seed Spawn](../operations/private-room-templates-and-seed-spawn.md))
from:

- [`COMLINK_RC_CONFIG.template.brix`](../../context/templates/COMLINK_RC_CONFIG.template.brix)
  -> client `.grain-ww/comlink/rc/config.brix` (RFC 5737 TEST-NET-3 example
  `203.0.113.10`, `udp_roam_port 60001`, `tcp_fallback_port 4433`).
- [`COMLINK_RC_AUTHORIZED_KEYS.template.brix`](../../context/templates/COMLINK_RC_AUTHORIZED_KEYS.template.brix)
  -> server `.grain-ww/comlink/rc/authorized_keys.brix` (strict `1..14`-char
  handles for `steward`, `tablet`, and RAM-only `blazepod`).

---

## 4. Mosh Pier Runbook & Permanent TCP `4433` Fallback

Inspection of the NixOS pier confirms `mosh-server 1.4.0`, `en_US.UTF-8`, and
guest UDP `60000..65535` are active on the host. When a cloud VPC firewall
permits only TCP port `22`, Mosh UDP packets stall at the VPC perimeter until
the steward opens inbound UDP `60000-61000`:

```sh
gcloud compute firewall-rules create allow-mosh-udp \
  --direction=INGRESS --priority=1000 --network=default \
  --action=ALLOW --rules=udp:60000-61000 --source-ranges=0.0.0.0/0
```

Even when UDP stays closed on coffee-shop, hotel, or corporate networks,
**`grain-ww comlink rc`** (`#821`, `#824`, `#826`) keeps Carry and Terrarium
connected by automatically switching from roaming UDP (`mode=1`) to encrypted
post-quantum TCP `4433` (`mode=2`) after three missed probes with zero dropped
frames.

---

## 5. Terrarium Onboarding & Live Service Doors (`124/124`)

1. Run `grain-ww service comlinkrc --selftest` (`#123`): executes the live
   loopback PQ handshake against the real `.brix` templates (`COMLINK_RC_LIVE_OK`).
2. Run `grain-ww service rcgate --selftest` (`#124`): executes the unified
   `12,288`-op soak, four planted refusals, and live loopback drill
   (`COMLINK_RC_GATE_OK`).
3. Inside Terrarium Getting Started (`#822`), generate a `< 15`-char PQ handle,
   pin the pier's `SHA3-256` PQ fingerprint, and dial the deterministic testing
   Puddle Dive server over Carry or RAM-only Blazepod (`tally-ram`).

---

## 6. Glow Rune Myofascia

Every Orbit `122` `.glow` file passes `grain-ww tidyup check` with **`6/6 = 0`**
debt, composing:
[`/-` (`fashep`)](../api/runes/fashep.md),
[`+$` (`lusbuc`)](../api/runes/lusbuc.md),
[`|%` (`barcen`)](../api/runes/barcen.md),
[`++` (`luslus`)](../api/runes/luslus.md),
[`|=` (`bartis`)](../api/runes/bartis.md),
[`^-` (`kethep`)](../api/runes/kethep.md),
[`|-` (`barhep`)](../api/runes/barhep.md),
[`?:` (`wutcol`)](../api/runes/wutcol.md),
[`~|` (`sigbar`)](../api/runes/sigbar.md), and
[`?>` (`wutgar`)](../api/runes/wutgar.md).

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) ->
[Hyperscale Benchmark Geode #159](hyperscale-benchmark-and-100k-whackatool-audit.md) ->
[Glow Rune Atlas](../api/runes/README.md) ->
[Public Pulp Boards](../../active-pulp-ww/README.md)
