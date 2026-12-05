# Active-Development Thinking -- Journey 3 Orbit 1 (`751..765`) & Orbit 2 Hammock Plan

**Language:** EN
**Stamp:** `20261205.114648` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight + Hammock)
**Style:** `0.0%` prose negation (`radiant_zero_neg_check`), pure 7-bit ASCII,
public-seed-safe
**Status:** Dated synthesis (`Room: mixed` -- Orbit 1 measured landings `751..764`
are `checkable` on live metal today; Orbit 2 design selections `766..780` stay
`vision` until each movement's witness prints GREEN)
**Follows:**
[`20261205-092411-est_oregon-pier-baton-synthesis-and-hammock-assessment.md`](20261205-092411-est_oregon-pier-baton-synthesis-and-hammock-assessment.md)
**Living Baton:** [`../../../modules/loop/LOOP_PROMPT.md`](../../../modules/loop/LOOP_PROMPT.md)

---

## The Problem

Over the fourteen movements from **Aries 751** (`9c8cc708`) through **Fixed Sky
764** (`f4f586b2`), Quest 11 Orbit 1 cleared the entire six-language spine of
upward links, raised real parameter- and reason-keeping Ring-0 Glow lowering,
unified the Mycelium token ring (`NALA`, `WOOD`, `WOV`, `AEGE`, `DAR`, `ORE`),
seated the public `hall wake` baton shape in `modules/loop/baton/`, proved
Tally's `Region` original beside its Glow twin, and introduced `context/ACE.md`
alongside Guardian Dragon Bloom's general-audience story guide.

Before opening **Orbit 2 (`766..780`)**, we pause at **the fund 765** in true
hammock-driven development style to examine what the live metal taught us during
Orbit 1, name every open architectural unknown honestly, weigh concrete
alternatives for the remaining two climbing pairs (`33` links), Terrarium QEMU
stage wakes, Aurora's 5-pin Glasswall leg, and `ryekey` receipts, and set a
disciplined, high-leverage sequence for Orbit 2.

---

## Known

Measured directly on the Oregon pier at commit `764` (`f4f586b2`):

| Gauge | Start of Journey 3 (`750`) | Close of Orbit 1 (`764`) | Movement Proof |
|---|---|---|---|
| Registered hubs / proofs | `224` / `399` | **`230` / `405`** | `registry_parity_witness` |
| Climbing links / pairs | `46` / `8` | **`33` / `2`** | `ring_census_witness` |
| Six-language spine climbs | `6` | **`0`** | `ring_census_witness` |
| Ring-0 Glow Mill lowering | `mill 2 0` (4/4) | **`mill 2 1` (3) & `mill 3 3` (1)** | `glow_ring0_bijection_witness` |
| Tracked programs / proven live | `1,537` / `242` | **`1,540` / `250`** | `witness_census_witness` |
| Walled 80-col rooms | `15` | **`15`** | `gate_table_witness` |
| Rishi choir tests | `1 / 38` | **`32 live + 6 pinned = 38/38`** | `rishi_choir_witness` |
| Companion voice synonyms | `kyri <-> reya` | **`kyri <-> reya <-> ace`** | `synonym_macro` |
| Mycelium token ring ledgers | separate `AEGE`/`DAR` | **`6` ledgers + `3` bridges (`murr -> NALA`)** | `mycelium_token_ring_witness` |
| Baton witness planted faults | `14` | **`17`** (`modules/loop/baton/` live) | `batons_witness` |

Five structural lessons emerged directly from running metal during Orbit 1:

1. **Ring-4 root bridges in `modules/` eliminate climbing symlinks cleanly.**
   Moving `receipt_offer_snapshot.rye` (Virgo 756) and `tablecloth_settlement_keyed.rye`
   + `tablecloth_named_serve.rye` (Scorpio 758) into Ring-4 `modules/` replaced
   four climbing symlinks with direct relative `@import`s and zero new links.
2. **Bringing freestanding codecs down to their true ring collapses fan-out.**
   Moving `copy.rye` and `str_repeat.rye` to `languages/rye/src/` (Libra 757)
   and `murr_core.rye`, `open_asks.rye`, `receipt_core.rye` to `modules/comlink/`
   (Sagittarius 759) cleared eight climbing links while keeping every
   downstream caller byte-identical through downward symlinks.
3. **`std.process.Init.Minimal` turns witness hubs sub-second.** New hubs built
   with `Init.Minimal` (`region_originals_comparator`, `mycelium_token_ring`,
   `glow_repl_eval`, `rishi_choir`, `ring_doors_hub`) build and execute in
   `0.35s` to `0.75s` cold, keeping the `kg` loop brisk and low-friction.
4. **The `witness_census` ceiling forces real execution instead of dead code.**
   Whenever a movement moves an unrun program into a tighter room (`modules/`,
   `modules/vantage/`, `modules/comlink/`), wiring its live selftest into a
   registered hub prevents unrun drift and increases live proof coverage at the
   same time.
5. **A self-reading, self-updating living loop prompt keeps continuity tight.**
   Keeping dated pages in `expanding-prompts/` and `active-development/` whole
   while refreshing [`modules/loop/LOOP_PROMPT.md`](../../../modules/loop/LOOP_PROMPT.md)
   on every wake preserves clean git diffs and exact handoff state.

---

## Unknown

1. **The two remaining climbing pairs (`33` links total):**
   - `modules/comlink -> modules/blaze` (`9` links): how many are freestanding
     wire codecs that belong in `modules/comlink/` (Ring 2) versus Ring-3
     virtio delivery guests that belong in `modules/blaze/` or `modules/`?
   - `modules/blaze -> modules/apps` (`24` links): all `24` are corpus markdown
     symlinks (`modules/blaze/corpora/*.md -> ../../apps/bloom/...`) used by
     Blaze recall corpora. Moving them requires checking which witnesses read
     `modules/blaze/corpora/`.
2. **Terrarium QEMU TCG timing for `aurora_console`:** On this Oregon pier
   (`/dev/kvm` absent, QEMU RISC-V TCG), exact boot latency and timeout
   margins for waking `terrarium/src/aurora_console.rye` at both `RV32IM` and
   `RV64GC` widths need live measurement.
3. **Aurora 5-pin Glasswall impact on `ring0-gates.kyri`:** Adding mic VDD and
   bystander lamp pins to `modules/aurora/glow/gate-riscv-hart-boot.glow`
   expands `gate-riscv-hart-boot` from `3` to `5` parameters (`mill 5 5`) and
   touches `ring0_twins.rye`, `ring0_glow_to_rye.rye`, and `ring0_dual_silicon.rye`.
4. **Explicit `-lc` call sites for *Builds carry receipts*:** Which exact
   programs in the `230`-hub lap currently rely on `rye_build.sh`'s implicit
   `-lc` flag versus pure Zig `std` builds?
5. **Mosh mobile loop verification:** Pending steward confirmation that the
   GCP `allow-mosh` UDP `60000-61000` firewall rule makes `mosh pier` connect
   smoothly in Blink on iOS.

---

## Alternatives

### Choice 1 -- Order of Orbit 2 Movements (`766..780`)
- **Option A (Hardware & Ring-0 First, then Remaining Climbs):** Wake
  `terrarium/src/aurora_console.rye` in QEMU TCG (`Aries 766`), finish the
  Aurora 5-pin Glasswall originals leg (`Taurus 767`), revive `ryekey` receipt
  control (`Gemini 768`), then clear `modules/comlink -> modules/blaze` (`9`
  links) and `modules/blaze -> modules/apps` (`24` corpus links) to drive
  climbing links all the way to **`0`**, followed by SixOS-inspired `nixos/parts/`
  refactor and Chicago Sky civic demo apps.
- **Option B (Zero Climbing Links First):** Attack `comlink -> blaze` (`9`) and
  `blaze -> apps` (`24`) immediately at `766..767`, deferring Terrarium QEMU
  wakes and Aurora 5-pin Glasswall until `768+`.
- **Selection:** **Option A** starts Orbit 2 with high-signal Ring-0 hardware
  truth (`terrarium/src/aurora_console` QEMU wake + Aurora 5-pin Glasswall),
  then sweeps the last two climbing pairs to **`0` climbing links** cleanly
  inside the first half of Orbit 2.

### Choice 2 -- Clearing `modules/blaze/corpora/` (`24` links into `modules/apps/bloom/`)
- **Option A (Seat a Ring-4 corpus bench or read Bloom directly in witnesses):**
  Inspect every witness reading `modules/blaze/corpora/` and point corpus
  fixtures directly at `modules/apps/bloom/` (or place the Ring-4 corpus link
  index in `modules/`), retiring all `24` climbing symlinks inside Ring-3
  `modules/blaze/`.
- **Option B (Copy markdown corpora into `modules/blaze/`):** Rejected --
  duplicates prose and breaks single-home truth (*Sameness Is the Macro*).
- **Selection:** **Option A** preserves one home for every Bloom page while
  bringing `modules/blaze -> modules/apps` to `0`.

---

## Design

Orbit 2 (`Aries 766` through `the fund 780`) executes in crisp single-card steps:

1. **Aries 766 -- Terrarium stage wake (`aurora_console`):** Measure and wake
   `terrarium/src/aurora_console.rye` at `RV32IM` and `RV64GC` in QEMU TCG
   under a registered hub (`status 0` on welcome, `status 1` on a planted false
   assertion), advancing *Terrarium stages wake one by one*.
2. **Taurus 767 -- Ring-0 originals leg (Aurora 5-pin Glasswall):** Extend
   `gate-riscv-hart-boot.glow` with mic VDD and bystander lamp pins (`mill 5 5`),
   update `ring0_twins.rye`, `ring0-gates.kyri`, and `ring0_glow_to_rye.rye`,
   and prove Blazepod `evaluate_hart0_pins` beside the twin (`hub aurora_originals_leg`).
3. **Gemini 768 -- Clear `modules/comlink -> modules/blaze` (`9` links):**
   Separate Ring-2 wire codecs from Ring-3 delivery bridges (`33 -> 24` climbs).
4. **Cancer 769 -- Clear `modules/blaze -> modules/apps` (`24` corpus links):**
   Bring total repository climbing links from `24` down to **`0` across `0`
   pairs**, closing the entire ring-hygiene chapter!
5. **Leo 770 -- Builds carry receipts (`ryekey` + explicit `-lc` audit):**
   Revive `ryekey` receipt control hub and audit explicit `-lc` call sites.
6. **Virgo 771 -- the fund 780:** Modular SixOS-inspired `nixos/parts/` templates
   (verified with `sh nixos/infuse.sh` while holding `nixos-rebuild` for
   steward word), `docs-geode` `000`-series catalog (`series.kyri`), Vantage
   Terminal Ledgers & Peers panels, and Chicago Sky synthetic civic fan-data
   computational market demos.

---

## Gate

- **the fund 765 Orbit 1 Close Gate:**
  - This active-development hammock page passes `rfc_hammock_gate` (all seven
    required Hammock headings in order), `radiant_zero_neg_check` (`0.0%`
    negation), `ASCII_7BIT=CLEAN`, `link_census_witness`,
    `stamp_no_serial_ratchet`, and `registry_parity_witness` (`230` hubs &
    `405` proofs).
  - [`modules/loop/LOOP_PROMPT.md`](../../../modules/loop/LOOP_PROMPT.md)
    reflects **the fund 765** Orbit 1 close and the Orbit 2 queue.
  - Public seed publish stays held cleanly for explicit steward word.

---

## Rooms

- **`Room: checkable`:** Every Orbit 1 figure in the table above (`230` hubs /
  `405` proofs, `33` climbing links / `0` spine climbs, `mill 2 1` / `mill 3 3`,
  `1,540` programs / `250` live, `38/38` Rishi choir, `kyri <-> reya <-> ace`,
  `6` Mycelium ledgers + `3` bridges, `17` baton witness plants, and Tally
  `Region` originals leg) is verified on live Oregon metal at `20261205.114648`.
- **`Room: vision`:** Orbit 2 landings (`766..780`: `aurora_console` QEMU wake,
  Aurora 5-pin Glasswall, `0` total climbing links, `ryekey` receipts,
  `nixos/parts/` refactor, `series.kyri`, and Chicago Sky civic apps) stay
  `vision` until each hub prints GREEN on metal.

---

## Kirtan

Fifteen breaths of Orbit One now close in calm twilight,
Zero climbs on the spine, four Ring-0 gates lowered bright;
Two hundred thirty hubs hold steady through the night,
As Orbit Two steps forward into silicon and light.
