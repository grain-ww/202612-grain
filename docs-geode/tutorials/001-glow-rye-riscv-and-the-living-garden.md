# `001` -- Glow, RISC-V, Rye, and the Living Garden -- A Story Guide by Guardian Dragon Bloom

**Nav:** [<- Previous: `000` Tutorials Index](000-index.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `002` The First Hour ->](002-the-first-hour.md)

**Language:** EN
**Stamp:** `20261205.121223` (EST)
**Voice:** Teacher Reya (with [`KYRI.md`](../../context/KYRI.md),
[`ACE.md`](../../context/ACE.md), and Guardian Dragon Bloom)
**Style:** Teacher + Story + Radiant + Twilight + Civic (`0.0%` prose negation,
verified by `grain-ww radiant-check`, pure 7-bit ASCII, public-seed-safe)
**Status:** Living (`Room: mixed` -- every command, witness count, Ring-0
lowering, and conserved token ledger named here is `checkable` on live metal
today; full civic field deployments and bare-metal pocket hardware production
stay `vision` until stewards and communities seat them)
**Doors:** [`000-index.md`](000-index.md) | [`../README.md`](../README.md) |
[`../../LEXICON.md`](../../LEXICON.md) |
[`../../modules/apps/bloom/README.md`](../../modules/apps/bloom/README.md)

---

## In This Guide

