# The Rye Crust and the Glow Heart -- where each ring of modules splits

**Language:** EN
**Stamp:** `20261201.154447` (EST)
**Voice:** Kyri
**Style:** Gauge with Teacher warmth, Radiant (`0.0%` prose negation,
verified by `grain-ww radiant-check`)
**Status:** Living (`Room: mixed` -- the module paths, the desk counts, and
the six named files that stand are checkable today; each planned desk is
vision)
**Source:** the module-ring section of the elder Glow board, a project page of
the work tree (the folder `20261114-224402_glow-mill-and-ring-rearchitecture`
under `active-husk/`). That section proposed the split on `20261114`; this page
reads every name of it against the tree on `20261201` and keeps what stands
apart from what waits.

---

## The Bright Line

Every module of Grain splits along one line, and each side keeps what it does
best:

- **Rye (`*.rye`) owns the thin metal crust:** boot assembly, Tally memory
  regions, hardware timers, window and audio callbacks, raw UDP and virtio
  rings, SIMD inner loops, and constant-time crypto primitives.
- **Glow (`*.glow` plus the module `.brix`) owns the pure domain heart:** wire
  schemas, policy gates, accounting ledgers, protocol state machines, layout
  reducers, and studio session graphs. A pure heart gains replay that stays
  deterministic, portability across RV32IM and RV64G, proofs of termination
  and memory, and plain legibility for Flare.

Across the 21 top-level rooms of the board's table (each counted with the
rooms nested inside it), 15 hold Glow desks today: 136 desks beside 1,679 Rye
files. The sections below say which desks the board named, which of them
stand, and which wait.

---

## Two Ladders, Side by Side

The elder board numbers six rings, and
[`modules/README.md`](../../modules/README.md) numbers five. Both stand as
written, and this page keeps the elder numbers because they describe the
split. Each section names the tree rings beside the elder one. Which ladder the
Glow ring witnesses follow is an open question that waits for the project
owner.

| Elder ring | Elder name | Tree ring of `modules/README.md` |
|---|---|---|
| 0 | Bedrock | 0 (`aurora`, `tally`) and 1 (`crypto`); `rye` is a language |
| 1 | Composition and Records | languages (`brix`, `kyri`); `bat` rests in `yonder/` |
| 2 | Storage and Crossing | 2 (`amphora`) and 3 (`blaze`, `tablecloth`) |
| 3 | Identity, Wire, and Market | 2 (`kumara`, `comlink`) and 4 (`market`, `apps`) |
| 4 | Supervision and Enclave | 1 (`caravan`, `pond`); `terrarium` sits at the root |
| 5 | Surface, Studio, and Civic | 3 (`flare`) and 4 (`brushstroke`, `resonance`, `sundial`) |

---

## Bedrock (elder ring 0)

Tree rings 0 and 1. The metal comes first here.

- `rye` (`languages/rye/`): 118 Rye files, the compiler itself.
- `tally` (`modules/tally/`): 18 desks beside 18 Rye files; for example
  `gate-tally-arena-bump.glow` checks the bounded bump garden.
- `aurora` (`modules/aurora/`): 9 desks beside 12 Rye files; for example
  `gate-riscv-hart-boot.glow` checks the hart-0 boot.
- `crypto` (`modules/crypto/`): 96 Rye files and 0 desks so far.

The board assigns this ring wholly to Rye (the compiler, the allocators, hart
boot, and the hash and cipher primitives) and plans parity-witnessed intrinsics
(`sha3_256`, `aead_seal`, `ed25519_verify`) that Glow can call. The Rye half
stands in the files above, and the small bound-checking desks of `tally` and
`aurora` sit beside it. The intrinsic door is vision.

## Composition and Records (elder ring 1)

The languages that hold the tree's data. All three rooms of the board stand as
languages or as a resting archive.

- `brix` (`languages/brix/`): 1 Rye file.
- `kyri` (`languages/kyri/`): 5 Rye files, 4 of them in `scribe/`.
- `bat` rests in `yonder/bat/` with its handoff templates; the
  [module audit](module-ring-and-root-audit.md) tells the story.

Planned and waiting: `gate-brix-infuse.glow`, the family of `/$` converters
that runs from `convert-kyri-to-galleon.glow` to `ledgerworks.glow`, and
`gate-scribe-classify.glow`. The ring holds 0 desks today.

## Storage and Crossing (elder ring 2)

Tree rings 2 and 3.

- `blaze` (`modules/blaze/`): 12 desks beside 72 Rye files; the weave desks
  `gate-blaze-weave-step.glow` and `gate-blaze-weave-fields-eq-u32.glow`
  stand.
- `amphora` (`modules/amphora/`): 3 desks beside 12 Rye files, among them
  `fold-amphora-chunk.glow`; `cellar/` rests inside it.
- `tablecloth` (`modules/tablecloth/`): 8 desks beside 17 Rye files; the
  file `store.rye` that the board names stands at
  `modules/tablecloth/store.rye`.

