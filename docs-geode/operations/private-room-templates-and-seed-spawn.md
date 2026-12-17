# Private-Room Templates & Personal Tree Seed Spawning (`ww` Guide)

**Language:** EN
**Stamp:** `20261214.131200` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Living (`Room: checkable` -- verified by
`tools/fusion/seed_spawn_template_witness.rish`)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) -> [Operations](README.md) ->
[Public Templates Index](../../context/templates/README.md) ->
[Glow Rune Atlas](../api/runes/README.md)

---

## 1. Why the Public Seed (`ww`) Ships Templates Instead of Private Files

A healthy Grain tree lives in **two clear rooms** (see
[`../../context/TWO_ROOMS.md`](../../context/TWO_ROOMS.md) and
[`../../MAP.md`](../../MAP.md)):

1. **The Public Seed (`ww`):** Clean code, verified witnesses, `docs-geode/`,
   `active-pulp-ww/`, `yonder-ww/`, and `context/templates/`. Every file passes
   `MANIFEST_COVER_OK`, `IDENT_CLEAN`, `NO_PERSONAL`, and `0` broken links.
2. **Your Personal Tree (`xy`):** Your own private boards (`active-pulp/`),
   private domain vocabulary (`active-pulp/PRIVATE_LEXICON.md`), personal
   red-ledger (`construction/REDS.md`), dated counsel notes (`counsel/`),
   session logs (`session-logs/`), expanding prompts (`expanding-prompts/`),
   private outreach (`outreach/`), cold vault (`yonder/`), and operator configs
   (`CLOCK_CONFIG.kyri`, `PUBLISH_TARGETS.kyri`, `nixos/local.kyri`).

When someone forks `grain-ww` to grow their own sovereign tree, they want the
exact ergonomics of a lived-in Grain workspace with **zero** leaked personal
history from the upstream steward. Every private file therefore has a clean
public blueprint under
[`../../context/templates/README.md`](../../context/templates/README.md),
wired directly into [`../../context/templates/SEED_SPAWN.kyri`](../../context/templates/SEED_SPAWN.kyri).

---

## 2. Quick Start: Spawn Your Personal Tree in One Command

From the root of a fresh `grain-ww` clone, run:

```sh
languages/rishi/bin/rishi run tools/fusion/seed_spawn_init.rish .
```

The spawner reads `context/templates/SEED_SPAWN.kyri` and creates all `6`
private rooms plus `11` starter templates & configs idempotently:

- **First run:** `SEED_SPAWN_OK created=17 kept=0 dirs=6`
- **Second run:** `SEED_SPAWN_OK created=0 kept=17 dirs=6` (every personal edit
  you make stays untouched forever!)

Optional Claude Code companion activation on a fresh personal tree:

```sh
cp -r yonder-ww/models/claude/dot-claude .claude
```

---

## 3. Room-by-Room Guide & Side-by-Side Examples

### A. `active-pulp/PRIVATE_LEXICON.md` (`PRIVATE_LEXICON.template.md`)

- **Public twin:** [`../../LEXICON.md`](../../LEXICON.md) holds universal Grain
  terms (`Bion`, `Myofascia`, `Calfive`, `Glasswall`, `Whackatool`).
- **Private starter:**
  [`../../context/templates/PRIVATE_LEXICON.template.md`](../../context/templates/PRIVATE_LEXICON.template.md)
  holds regional legal rights, partner site nicknames, local trial protocols,
  and private research marks (`ESTIMATE`, `Re-read & research pass`).
- **Worked example:** Suppose your cooperative runs orchard chill-hour trials
  in Oregon (`Parcel Lease`, `Cedar Market`, `Winter Chill Log`). Put those
  terms in `active-pulp/PRIVATE_LEXICON.md` so your private boards read cleanly
  while root `LEXICON.md` stays universal for every `ww` reader.

### B. `active-pulp/BOARD_GUIDE.md` & `README.md` (`ACTIVE_PULP_README.template.md`)

- **Public twin:** [`../../active-pulp-ww/README.md`](../../active-pulp-ww/README.md)
  holds public engineering and civic-commons boards on one single strand.