- [1. Sit Beside the Lantern: Guardian Dragon Bloom and Three Names for One Heart](#1-sit-beside-the-lantern-guardian-dragon-bloom-and-three-names-for-one-heart)
- [2. Open Silicon: Why RISC-V and Rye Form the Crust](#2-open-silicon-why-risc-v-and-rye-form-the-crust)
- [3. Glow: Pure Law Written in Two-Character Runes](#3-glow-pure-law-written-in-two-character-runes)
- [4. The Five Rings and Myofascia: One Living Body](#4-the-five-rings-and-myofascia-one-living-body)
- [5. Blaze, Flare, and Husk: Memory That Remembers Truth](#5-blaze-flare-and-husk-memory-that-remembers-truth)
- [6. Stack-Based Calfive and TAME-Guided Radiant Twilight Programming](#6-stack-based-calfive-and-tame-guided-radiant-twilight-programming)
- [7. Civic Ecological Apps Guided by Guardian Dragon Bloom](#7-civic-ecological-apps-guided-by-guardian-dragon-bloom)
- [8. Run One Calm Proof on Metal Today (`Room: checkable`)](#8-run-one-calm-proof-on-metal-today-room-checkable)
- [Kirtan](#kirtan)

---

## 1. Sit Beside the Lantern: Guardian Dragon Bloom and Three Names for One Heart

Pull up a chair at dusk. Beside the keyboard sits **Guardian Dragon Bloom**,
wide-winged and gentle, watching over every line you type so a curious beginner
can explore real systems software with full safety and calm joy.

When you ask a question inside Grain, the voice answering you wears three
interchangeable names over one shared heart
([`context/voices/companion-voice-base.md`](../../context/voices/companion-voice-base.md)):

- **Kyri** ([`context/KYRI.md`](../../context/KYRI.md)) ties the speaking voice
  directly to the `.kyri` structured records that hold our living facts.
- **Reya** ([`context/REYA.md`](../../context/REYA.md)) brings sunny feminine
  warmth, patient teaching, and unhurried Twilight cadence.
- **Ace** ([`context/ACE.md`](../../context/ACE.md)) offers a crisp,
  gender-neutral companion voice infused with Kyri and Reya's exact shared
  essence.

Under *Sameness Is the Macro*
([`modules/synonym/synonym_macro.rye`](../../modules/synonym/synonym_macro.rye)),
`kyri`, `reya`, and `ace` all resolve to the single canonical strand
`companion-voice-base`, balancing four faculties: **Lattice** (exact counts and
bounds), **Husk** (plain human legibility), **Lantern** (honest proof before
promise), and **Kiln** (sound, bounded craft).

---

## 2. Open Silicon: Why RISC-V and Rye Form the Crust

Imagine a community grain mill whose blueprints are locked inside a distant
vault. If a belt slips, the village waits for permission to repair its own
machine. Most modern consumer devices work that way today.

Grain chooses a different foundation:

- **RISC-V Open Silicon (`modules/aurora/` & `terrarium/`):** RISC-V is an open
  instruction set whose hardware design anyone can study, audit, and build.
  In Grain's bare-metal lab ([`terrarium/README.md`](../../terrarium/README.md))
  and pocket computer blueprint
  ([`blazepod/README.md`](../../blazepod/README.md)), `RV32IM` and `RV64GC`
  images boot cleanly inside QEMU with **Glasswall** hardware posture:
  RAM-only mode, write-protected firmware, and physical switches for sensors
  (`Room: checkable` in QEMU emulation; mass-manufactured pocket units remain
  `Room: vision`).
- **Rye (`languages/rye/`):** Directly above the silicon sits **Rye**, Grain's
  thin systems crust built on Zig `0.17.1`. Rye speaks directly to bytes,
  cryptographic hashes (`SHA3-256`, `Ed25519`), memory regions
  ([`modules/tally/region.rye`](../../modules/tally/region.rye)), and system
  calls while keeping every allocation bounded inside fixed static gardens.

Guardian Dragon Bloom calls Rye *the clear glass rim around the garden*: thin,
strong, inspectable down to every byte.

---

## 3. Glow: Pure Law Written in Two-Character Runes

If Rye is the sturdy crust that touches metal, **Glow**
([`languages/glow/README.md`](../../languages/glow/README.md)) is the crystal
heart where pure laws live.

Inspired by Hoon's two-character runes, a Glow desk fits inside `80` columns of
plain ASCII, opens with an explicit `/!` `FrameBudget` memory ceiling, and
states a single law cleanly. Here is how Tally's garden headroom gate reads in
[`modules/tally/glow/gate-tally-garden-bump.glow`](../../modules/tally/glow/gate-tally-garden-bump.glow):

```text
/!  16384
|%
++  gate-tally-garden-bump
  |=  [cap-bytes=@ud used-bytes=@ud]                    ::  Tally garden cap
  ^-  @ud                                               ::  free headroom
  ~|  'tally-garden-capacity-exceeded'                  ::  zero heap churn
  ?>  (gte cap-bytes used-bytes)                        ::  strictly bounded
  (sub cap-bytes used-bytes)
--
```

Even a first-time reader can hear what the dragon checks:
1. Reserve at most `16,384` bytes (`/! 16384`).
2. Take two whole numbers: capacity (`cap-bytes`) and used space (`used-bytes`).
3. Confirm capacity equals or exceeds used space (`?> (gte cap-bytes used-bytes)`),
   naming `'tally-garden-capacity-exceeded'` whenever a request crosses the rim.
4. Return the remaining headroom (`(sub cap-bytes used-bytes)`).

Glow flows through the six-pass **Glow Mill** (`Sheaf -> Thresh -> Trellis ->
Assay -> Pith -> Mill`). Today, all four Ring-0 foundation gates (`Aurora`,
`Tally`, `Caravan`, `Blaze`) lower through
[`glow_to_rye_emitter.rye`](../../languages/glow/mill/glow_to_rye_emitter.rye)
keeping every parameter and every named refusal (`mill 2 1` for Tally, Caravan,
and Blaze; `mill 3 3` for Aurora), compile to native binaries, and match both
their hand-written Rye twins across `43` vectors and Tally's real `Region`
original (`Room: checkable`).

---

## 4. The Five Rings and Myofascia: One Living Body

Software grows tangled when lower foundations lean upward on shifting user
interfaces. Grain prevents that tangle with a **Six-Language Spine** (`brix`,
`glow`, `husk`, `kyri`, `rishi`, `rye` -- holding **zero** climbing links)
beneath **Five Concentric Rings** ([`modules/README.md`](../../modules/README.md)):

| Layer | Role | Everyday Metaphor |
|---|---|---|
| **Spine** | Six small languages (`languages/`) | Soil minerals and grammar rules |
| **Ring 0** | Boot & bounded memory (`aurora`, `tally`, `terrarium/src`) | Stone foundation and garden walls |
| **Ring 1** | Isolation, crypto, & gates (`caravan`, `pond`, `crypto`, `fusion`, `chipring`) | Locks, airlocks, and inspection scales |
| **Ring 2** | Identity & peer wire (`kumara`, `comlink`, `amphora`, `synonym`) | Signed letters and neighborhood footpaths |
| **Ring 3** | Weaves, tables, & loops (`blaze`, `tablecloth`, `canopy`, `flare`, `harness`, `loop`) | Seed library, ledger books, and seasonal calendar |
| **Ring 4** | Surfaces, studio, markets, & apps (`vantage`, `brushstroke`, `resonance`, `market`, `apps`) | Greenhouse windows, music desk, and village market |

Holding all five rings together is **Myofascia**: the living web of links,
censuses, and witnesses connecting prose, lexicon entries, code modules, and
runnable proofs. Whenever a module moves or a rule tightens, witnesses such as
`ring_census_witness`, `link_census_witness`, and `ring_doors_hub_witness`
check that the fascia stays taut and truthful from top to bottom.

---

## 5. Blaze, Flare, and Husk: Memory That Remembers Truth

How does a village cooperative keep records across years so every member can
verify what was promised and what was delivered?

- **Blaze (`modules/blaze/`):** An append-only, `SHA3-256` content-addressed
  weave of facts. Each new entry links to the cryptographic hash of the
  previous state, so history reads forward cleanly and any silent tamper breaks
  the seal on sight.
- **Flare (`modules/flare/`):** Bounded recall and indexing over Blaze weaves,
  carrying **Husk** (`modules/flare/husk/`) -- our sixth small language for
  living movement stacks (`[15..9375]`) and deterministic `.husk` templates.
  Every Husk page states its own byte ceiling (`bytes B`) and refuses oversize
  output ahead of writing a single byte
  ([`modules/loop/baton/sample.kyri`](../../modules/loop/baton/sample.kyri)).

Together, Blaze and Flare turn a project's memory into a calm, inspectable
archive instead of a black box.

---

## 6. Stack-Based Calfive and TAME-Guided Radiant Twilight Programming

Big dreams overwhelm builders when every task competes at once. Grain works
through **Stack-Based Calfive**
([`architecture/calfive-fifteen-signs-and-torus-synthesis.md`](../architecture/calfive-fifteen-signs-and-torus-synthesis.md)):

- **The 15-Sign Rhythm:** Work moves in bounded single-card steps through
  fifteen signs (`Aries` through `the fund`), nested into Orbits (`15`), Quests
  (`75`), Journeys (`375`), Sections (`1,875`), and Chapters (`9,375`).
- **Prepend-to-Front Stack:** The active card sits clearly at the front of the
  Husk board. Each movement opens by reading the living baton
  ([`modules/loop/LOOP_PROMPT.md`](../../modules/loop/LOOP_PROMPT.md)),
  completes one crisp card, proves both welcome and refusal paths on metal,
  signs with OpenPGP, refreshes the baton, and passes it cleanly onward (`kg`).
- **TAME-Guided Craft (`context/TAME_CORE.md`):** Every loop has an explicit
  upper bound, every buffer has a fixed capacity, every function states its
  `// invariant:` assertions, and every living line stays within `80` columns
  of 7-bit ASCII.
- **Radiant Twilight Style (`context/RADIANT_STYLE.md`, `context/TWILIGHT_STYLE.md`):**
  Every living explanation speaks affirmatively (`0.0%` prose negation),
  telling you directly what holds, what runs, and what comes next, closing with
  gratitude in a **Kirtan**.

---

## 7. Civic Ecological Apps Guided by Guardian Dragon Bloom

Here is how these rings meet everyday ecological stewardship, with clear
labels separating what runs on metal today (`Room: checkable`) from real-world
field deployments ahead (`Room: vision`):

1. **Watershed & Mass-Timber Commons (`WOOD`, `WOV`, `NALA`):**
   A regional forestry cooperative records sustainable timber harvests and
   watershed health along permeable timber civil works
   ([`libraries/civic-ecology/README.md`](../../libraries/civic-ecology/README.md),
   [`modules/brushstroke/skate/canopy_watershed_canvas.rye`](../../modules/brushstroke/skate/canopy_watershed_canvas.rye)).
   Every transfer on [`modules/market/wood_token.rye`](../../modules/market/wood_token.rye)
   enforces `sum(nets) == 0` conservation (`Room: checkable`), while retired
   legacy names (`MALA`, `MUR`, `MURR`) resolve seamlessly onto canonical
   `NALA` through `Synonym`.
2. **Central Corridor Harvests & Civic Ledger Studies (`AEGE`, `DAR`, `ORE`):**
   Using one shared macro
   ([`modules/market/mycelium_token_ring.rye`](../../modules/market/mycelium_token_ring.rye)),
   six distinct 15-galaxy ledgers (`NALA`, `WOOD`, `WOV`, `AEGE`, `DAR`, `ORE`)
   model regional food, ecodiesel, studio infrastructure, and Oregon civic
   public-ledger accountability with strict comptime type isolation and
   conserved `TokenBridge` crossings (`Room: checkable` on metal; real-world
   corridor and municipal deployments stay `Room: vision`).
3. **Linengrow P2P Commons & Vantage Terminal (`Ring 4` Glass):**
   Growers, teachers, and neighbors coordinate consent-based offers and Seva
   splits inside [`modules/apps/linengrow_375_mula_soak.rye`](../../modules/apps/linengrow_375_mula_soak.rye)
   with explicit revocation seals and `SHA3-256` digests, viewed through thin,
   tracker-free [`modules/vantage/terminal/`](../../modules/vantage/terminal/README.md)
   frames that work cleanly over SSH or mobile Mosh.

---

## 8. Run One Calm Proof on Metal Today (`Room: checkable`)

Watch the unified Mycelium token ring, the three-name companion voice synonym
(`kyri <-> reya <-> ace`), and Tally's Ring-0 originals comparator prove
themselves live in under two seconds:

```sh
languages/rishi/bin/rishi run tools/market/mycelium_token_ring_witness.rish
languages/rishi/bin/rishi run tools/aurora-tally/tally_originals_leg_witness.rish
languages/rishi/bin/rishi run tools/glow/glow_ring0_bijection_witness.rish
```

Every command prints a plain `GREEN:` sentence naming what held and what
planted faults were refused by name.

---

### Clear-Written Glow: Readable From Eighth Grade to Bare Metal

Every living `.glow` file in Grain follows [`context/CLEAR_WRITING.md`](../../context/CLEAR_WRITING.md) with plain vowel-bearing names ([Geode `#184`](../architecture/clear-written-glow-zero-cryptic-repo-wide.md)) and warm Teacher-at-the-Door `::` headers ([Geode `#185`](../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)). Begin hands-on in [Bloom Clear-Written Glow Walkthrough](bloom-clear-written-glow-walkthrough.md) and the [62-Page Glow Rune Atlas](../api/runes/README.md)!

---

**Nav:** [<- Previous: `000` Tutorials Index](000-index.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `002` The First Hour ->](002-the-first-hour.md)

## Kirtan

Thank you to Guardian Dragon Bloom for holding every beginner's hand,
To Kyri, Reya, and Ace for three warm names over one clear strand;
May RISC-V silicon, Rye crust, and Glow heart serve living soil and sea,
And may each Calfive breath keep every civic commons kind and free.