Planned and waiting: `gate-amphora-wire.glow`, `fold-amphora-assembler.glow`,
`fold-blaze-weave.glow`, and `gate-cellar-manifest.glow`. The standing desks
above are the nearest neighbors of those plans and carry their own names.

## Identity, Wire, and Market (elder ring 3)

Tree rings 2 and 4.

- `kumara` (`modules/kumara/`): 6 Rye files (2 in `vault/`) and 0 desks so far.
- `comlink` (`modules/comlink/`): 11 desks beside 151 Rye files;
  `fold-comlink-turn.glow` stands, as the board named it.
- `market` (`modules/market/`): 8 desks beside 48 Rye files, with `mandi/`,
  `settlement/`, and `dimeroll/` inside. `fold-dimeroll-journal.glow` stands,
  as the board named it, beside `fold-wood-mint.glow` and
  `fold-wood-weave.glow`.
- `granary` molted into `loom` on `20261128` (`modules/market/loom/`).
- `mycelium` (`modules/apps/mycelium/`): 101 Rye files and 0 desks so far.

Planned and waiting: `gate-kumara-outfit.glow` and `fold-granary-settle.glow`.

## Supervision and Enclave (elder ring 4)

Tree ring 1, plus the platform shells at the root.

- `caravan` (`modules/caravan/`): 11 desks beside 124 Rye files. The board's
  `mand` lives inside as `custody/` (`mand_ring1.rye` through
  `mand_ring3.rye`, each with a witness) and holds the desk
  `shape-mand-ring-count.glow`.
- `pond` (`modules/pond/`): 6 desks beside 231 Rye files;
  `gate-pond-customs.glow` stands, as the board named it.
- `terrarium` (`terrarium/`): 8 desks beside 54 Rye files, the thin platform
  shells at the root.

Planned and waiting: `fold-caravan-lease.glow` (its nearest standing neighbor
is `gate-vault-lease.glow`) and `fold-mand-override.glow`.

## Surface, Studio, and Civic (elder ring 5)

Tree rings 3 and 4.

- `brushstroke` (`modules/brushstroke/`): 27 desks beside 318 Rye files, with
  `skate/` inside. The nearest neighbors of the planned
  `fold-skate-scene.glow` are `fold-canopy-canvas.glow` and
  `fold-studio-triptych.glow`.
- `resonance` (`modules/resonance/`): 3 desks beside 276 Rye files;
  `fold-resonance-session.glow` stands, as the board named it.
- `flare` (`modules/flare/`): 8 desks beside 13 Rye files, with `lantern/`
  inside; `gate-flare-slice.glow` stands, as the board named it.
- `sundial` (`modules/sundial/`): 2 desks (the quest seal fold,
  `fold-quest-seal.glow`, and the orbit fold) beside 6 Rye files, with
  `basin/` inside.
- `colloquium` (`modules/apps/colloquium/`): 2 desks
  (`fold-colloquium-bill.glow` and `gate-terrarium-horizon.glow`) and 0 Rye
  files.

Planned and waiting: `fold-skate-scene.glow`, `resonance.brix`, and
`gate-sundial-rollup.glow`; the folder `kiln/` waits for its first file.

---

## What Stands and What Waits

The board's table names 54 things: 20 folders and 6 files stand by name today,
12 more folders stand nested, moved, or renamed (each is placed above), and 1
folder and 15 files wait as plan names.

| Reading | Count | Examples |
|---|---|---|
| Stands by name | 26 | `tally/`, `comlink/`, `fold-comlink-turn.glow` |
| Stands nested or renamed | 12 | `mand/` in `caravan/custody/`, `granary/` as `loom/` |
| Waits as a plan name | 16 | `gate-kumara-outfit.glow`, `kiln/` |

Reproduce any count with two commands, for example for `tally`:

```
git ls-files modules/tally | grep -c '\.glow$'
git ls-files modules/tally | grep -c '\.rye$'
```

## Rooms

- **Checkable today:** every module path above, each desk and Rye count (read
  from `git ls-files` on `20261201`), and the six named files that stand.
- **Vision until a witness reads GREEN:** the 16 waiting names, the intrinsic
  door from Glow to the Rye primitives, and the gains that the bright line
  promises (replay, portability, proofs) beyond the desks that stand.

## Kin

- [`modules/README.md`](../../modules/README.md) -- the five rings of the tree
  and what each faculty answers for
- [`module-ring-and-root-audit.md`](module-ring-and-root-audit.md) -- every
  room named plainly, including `bat`, `mand`, and `loom`
- [the Glow mill measured](glow-mill-runes-and-passes-measured.md) -- the
  Glow compiler read by measurement
- [`languages/glow/README.md`](../../languages/glow/README.md) -- the language
  whose desks fill the heart

---

*May every ring keep a thin crust of metal and grow a heart that anyone can
read.*