- **Private starter:**
  [`../../context/templates/ACTIVE_PULP_README.template.md`](../../context/templates/ACTIVE_PULP_README.template.md)
  shows how to separate legal/company papers, pier custody, and personal
  outreach tracks from public engineering, plus a **Single-Strand Handoff Map**
  when a project graduates to `active-pulp-ww/projects/`.
- **Companion RFC template:** Start every new project RFC with
  [`../../context/templates/PULP_RFC.template.md`](../../context/templates/PULP_RFC.template.md)
  (`The Problem`, `Known`, `Unknown`, `Alternatives`).

### C. `yonder/VAULT_GUIDE.md` & `README.md` (`YONDER_README.template.md`)

- **Public twin:** [`../../yonder-ww/README.md`](../../yonder-ww/README.md)
  holds public miscellaneous assets and sibling model doors (`claude`, `codex`,
  `cursor`, `opencode`).
- **Private starter:**
  [`../../context/templates/YONDER_README.template.md`](../../context/templates/YONDER_README.template.md)
  gives your clone one calm vault at the alphabetical bottom of the tree
  (`yonder/<origin>/`) and maps every private closet to its public companion.

### D. `construction/REDS.md` (`CONSTRUCTION_REDS.template.md`)

- **Purpose:** Tracks concrete measured failures (`%001`, `%002`, ...) with
  exact reproducer, physical root cause, and permanent witness pin.
- **Worked example included in template:** `%001` shows a sealed CLI buffer-alias
  red (`read_brix_meta`), while `%002` shows an open build-profiling red ready
  to be replaced by your own findings.

### E. `session-logs/EXAMPLE_SESSION_LOG.kyri.md` (`SESSION_LOG.template.kyri.md`)

- **Purpose:** Chronological Kyri-headed log (`format session-log-v1`, `stamp`,
  `voice`, `rota`) saved under `session-logs/date/YYYYMMDD/` so future sessions
  pick up cleanly with zero lost context.

### F. `counsel/EXAMPLE_COUNSEL.md` (`COUNSEL_NOTE.template.md`)

- **Purpose:** Short dated lessons aimed at incoming models or human peers
  (e.g., how to import `../tally/metal_io.rye` + `../tally/receipt_sign.rye`
  across rooms with zero symlinks under `RYE_PID_SHADOWS=1`).

### G. `expanding-prompts/EXAMPLE_PROMPT.md` (`EXPANDING_PROMPT.template.md`)

- **Purpose:** Self-contained dated quest briefing saved before launching an
  autonomous Orbit or handing a baton to a fresh model session, specifying
  mission, invariants, single-strand file map, and stop condition.

### H. `outreach/README.md` (`STEWARDS_OUTREACH.template.md`)

- **Purpose:** Keeps organization identity cards, hospitality notes, and
  outbound letter drafts strictly private (`outreach/identity/`, `drafts/`,
  `notes/`) while timeless principles graduate clean-room into
  [`../../foundations/`](../../foundations/README.md).

---

## 4. Verifying Your Seed Boundary Before Publishing

Whenever you add a new private room (such as `outreach/`), declare it
`personal` in your local `template-manifest.kyri` so `fusion_sow` excludes it
automatically, then verify all seed invariants on bare metal:

```sh
languages/rishi/bin/rishi run tools/fusion/seed_spawn_template_witness.rish
./tools/.build/fusion_sow --force
languages/rishi/bin/rishi run tools/fusion/ww_seed_link_parity_witness.rish
```

Every rule maps cleanly onto our [Glow Rune Atlas](../api/runes/README.md):
[`/~` (`fassig`)](../api/runes/fassig.md) seals content-addressed seed closures,
[`/$` (`fasbuc`)](../api/runes/fasbuc.md) enforces exact manifest schemas in
`SEED_SPAWN.kyri`, and [`=^` (`tisket`)](../api/runes/tisket.md) holds the hard
`0`-broken-link and `0.0%`-negation public walls.

---

**Return Home:** [Tree Root (`README.md`)](../../README.md) |
[Docs Geode (`docs-geode/README.md`)](../README.md) |
[Operations (`operations/README.md`)](README.md) |
[Public Templates (`context/templates/README.md`)](../../context/templates/README.md)
