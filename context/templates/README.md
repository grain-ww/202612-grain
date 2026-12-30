# Public Templates -- Starter Blueprints for Every Private Room & Config

**Language:** EN
**Stamp:** `20261214.131200` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Living (`Room: checkable` -- shipped in `ww` public seed; drives
[`SEED_SPAWN.kyri`](SEED_SPAWN.kyri) and
[`../../tools/fusion/seed_spawn_init.rish`](../../tools/fusion/seed_spawn_init.rish))
**Myofascia Home:** [Tree Root](../../README.md) ->
[Context](../README.md) ->
[Seed Spawn Operations Guide](../../docs-geode/operations/private-room-templates-and-seed-spawn.md)

---

## One-Command Personal Tree Bootstrap

After cloning or forking the public `grain-ww` seed, run one idempotent command
to spawn every scrubbed private room and starter config with worked examples:

```sh
languages/rishi/bin/rishi run tools/fusion/seed_spawn_init.rish .
```

Running it a second time keeps every file you have edited untouched.

---

## 1. Private-Room Starter Templates (With Worked Examples)

| Public Template (`context/templates/`) | Spawned Personal Target | Purpose |
|---|---|---|
| **[`PRIVATE_LEXICON.template.md`](PRIVATE_LEXICON.template.md)** | `active-pulp/PRIVATE_LEXICON.md` | Regional, partner, & internal field vocabulary kept cleanly outside public `LEXICON.md` |
| **[`ACTIVE_PULP_README.template.md`](ACTIVE_PULP_README.template.md)** | `active-pulp/BOARD_GUIDE.md` | Private operator & company Calfive boards paired with public `active-pulp-ww/` |
| **[`YONDER_README.template.md`](YONDER_README.template.md)** | `yonder/VAULT_GUIDE.md` | Single alphabetical-bottom cold archive paired with public `yonder-ww/` |
| **[`CONSTRUCTION_REDS.template.md`](CONSTRUCTION_REDS.template.md)** | `construction/REDS.md` | Numbered `%001` personal red-ledger with reproducer, root cause, & witness pin |
| **[`SESSION_LOG.template.kyri.md`](SESSION_LOG.template.kyri.md)** | `session-logs/EXAMPLE_SESSION_LOG.kyri.md` | Kyri-headed chronological session notes & next-session handoff |
| **[`COUNSEL_NOTE.template.md`](COUNSEL_NOTE.template.md)** | `counsel/EXAMPLE_COUNSEL.md` | Dated hints & lessons for incoming sibling models or human collaborators |
| **[`EXPANDING_PROMPT.template.md`](EXPANDING_PROMPT.template.md)** | `expanding-prompts/EXAMPLE_PROMPT.md` | Self-contained dated quest & session onboarding brief |
| **[`STEWARDS_OUTREACH.template.md`](STEWARDS_OUTREACH.template.md)** | `outreach/README.md` | Private steward correspondence, drafts, & organization notes kept out of `ww` |
| **[`ACTIVE_DEV_README.ww_template.husk`](ACTIVE_DEV_README.ww_template.husk)**, **[`ACTIVE_DEV_LOG.ww_template.husk`](ACTIVE_DEV_LOG.ww_template.husk)**, & **[`ACTIVE_DEV_HARVEST.ww_template.husk`](ACTIVE_DEV_HARVEST.ww_template.husk)** | `active-development/{README,DAILY_LOG,ORBIT_HARVEST}.husk` | Public `.husk` starter templates spawning every new steward's private `active-development/` room with live `{{ myofascia }}` / `{{ brix-version }}` bindings (public harvests live in [`active-development-ww/`](../../active-development-ww/README.md)) |

---

## 2. Operator-Local Configuration & Model-Sync Templates

