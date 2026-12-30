# Glow Production Compiler, True Self-Hosting, & Tablecloth-Powered Skate

**Language:** EN
**Stamp:** `20261214.161000` (EST -- ALL 7/7 BLOCKERS B1..B7 CLOSED!)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Silo)
**Style:** Single-Strand Silo (`0.0%` prose negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Living (`Room: checkable` -- **#1 Prepended Calfive Priority** for
Journey 5 / Orbit 51+, projected cleanly to public seed `ww`)
**Myofascia Home:** [Tree Root](../../README.md) ->
[`active-pulp-ww/`](../README.md) -> [Docs Geode](../../docs-geode/README.md) ->
[Glow Rune Atlas](../../docs-geode/api/runes/README.md) ->
[Six-Language Spine](languages-spine-glow-rye-rishi-kyri-brix.md)

---

## 1. Strategic North Star: Writing Production `.glow` Beside `.rye`

Rye (`languages/rye/`) and Glow (`languages/glow/`) now compile `660`
bare-metal bions (`836` confirmations, zero `-lc`, lock-free
`RYE_PID_SHADOWS=1`, native zero-symlink transitive cross-room `--dep`/`-M`
DAG imports). Glow holds a complete `62`-page
[Rune Atlas](../../docs-geode/api/runes/README.md) (`48/48` runes, `0` stage
gaps in `rune-matrix.kyri`) AND a true `Stage-2 == Stage-3` self-hosted
compiler (`stage2_glowc`, `2.00x` faster than Stage-0)!

**This board prepends every dependency holding Glow back** so that inside
Journey 5 we reach **true 1-to-1 authoring parity** -- writing as much
production code in `.glow` as in `.rye` across **Caravan**, **Tally**,
**Tablecloth**, **Crypto**, **Amphora**, **Conifer**, and **Skate / Realidream**
-- and graduating from source-hash sealing to genuine **Stage-1 == Stage-2
self-hosting**.

---

## 2. Honest Dependency Audit: The 7 Blockers Holding Glow Back Today

Measured directly against `languages/glow/` at **Sagittarius `1,569`**
(**ALL `7/7` BLOCKERS `B1..B7` CLOSED ON OREGON BARE METAL** across Bions
`#632..#660`!):

| # | Blocker | Live Bare-Metal Status (at Sagittarius `1,569`) | Confirmed Anchor |
|---|---|---|---|
| **B1** | **Unified Compiler Pipeline (`glowc`)** | **CLOSED!** Single zero-`-lc` `languages/glow/driver/glowc.rye` compiles real `.glow` -> `.rye` -> native ELF in `507 ms` | `#632` (`d60ae69a`) |
| **B2** | **Composite Data Types (`+$`, `$%`, `arr-N`, `@bytes`, `mut-*`)** | **CLOSED!** Structs, enums, `?-`, multi-arm `|%`, fixed arrays `[N]u8`/`[N]u64`, slices `[]const u8`/`[]u8`, `rec.field`, `*T`, & bitwise ops live | `#632`, `#634` (`1c018f8a`), `#645` (`008d0f0a`) |
| **B3** | **Bounded Loops & Traps (`|-` + `/!` Fuel)** | **CLOSED!** Nested fuel-bounded `|-` traps with `break-loop`/`cont-loop` lower into TAME `while` loops with deterministic `error.FuelExhausted` | `#632` (`d60ae69a`), `#645` (`008d0f0a`) |
| **B4** | **Cross-Module Imports (`/-`, `/+`)** | **CLOSED!** Transitive BFS `.glow -> .glow` Sheaf imports (up to `16` deps!) + `languages/glow/std/core.glow` across Caravan & Tablecloth | `#632`, `#636` (`f68acdc4`), `#659` (`90f6b3b5`, `1acf8965`) |
| **B5** | **Ring-0 Metal FFI (`~%`) & Standalone `--emit-exe`** | **CLOSED!** Pure `.glow` compiles with ZERO `.rye` harness into standalone zero-`-lc` ELFs calling `metal_io`, `receipt_sign`, & SHA3-256 across `7` production bions | `#635` (`6c0fb207`), `#638..#644` |
| **B6** | **First-Class Build Cache (`grain-ww glow build`)** | **CLOSED!** Zero-`-lc`, zero-shell `languages/glow/driver/glow_build.rye` caches via SHA3-256 `.glowkey` + `RYE_PID_SHADOWS=1` and defaults to self-hosted `stage2_glowc`! | `#633` (`fc4c522f`), `004d3348` |
| **B7** | **True Stage-1 == Stage-2 == Stage-3 Self-Hosting** | **CLOSED!!** `11`-module pure `.glow` compiler (`stage2_glowc`, `2.00x` faster than Stage-0) confirmed byte-for-byte & SHA3-256 identical (`Stage-2 == Stage-3`) across all `11/11` modules + `285/285` cold-seed pen + `#660` `4,096`-op tamper soak! | `#647..#658` (`9adc445d`), `#660` (`97c43704`) |

---

## 3. Dependency-Ordered Calfive Roadmap (Journey 5 / Orbit 51+)

### Phase 1 -- Unified `glowc` & Composite Data (`Orbit 51`, `1502..1515`)
1. Connect `tokens -> thresh -> trellis -> assay -> pith -> rye_emit` inside
   one zero-`-lc` `languages/glow/driver/glowc.rye` importing shared Ring-0
   `../tally/metal_io.rye` + `../tally/receipt_sign.rye` (**B1**).
2. Add multi-arm `|%` cores, fixed structs (`+$`), byte slices, enums (`$%`),
   `?-` pattern matching, and `=/` typed local bindings (**B2**).
3. Add bounded `|-` traps & fixed-cap iteration proven under `/!` fuel (**B3**).
4. Wire `grain-ww glow build` with `.ryekey` + `RYE_PID_SHADOWS=1` (**B6**).

### Phase 2 -- Cross-Room Sheaf & Caravan/Tally/Tablecloth Parity (`Orbit 52`)
1. Lower `/-` / `/+` Sheaf imports straight into Rye zero-symlink `--dep`/`-M`
   cross-room imports (**B4**).
2. Wire `~%` (`sigcen`) intrinsics directly onto `metal_io`, `receipt_sign`,
   SHA3-256, WOTS+, Caravan `CVN1` frames, and Tablecloth typed rows (**B5**).
3. Author our first **five full bare-metal production bions written in
   `.glow`**: Tally watermark ledger, Caravan frame filter, Crypto Merkle leaf
   verifier, Tablecloth social-graph query kernel, and Conifer motion desk!

### Phase 3 -- True Stage-1 == Stage-2 Self-Hosting (`Orbit 53..54`)
1. Port `glowc`'s lexer, parser, type/bound checker, and `.rye` emitter into
   `languages/glow/compiler/*.glow` (**B7**).
2. Prove true bootstrap fixed point on Oregon metal: Stage-0 (`glowc.rye`)
   compiles `compiler/*.glow` -> Stage-1 binary -> compiles `compiler/*.glow`
   -> Stage-2 binary with byte-identical emitted `.rye` & SHA3-256 parity!

---

## 4. Open Hyperscalable Social SaaS Pattern: Tablecloth + Skate (`skate-ww.com`) + Realidream

Beside the Glow compiler push, **Tablecloth** (`modules/tablecloth/`) anchors
an open, clean-room hyperscalable distributed SaaS pattern for **Skate**
(`skate-ww.com`) and **Realidream** -- inspired by how modern social networks
bootstrap instant social graphs from existing large account bases (such as
Threads bootstrapping from Instagram, or an open pattern any video/creator
platform could adapt cleanly to bootstrap from an existing creator userbase):

| Layer | Grain Modules & `.glow` Role | Hyperscale Distributed Pattern |
|---|---|---|
| **1. Identity Bootstrap** | `modules/kumara/` + OAuth/OIDC attestation bridge | Mint a sovereign Ed25519/WOTS+ `Kumara` identity linked optionally to an upstream account handle so existing followers auto-discover cleanly with portable exit |
| **2. Sharded Relational Graph** | `modules/tablecloth/` + `modules/amphora/` (`#570` MVCC, `#578` B+Tree WAL, `#618` CAS chunks) | Consistent-hash sharded Tablecloth tables (`accounts`, `follows`, `posts`, `replies`, `media_refs`) with immutable append-only log + content-addressed media blobs |
| **3. Hybrid Feed Fan-Out** | `modules/caravan/` (`#625` mux, `#630` codec) + `modules/comlink/` (`#585` LB) + `modules/loop/` (`#624` OTP) | Push fan-out to follower inbox tables for ordinary accounts; pull-merge on read for high-follower creator accounts to prevent hot-shard write amplification |
| **4. Pure Policy & Economics** | Pure `.glow` desks (`/~`, `/$`, `|-`, `?-`, `~%`) | Auditable feed ranking filters, GCRA rate pacing (`#622`), consent/moderation rules, and zero-sum creator patronage clearing (`#623`) written in `.glow` |
| **5. Cross-Device Surface** | `modules/vantage/` Realidream + `modules/brushstroke/` Skate | One deterministic state view rendered across desktop, Carry RLCD tablet, terminal, and web surfaces |

Retiring the `7` elder symlinks inside `modules/tablecloth/` via native Rye
cross-room imports and writing Tablecloth's social-graph query predicates in
`.glow` unites **both goals on one single strand**.

---

## 5. Glow Rune Myofascia

- **Sheaf & Schema Imports:** [`/-` (`fashep`)](../../docs-geode/api/runes/fashep.md),
  [`/+` (`faslus`)](../../docs-geode/api/runes/faslus.md),
  [`/$` (`fasbuc`)](../../docs-geode/api/runes/fasbuc.md), and
  [`/~` (`fassig`)](../../docs-geode/api/runes/fassig.md) drive cross-room
  imports and content-addressed schemas.
- **Data, Cores, & Bounded Traps:**
  [`+$` (`lusbuc`)](../../docs-geode/api/runes/lusbuc.md),
  [`$%` (`buccen`)](../../docs-geode/api/runes/buccen.md),
  [`?-` (`wuthep`)](../../docs-geode/api/runes/wuthep.md),
  [`|%` (`barcen`)](../../docs-geode/api/runes/barcen.md),
  [`|-` (`barhep`)](../../docs-geode/api/runes/barhep.md), and
  [`~%` (`sigcen`)](../../docs-geode/api/runes/sigcen.md) complete Glow's
  production systems vocabulary.

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[`active-pulp-ww/`](../README.md) -> [Docs Geode](../../docs-geode/README.md) ->
[Glow Rune Atlas](../../docs-geode/api/runes/README.md)
