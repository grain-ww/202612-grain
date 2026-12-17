# `yonder-ww/` -- Public Miscellaneous & Multi-Model Companion Shelf

**Language:** EN
**Stamp:** `20261213.233400` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` prose negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Living (`Room: checkable` -- projected cleanly to public seed `ww`)
**Myofascia Home:** [Tree Root](../README.md) -> [MAP](../MAP.md) ->
[LEXICON](../LEXICON.md) -> [Operator Geode](../docs-geode/README.md) ->
[Glow Rune Atlas](../docs-geode/api/runes/README.md)

---

## 1. Why `yonder-ww/` Stands Beside Personal `yonder/`

Grain keeps a crisp boundary between two distinct shelves:

- **`yonder/` (personal, withheld from `ww`):** Private field archives, elder
  session fossils, and maintainer-only history held back by
  `template-manifest.kyri`.
- **`yonder-ww/` (public, projected to `ww`):** Miscellaneous public materials,
  cross-tool adapters, and companion guides for other frontier and open-weight
  AI models that belong in the public seed while keeping the repository root
  calm, concise, and condensed.

When you clone or fork `grain-ww` to grow your own personal Grain tree, every
scrubbed personal folder (`yonder/`, `active-pulp/`, `session-logs/`,
`counsel/`, `expanding-prompts/`, `construction/`) plus local configs
(`nixos/local.kyri`, `CLOCK_CONFIG.kyri`, `PUBLISH_TARGETS.kyri`) spawns
cleanly and idempotently via
[`../context/templates/SEED_SPAWN.kyri`](../context/templates/SEED_SPAWN.kyri)
and [`../tools/fusion/seed_spawn_init.rish`](../tools/fusion/seed_spawn_init.rish)
(while public Calfive project boards live in
[`../active-pulp-ww/`](../active-pulp-ww/README.md)):

```sh
languages/rishi/bin/rishi run tools/fusion/seed_spawn_init.rish .
```

For living naming and marking standards across both public and personal trees,
see [`../docs-geode/api/comlink-tendency.md`](../docs-geode/api/comlink-tendency.md)
and [`../docs-geode/api/stamp-and-name.md`](../docs-geode/api/stamp-and-name.md).

---

## 2. Primary Model Service vs Multi-Model Support

- **Primary model service (root):** **Gemini** is the model service we love
  and actively optimize for right now. Its primary doors stand right at the
  tree root in [`GEMINI.md`](../GEMINI.md), [`.gemini/settings.json`](../.gemini/settings.json),
  and [`llms.txt`](../llms.txt).
- **Multi-model companions (`yonder-ww/models/`):** Builders using **Claude**,
  **Codex**, **Cursor**, or **open-weight models** have dedicated, maintained
  companion guides right here inside [`models/README.md`](models/README.md) so
  every collaborator lands smoothly while the root stays concise!

| Shelf | Audience | Door |
|---|---|---|
| **Multi-Model Desk** | Every agent & editor collaborator | [`models/README.md`](models/README.md) |
| **Frontier CLIs** | Pier & bench terminal agent CLI guides | [`frontier/README.md`](frontier/README.md) |
| **Open Harnesses** | Open-weight provider & harness guides | [`open/README.md`](open/README.md) |
| **Visual Assets** | Alternate monospace logo suites & brand art | [`assets/README.md`](assets/README.md) |
| **Claude** | Claude Code & Anthropic collaborators | [`models/claude/README.md`](models/claude/README.md) |
| **Codex** | OpenAI Codex CLI & IDE collaborators | [`models/codex/README.md`](models/codex/README.md) |
| **Cursor** | Cursor IDE & rules collaborators | [`models/cursor/README.md`](models/cursor/README.md) |
| **Open Models** | Local & open-weight model runners | [`models/open-models/README.md`](models/open-models/README.md) |

---

## 3. Standing Rules for `yonder-ww/`

1. **Public-seed-safe always:** Every file under `yonder-ww/` passes
   `fusion_sow` (`IDENT_CLEAN`, `NO_PERSONAL`) and `ww_seed_link_parity` (`0`
   broken relative links inside the projected `ww` seed tree).
2. **Return home to tree root:** Every page carries top and bottom myofascia
   breadcrumbs back to [`../README.md`](../README.md).
3. **Radiant voice & ASCII discipline:** `0.0%` prose negation, pure 7-bit
   ASCII, and `<= 80` columns on prose lines.

---

**Myofascia Home:** [Tree Root](../README.md) -> [MAP](../MAP.md) ->
[LEXICON](../LEXICON.md) -> [Operator Geode](../docs-geode/README.md) ->
[Glow Rune Atlas](../docs-geode/api/runes/README.md)