| Public Template (`context/templates/`) | Personal Target | Purpose |
|---|---|---|
| **[`SEED_SPAWN.kyri`](SEED_SPAWN.kyri)** | Manifest input to `seed_spawn_init.rish` | Declarative roster of all private rooms & copied starter files |
| **[`CLOCK_CONFIG.template.kyri`](CLOCK_CONFIG.template.kyri)** | `CLOCK_CONFIG.kyri` | Local auto-DST timezone config for `grain-ww stamp` |
| **[`PUBLISH_TARGETS.template.kyri`](PUBLISH_TARGETS.template.kyri)** | `PUBLISH_TARGETS.kyri` | Gitignored private `xy` bench remote & public `ww` seed remote + cadence |
| **[`PIER_SPECS.template.brix`](PIER_SPECS.template.brix)** | `PIER_SPECS.local.brix` | Hardware specs & host identity for your local pier (gitignored) |
| **[`PUBKEYS.template.md`](PUBKEYS.template.md)** | `PUBKEYS.md` | Operator OpenPGP signing key roster & rotation card |
| **[`RADIANT_IGNORE.template.kyri`](RADIANT_IGNORE.template.kyri)** | `RADIANT_IGNORE.kyri` | Local Radiant negation exemptions for quoted third-party text |
| **[`GLOW_HOST.template.kyri`](GLOW_HOST.template.kyri)** & **[`GLOW_PROFILE.template.kyri`](GLOW_PROFILE.template.kyri)** | Local host/profile `.kyri` | Personal Glow runtime host & workspace profile infusion |
| **[`CAPTAIN_WATCH.template.kyri`](CAPTAIN_WATCH.template.kyri)** & **[`CAPTAIN_MODE.template.md`](CAPTAIN_MODE.template.md)** | Local Captain Mode watch card & charter | Named autonomous stewardship watches (inaugural watch: **`incense`**) with Lila-first compass, the fund-`15` `ww` cadence, & safety bounds |
| **[`COMLINK_RC_CONFIG.template.brix`](COMLINK_RC_CONFIG.template.brix)** & **[`COMLINK_RC_AUTHORIZED_KEYS.template.brix`](COMLINK_RC_AUTHORIZED_KEYS.template.brix)** | `.grain-ww/comlink/rc/config.brix` & `authorized_keys.brix` | Private pier IP & PQ public-key config for `grain-ww comlink rc` (scrubbed from `ww`, spawned cleanly via `SEED_SPAWN.kyri`) |
| **[`PERSONAL_OS.ww_template.brix`](PERSONAL_OS.ww_template.brix)**, **[`PERSONAL_OS_NETWORK.ww_template.brix`](PERSONAL_OS_NETWORK.ww_template.brix)**, **[`PERSONAL_OS_SERVICES.ww_template.brix`](PERSONAL_OS_SERVICES.ww_template.brix)**, & **[`PERSONAL_OS_CARRY.ww_template.brix`](PERSONAL_OS_CARRY.ww_template.brix)** | `.grain-ww/os/personal.local.brix` & `nixos/personal.local.brix` | Bion-macroed declarative Personal Private OS blueprints (`Brix == Husk` parity with `{{ key }}`, `{# comment #}`, & `brix infuse` deep overrides; scrubbed from `ww`) |
| **[`DIVE_PROFILE.template.husk`](DIVE_PROFILE.template.husk)** | Personal Dive `profile.husk` | Unicode Husk Dive profile (`< 15`-char unique handle, `<= 128`-byte full name, `<= 2,048`-byte bio auto-lowered from tree state) |
| **[`DIVE_CONSTELLATION_BATON.template.md`](DIVE_CONSTELLATION_BATON.template.md)** | `expanding-prompts/date/...` baton | Public `ww`-safe baton prompt driving `comlink rc`, `brushstroke`, `smilies`, `dive`, & simulated Mycelium Constellation |
| `model-rules/` | `.gemini/rules/` & `yonder-ww/models/` | Single-source Husk rule templates synced across Gemini & sibling models |

---

See **[`private-room-templates-and-seed-spawn.md`](../../docs-geode/operations/private-room-templates-and-seed-spawn.md)**
for the complete walkthrough, side-by-side public vs private examples, and
seed-wall verification steps.
