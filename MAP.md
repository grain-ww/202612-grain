# MAP -- Room-by-Room Guide to the Consolidated Grain Tree

**Language:** EN
**Now Stamp:** `20261217.125131` (EST)
**Voice:** Reya / Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- 3-band root map: Core Stack, Public
Workrooms shipped to `ww`, and Private Steward Closets withheld from `ww`)

---

## Band 1 -- Core Stack & Public Doors (Shipped to `ww`)

| Room | Purpose |
|---|---|
| **[`GEMINI.md`](GEMINI.md)** | Root workspace constitution + scoped `GEMINI.md` guides and the **Five Elemental Rule Cards** in [`.gemini/rules/`](.gemini/rules/README.md) |
| **[`LEXICON.md`](LEXICON.md)** | Living vocabulary & Myofascia cross-links (`Modernization`, `Myofascia`, `Glasswall`, `Dancing Friends / Many Weaves`, `Palisade`, Native-6, & Civic terms) |
| **[`languages/`](languages/README.md)** | Grain's system languages: `glow/` (6-pass `Glow Mill` + self-host), `rye/` (native zero-symlink imports + `RYE_PID_SHADOWS=1`), `rishi/` (`grain-ww` CLI), `brix/`, `husk/`, `kyri/`, and `kresfa/` (`.kres` seventh language for Mycelium smart contracts, Orbits `150..152`) |
| **[`modules/`](modules/README.md)** | System-critical TAME faculties (`aurora`, `tally`, `caravan`, `pond`, `crypto`, `kumara`, `comlink`, `vantage`, `amphora`, `blaze`, `harness`, `flare`, `brushstroke`, `resonance`, `market`, `sundial`, `whackatool`, and `apps`), each co-locating pure `.glow` desks in `glow/` |
| **[`libraries/`](libraries/shastra/MULTI_YEAR_BLOOM_SHASTRA_CURRICULUM.md)** | Four-year *Bloom & Shastra* spiral (`shastra/` -- *Tiruppavai*, *Rasamrita*, *Sikshastakam*, *Champu*), `risala/`, `classical-vedic-astrology/`, `civic-ecology/`, `civil-engineering/`, and citizen parcels |
| **[`blazepod/`](blazepod/README.md)** | Two-mode personal RISC-V hardware & OS (`tally-ram` RAM-only `RV64GC` + `tally-vn` airlock), BOM, and [`terrarium/`](terrarium/README.md) (`vantage_mac_live.swift` & `carry-tablet/`) |
| **[`docs-geode/`](docs-geode/README.md)** | Single unified documentation crystal (`tutorials/`, `lessons/`, `architecture/`, `api/`, `operations/`, `runes/`) |
| **[`assets/`](assets/README.md)** | Active Cavalhatriz + psi hero lockups, `whackatool/` mace banner, `grain-logo.svg`, and `press/` (alternate brand suites live in [`yonder-ww/assets/`](yonder-ww/assets/README.md)) |
| **[`context/`](context/README.md)** | Single-stranded style & TAME canons, `SPELLBOOK.md`, `MODEL_ROSTER.kyri`, and `templates/` (`PUBLISH_TARGETS.template.kyri`) |
| **[`skills/`](skills/README.md)** | Installable Agent Skills (`skills.sh` format): compact twins of the house styles, the lexicon, TAME, and the Calfive loop |
| **[`foundations/`](foundations/README.md)** | Timeless architectural, sovereign-custody, post-algebraic cryptography, and biocyclic vegan ecological essays |
| **[`nixos/`](nixos/README.md)** | Declarative NixOS pier closures and [`grain-ww` 5-distro recipes](nixos/grain-ww-packaging/README.md) (`brew`, `nix`, `apt`, `pacman`, `apk`) |
| **[`tools/`](tools/witness/README.md)** | Plain-named Rishi witnesses (`*_witness.rish`), registry parity, and deterministic build scripts |
| **[`gratitude/`](gratitude/README.md)** | Clean-room upstream acknowledgments and full license texts |

---

## Band 2 -- Public Workrooms & Multi-Model Shelf (Shipped to `ww`)

| Room | Purpose |
|---|---|
| **[`active-pulp-ww/`](active-pulp-ww/README.md)** | Public Calfive project boards & roadmaps projected to `ww` (personal boards stay private in `active-pulp/`) |
| **[`active-development-ww/`](active-development-ww/README.md)** | Public Orbit Harvest Ledgers & engineering journal projected to `ww` (personal logs stay private in `active-development/`, spawned from public `.husk` templates) |
| **[`active-designing-2/`](active-designing-2/README.md)** | Living twin of the design room (`active-designing/` rests whole beside it): one page per topic and a perpetuate ledger pinning every elder page |
| **[`active-reviving/`](active-reviving/README.md)** | Compact five-file shelf documenting the *grow-beside-and-revive* discipline |
| **[`external-research/`](external-research/README.md)** | Clean-room external studies and comparative technical surveys |
| **[`mitra-shed/`](mitra-shed/README.md)** | Anuradha/Mitra *Accrete-Keep-Whole* fossil preparation ledger ([`shed-prep.md`](mitra-shed/shed-prep.md)) |
| **[`yonder-ww/`](yonder-ww/README.md)** | Public miscellaneous & multi-model companion shelf (`models/`, `frontier/`, `open/`, `assets/`) projected to `ww`; Gemini stands primary at root |

---

## Band 3 -- Private Steward Closets (Withheld from `ww`)

Every personal clone carries its own local steward rooms kept out of the public
seed (`ww`) by `template-manifest.kyri`. Fresh `grain-ww` clones spawn every
closet below from worked public blueprints in
[`context/templates/README.md`](context/templates/README.md) via
`languages/rishi/bin/rishi run tools/fusion/seed_spawn_init.rish .` (see
[`docs-geode/operations/private-room-templates-and-seed-spawn.md`](docs-geode/operations/private-room-templates-and-seed-spawn.md)):

- `active-pulp/` -- Private steward Calfive boards & personal lexicon (`PRIVATE_LEXICON.md`)
- `aegean/` -- Private Aegean outreach drafts and local loop state
- `construction/` -- Local red-ledger (`REDS.md`), checkpoints, and working itinerary
- `counsel/` -- Private dated counsel pages and operator hints
- `expanding-prompts/` -- Dated model onboarding & expanding prompts
- `session-logs/` -- Structured private session logs (`date/YYYYMMDD/`)
- `yonder/` -- Single cold personal archive at the alphabetical bottom of the tree

---

## Branch Shelf (`ww` Public Remote)

| Branch | Role | Status |
|---|---|---|
| **`main`** & **`gemini-4-neon`** | Active public **Palisade** snapshot refreshed on every `15`th-movement Orbit Close (paired with [`CHANGELOG.md`](CHANGELOG.md) & [`active-development-ww/README.md`](active-development-ww/README.md)) | **Active** |
| **`claude-opus-5-5`** & **`claude-fable-5-2`** | Historical multi-model shelf snapshots from Dec 3-4 preserved for lineage & comparison (paired with [`yonder-ww/models/`](yonder-ww/README.md)) | **Resting snapshot** |
