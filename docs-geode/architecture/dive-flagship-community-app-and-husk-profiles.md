# Dive Flagship Community App & Unicode Husk Profiles (`Geode #162`)

**Language:** EN
**Stamp:** `20261215.030500` (EST -- Orbit `124` / Cardinal Sky `1,858`, Watch `incense`)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Silo)
**Style:** Pure 7-bit ASCII, `0.0%` prose negation
**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) ->
[Brushstroke & Smilies Geode #161](brushstroke-conifer-compositor-and-smilies.md) ->
[Comlink RC Geode #160](comlink-rc-post-quantum-remote-connect.md) ->
[Prepended Dive/RC Board](../../active-pulp-ww/projects/dive-brushstroke-smilies-rc-and-mosh.md) ->
[Dive Profile Husk Template](../../context/templates/DIVE_PROFILE.template.husk)

---

## 1. Purpose: Sovereign Self-Hosted Community Over Blaze DAG & Puddle PQ

**Orbit `124`** (`1,846..1,860`, `#838..#847`) completes Phase 3 of the
prepended Dive, Brushstroke, Smilies, & Comlink RC plan by launching **`dive`**
(`modules/apps/dive/`) — Grain's flagship self-hosted community application
mirroring a calm four-pane server/channel/timeline/roster desktop over
**Brushstroke**, **Blaze DAG** message forwarding, **`smilies`** pixel
reactions, and **Puddle PQ** encrypted delta sync.

During Orbit `124`, Grain brought pure `.glow` + Mirror-Rye twins into
`modules/apps/dive/` for the first time, surpassed **HISTORIC `840+` BIONS
(`847` bions / `1,023` confirmations)**, reached **`149 / 149` Mirror-Rye
twins**, opened **HISTORIC `128 / 128` live `grain-ww service` doors**, crossed
**`99.04%` of Section 1**, and set a fresh all-time cold-seed speed record:
**`473 / 473` isolated flagships FIRST-SHOT GREEN in `251.84 s`
(`0.532 s/bion`)**.

---

## 2. The Ten Orbit 124 Dive App Bions (`#838..#847`)

| Bion | File | Mirror / Dive Architecture Role |
|---|---|---|
| `#838` | [`dive_four_pane_layout.glow`](../../modules/apps/dive/dive_four_pane_layout.glow) | **Orbit `124` Dawn! Mirror-Rye `142/142`**: Four-pane server-rail / channel-list / message-stream / kumara-roster geometry over Brushstroke (`1280x800` Carry RLCD tablet + `412x800` mobile fold) |
| `#839` | [`dive_blaze_channel_forward.glow`](../../modules/apps/dive/dive_blaze_channel_forward.glow) | **Mirror-Rye `143/143`**: Acyclic Blaze DAG channel-to-channel message forwarder with ACL enforcement, Lamport clocks, `<= 4` hop ceiling, & self-loop refusal |
| `#840` | [`dive_handle_registry.glow`](../../modules/apps/dive/dive_handle_registry.glow) | **HISTORIC `840` BIONS!! Mirror-Rye `144/144`**: Strict **`< 15`-char (`1..14`)** unique display-name registry (X.com username compatible) across all `5` Mycelium tiers (`Galaxy -> Star -> Planet -> Moon -> Satellite`) |
| `#841` | [`dive_husk_profile_guard.glow`](../../modules/apps/dive/dive_husk_profile_guard.glow) | **Mirror-Rye `145/145`**: Explicit TAME Unicode Husk Dive Profile bounds (`handle 1..14`, `full_name 1..128` UTF-8 bytes, `bio 1..2,048` UTF-8 bytes) with monotonic tree-state revision sync |
| `#842` | [`dive_smilies_reactions.glow`](../../modules/apps/dive/dive_smilies_reactions.glow) | **Mirror-Rye `146/146`**: Bounded message reaction strip (`<= 16` distinct `smilies` glyphs per message, `1..12` canonical IDs, strict idempotent count ceilings) |
| `#843` | [`realidream_dive_redirect.glow`](../../modules/apps/dive/realidream_dive_redirect.glow) | **Mirror-Rye `147/147`**: Typed Realidream -> independent Brushstroke Dive app UX handoff (`dive://` & `/dive/` schemes, PQ handoff token, `<= 1` hop loop guard) |
| `#844` | [`dive_puddle_pq_sync.glow`](../../modules/apps/dive/dive_puddle_pq_sync.glow) | **`1,020` Confirmations! Mirror-Rye `148/148`**: Post-quantum Puddle channel log & presence sync engine (`ChaCha20-Poly1305` + `SHA3-256` WOTS, `<= 64` msg/batch, monotonic sequence floor) |
| `#845` | [`dive_app_soak.glow`](../../modules/apps/dive/dive_app_soak.glow) | **Mirror-Rye `149/149`**: `10`-import `12,288`-op deterministic soak uniting all `7` Orbit `124` Dive hearts across `1,536` alternating tablet/mobile turns |
| `#846` | [`dive_puddle_live.rye`](../../modules/apps/dive/dive_puddle_live.rye) | **LIVE Zero-`-lc` Loopback PQ Dive Puddle Server/Client**: Parses real [`DIVE_PROFILE.template.husk`](../../context/templates/DIVE_PROFILE.template.husk), forks TCP server on `127.0.0.1` (`Ed25519` + `ChaCha20-Poly1305`), forwards Blaze DAG + `smilies`, proves planted `>= 15`-char & self-loop refusals, `zombies=0` |
| `#847` | [`dive_app_gate.rye`](../../modules/apps/dive/dive_app_gate.rye) | **Orbit `124` Unified Metal Gate**: Unites `12,288`-op soak, `4` cross-heart planted safety refusals (Blaze self-loop, `>= 15`-char handle, `> 2,048`-byte bio, untrusted scheme), & live PQ Dive Puddle drill under one Ed25519 seal |

---

## 3. Tutorial: Customizing Your Unicode Husk Dive Profile

Every kumara individual on a Mycelium-hosted Dive server pairs two layers of
sovereign identity:

1. **Short Unique Display Name (`1..14` ASCII chars):** Enforced in
   [`dive_handle_registry.glow`](../../modules/apps/dive/dive_handle_registry.glow)
   so every human and Flare/Kyri/Reya satellite handle stays strictly under
   `15` characters (directly compatible with X.com username ceilings).
2. **Expressive Unicode Husk Bio (`<= 128`-byte full name + `<= 2,048`-byte
   bio):** Lowered automatically from your personal tree state (`.brix`)
   through [`DIVE_PROFILE.template.husk`](../../context/templates/DIVE_PROFILE.template.husk)
   so your Dive profile updates whenever your Orbit, Myofascia reading, active
   project, or Carry device changes.

### Step 1 — Copy the Public Husk Template Into Your Personal Tree

```sh
mkdir -p .grain-ww/dive
cp context/templates/DIVE_PROFILE.template.husk .grain-ww/dive/profile.husk
```

### Step 2 — Bind Your Personal `.brix` Keys

Create `.grain-ww/dive/profile.brix` (kept local and scrubbed from `ww`):

```brix
handle        incense
full_name     Reya of the Evening Meadow
galaxy        surya-seed
star          meadow-star
planet        oregon-pier
device        carry-rlcd-tablet
storage_mode  ram-only-blazepod
orbit         124
myofascia     58.358
watch         incense
mood_smiley   sprout
bio_headline  Tending sovereign deterministic tools in quiet twilight.
active_project Dive & Brushstroke Carry RLCD
home_channel  hearth
public_seed_url https://github.com/grain-ww/202612-grain
```

### Step 3 — Lower & Verify on Metal

```sh
./tools/.build/grain-ww husk lower .grain-ww/dive/profile.husk .grain-ww/dive/profile.md
./tools/.build/grain-ww service divelive --selftest
./tools/.build/grain-ww service divegate --selftest
```

- `grain-ww service divelive --selftest` (`#127`): boots the live forked PQ
  loopback Dive Puddle server/client (`DIVE_PUDDLE_LIVE_OK`).
- `grain-ww service divegate --selftest` (`#128`): confirms the `12,288`-op
  soak, `4` planted safety refusals, and live PQ Dive Puddle drill
  (`DIVE_APP_GATE_OK`).

---

## 4. Realidream -> Independent Dive App Handoff Pattern

When a steward opens `dive://<star>/<channel>` or `/dive/<star>/<channel>`
inside Realidream, [`realidream_dive_redirect.glow`](../../modules/apps/dive/realidream_dive_redirect.glow)
validates the scheme (`dive://` or `/dive/`), attaches a non-zero PQ handoff
token with a `<= 1` hop ceiling, and hands focus directly to the independent
Brushstroke Dive desktop window (`tgt=2`). Untrusted schemes or multi-hop
redirect chains are refused on sight before any socket opens.

---

## 5. Glow Rune Myofascia

Every Orbit `124` `.glow` file passes `grain-ww tidyup check` with **`6/6 = 0`**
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
[Brushstroke & Smilies Geode #161](brushstroke-conifer-compositor-and-smilies.md) ->
[Glow Rune Atlas](../api/runes/README.md) ->
[Public Pulp Boards](../../active-pulp-ww/README.md)
