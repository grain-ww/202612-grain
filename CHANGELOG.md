# Changelog

**Language:** EN
**Stamp:** `20261217.125131` (EST -- Orbit `151`, Two-Field Palisade Disclosure)
**Voice:** Kyri
**Style:** Gauge + Radiant (`0.0%` prose negation, pure 7-bit ASCII)
**Status:** Living (`Room: checkable` -- projected cleanly to public seed `ww`)
**Home:** [Tree Root](README.md) &middot; [MAP](MAP.md) &middot;
[Orbit Harvest Ledgers](active-development-ww/README.md) &middot;
[The First Hour](docs-geode/tutorials/the-first-hour.md)

---

## Two Fields, One Honest Record

Grain distinguishes between the **private working pier** and the **public
Palisade seed (`ww`)** so that citizen privacy and public verifiability both
hold at once:

- **Public Seed (`grain-ww/202612-grain`, `main` & `gemini-4-neon`):**
  Publishes on every `15`th-movement Orbit Close as a verified, single-commit
  **Palisade** snapshot (`publish-seed.rish`). Running `git log` on a public
  `ww` clone shows **one clean squashed Palisade commit** per published wave
  (with zero private operator paths, emails, or personal files in history).
  Provenance and continuity travel openly inside the tree itself:
  - **[`active-development-ww/README.md`](active-development-ww/README.md)** --
    chronological **Orbit Harvest Ledgers** (`orbit-126-harvest.md` through
    `orbit-150-harvest.md` and onward) recording every movement, bion, cold-seed
    timing, and Geode crystal added in each 15-movement orbit.
  - **Executable Witnesses & Fusion Closure (`tools/`, `modules/sundial/`):**
    every claim on the front door is backed by live metal witnesses you can
    run on your own CPU inside [The First Hour](docs-geode/tutorials/the-first-hour.md),
    plus deterministic SHA3-256 `fusion_sow` (`IDENT_CLEAN`, `NO_PERSONAL`).
  - **Resting Historical Branch Shelf:** older multi-model snapshots
    (`claude-opus-5-5`, `claude-fable-5-2` from Dec 3-4) stay frozen on the
    public remote as reference shelves (see [`MAP.md`](MAP.md)); active work
    lives on `gemini-4-neon` and `main`.
- **Private Working Pier (personal operator field, withheld from `ww`):**
  Every individual movement commit on the private working branch carries a
  full GPG signature, chronological stamp, and sign prefix (`Aries` through
  `Orbit Close`), accompanied by local operator session logs withheld by
  `template-manifest.kyri`.

## On Versions

Grain uses monotonic chronological stamps (`YYYYMMDD.HHMMSS` -- later is
always a larger number, zero semver guesswork; see
[`docs-geode/api/chronological-versioning.md`](docs-geode/api/chronological-versioning.md))
and stands in its **`incense`** stewardship watch. When tagged public releases
cut, each release tag anchors both a clean Palisade snapshot and its signed
Orbit Harvest Ledger.

*May the record stay honest, and may every claim be runnable on your own metal.*
