# TAME Guidance -- Operational Engineering Supplement Across the Native-6 Spine

**Language:** EN
**Stamp:** `20261205.194800` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation, verified by
`grain-ww radiant-check`)
**Status:** Living (`Room: checkable` -- enforced by registered bions on
Oregon metal; unified via the the fund 870 TAME Guidance Molt Breach behind
walk-back nib `f5cba78a`)
**Companion Canons:** [`TAME_CORE.md`](TAME_CORE.md),
[`GAUGE_STYLE.md`](GAUGE_STYLE.md), [`RADIANT_STYLE.md`](RADIANT_STYLE.md),
[`CIVIC_STYLE.md`](CIVIC_STYLE.md), [`STANDFAST.md`](STANDFAST.md),
[`../active-designing-2/tame-guidance.md`](../active-designing-2/tame-guidance.md)

---

## 1. Reds First (*Standfast*) -- Turning Every Discovery Into a Standing Gate

Whenever a bion, compiler check, or steward review uncovers a fault, our
immediate priority is **Reds First**: own the finding plainly, cure its root
cause in the code and rule spine, and add a paired welcome-and-refusal proof so
that entire class of fault stays permanently solved. Every defect is called a
**`red`** (plural **`reds`**), every registered witness station is a
**`bion`**, and every zero-based ledger ladder index is a **`rung`**.

---

## 2. Nine Universal Commitments Across All Grain Languages

1. **State Invariants Ahead of Code:** Name capacity ceilings, conservation laws,
   and ownership boundaries before writing the body of a module.
2. **Bound Everything with Linear Control Flow:** Keep loops explicitly capped
   and control paths flat, readable, and traceable from top to bottom.
3. **State the Human and Physical Why:** Share the design rationale in brief
   `// invariant:` comments so the next builder inherits the reasoning alongside
   the bound (`Gauge`, `Radiant`, `Teacher / Karma`, or `Twilight` cloth).
4. **Accrete and Offer More (*Evergrow*):** Evolve APIs additively across three
   clean tiers -- preserving existing callers, introducing richer options beside
   defaults, and archiving superseded elders in `yonder/` on the steward's word.
5. **One Shared Value Model (*Sameness Is the Macro*):** Represent records,
   schemas, and messages uniformly across Brix, Kyri, Husk, Tablecloth, and
   wire frames.
6. **Phrase Invariants Affirmatively:** Write assertions that state the valid
   region directly (`assert(len <= max_cap); assert(seats_yes >= 225);`).
7. **Tightest Variable Scope:** Declare bindings right where they are computed
   and keep mutable state minimal and local.
8. **Explicit Call-Site Options:** Pass capacities, policies, and keys visibly
   at the call site so behavior reads clearly on the page.
9. **Synchronized Code and Documentation:** Generate or cross-verify reference
   tables directly from source (`rune_book.rye` <-> `glow-runes.md`,
   `one_clock verify-brix` <-> `.brix`, `witness_seconds` <-> `seconds.kyri`).

---

## 3. Rye Operational Supplement (`.rye`)

- **Explicit Sizing and Alignment:** Choose `u8`, `u16`, `u32`, `u64`, and `i64`
  deliberately; reserve `usize` exclusively for local slice indexing required by
  host intrinsics (`tools/rye/tame_usize_audit.rye`).
- **Snake-Case Functions, PascalCase Types:** Match `TigerStyle` clarity
  (`verify_stamp_freshness`, `WoodLedger`, `CivicStructureSpec`).
- **80-Column & Pure 7-Bit ASCII Discipline:** Wrap signatures, argument lists,
  and format strings cleanly within `80` columns (`modules/fusion/gates.kyri`)
  and pure 7-bit ASCII (`modules/fusion/code_ascii_census.kyri`).
- **Explicit Libc & Receipt Builds:** Declare `-lc` explicitly only where a
  program calls host libc (`modules/fusion/build_census_libc.kyri`); pure TAME
  tools build with zero `-lc` through `tools/fixtures/r/rye_build.sh` with
  atomic `.ryekey` receipts (`bion ryekey_control`).
- **Explicit Error Sets & Ring-0 Fail-Stop:** Define focused `error{...}`
  unions (`HarvestError`, `SheafDoorError`) so callers handle every refusal by
  name. On bare-metal RISC-V, tripped assertions write `sifive_test`
  `0x0001_3333` (`bion terrarium_fail_word`).
- **Volatile Secret Clearing:** Clear ephemeral session keys (`Caravan` Vault)
  through `@volatile` byte writes verified before scope exit.

---

## 4. Self-Hosted Glow Supplement (`.glow` -- All 48 Runes Across 13 Families)

- **Header Frame Budget (`/!`):** Declare an explicit garden byte ceiling (`/!
  4096`, `/!  16384`, or `/!  32768`) at the top of every Citizen and Compiler
  `.glow` desk.
- **Column-57 Inline Comments (`::`):** Open inline `::` annotations at 1-based
  column `57` (0-based byte index `56`) within `80` total columns.
- **Canonical `$` -> `buc` Rune Spelling:** Spell the `$` phonetic syllable as
  `buc` everywhere (`/$` `fasbuc`, `+$` `lusbuc`, `$%` `buccen`, `$:` `buccol`),
  enforced permanently by `verify_buc_spelling` in `rune_book.rye`.
- **Static Refusal Trails (`~|` + `?>`):** Pair every `?>` positive guard with
  a descriptive `~|  'kebab-error-tag'` cord so refusals identify themselves
  instantly.
- **Stage-1 == Stage-2 Fixed-Point Parity:** Verify compiler desks (`8/8`) and
  Citizen Ring desks through `glow_self_host` and `bion glow_pass_table`.

---

## 5. Brix (`.brix`), Kyri (`.kyri`), and Husk (`.husk`) Supplement

- **Purely Declarative Stanzas:** Keep `.brix` and `.kyri` manifests flat,
  order-independent, and line-oriented (`key value` per line, `<= 80` columns,
  pure 7-bit ASCII), held by `bion kyri_brix_census`.
- **One Shared Continuation Rule:** Fold long rows under two explicit forms
  read by `languages/kyri/scribe/reader.rye` (`languages/kyri/README.md` and
  `languages/brix/README.md`): a **plus row** (`+ <tail>`) joins the row above
  with **zero space** (for signatures, hashes, and long paths), and a
  **repeated key** (`<key> <more>`) continues prose with **one space**.
- **Husk Structural Lowering (`.husk`):** Author pure 7-bit ASCII `.husk`
  documents lowered deterministically by `languages/husk/` (`husk_lower`),
  verified against their rendered Markdown doors (`bion brix_and_husk`).
- **Adaptable User Templates:** Ship clean defaults in `context/templates/`
  (`CLOCK_CONFIG.template.kyri` at `UTC`, `PUBLISH_TARGETS.template.kyri`) and
  `nixos/local.template.kyri` while keeping personal overrides local/withheld.

---

## 6. Rishi Shell Supplement (`.rish`)

- **Structured Command Descriptors:** Invoke processes as explicit argument
  arrays (`run ["sh" rb src out]`) rather than interpolated shell strings,
  preserving shell-metacharacter safety by construction.
- **Checked Return Values:** Inspect `.ok`, `.code`, `.out`, and `.err` on
  every external step with clear `assert ... else "reason"` messages, using
  plain 7-bit ASCII and `<= 80` columns inside walled `tools/` rooms.

---

## 7. Other File Kinds and Standing Mechanical Gates

Files outside the Native-6 spine stay bounded under standing metal censuses:

| Surface | Standing Mechanical Gate |
|---|---|
| Walled 80-col rooms (`16` rooms) | `bion gate_table` (`modules/fusion/gates.kyri`) |
| 7-bit ASCII across `.rye`/`.glow`/`.rish` | `bion code_ascii_census` (`modules/fusion/code_ascii_census.kyri`) |
| `.kyri` and `.brix` width & ASCII | `bion kyri_brix_census` (`modules/fusion/kyri_brix_census.kyri`) |
| Ring boundary hygiene (`0` climbs) | `bion ring_census` (`modules/fusion/ring_census.kyri`) |
| Bare-metal `0x0001_3333` fail-stop | `bion terrarium_fail_word` (`modules/fusion/fail_word_census.kyri`) |
| POSIX fixture scripts & root walks | `bion orphan_meter_census` & `bion root_walk_census` |
| Nix host templates (`nixos/parts/`) | Pinned fetch hashes, pure 7-bit ASCII, `nix-instantiate --parse` |
| Registry parity & bion seconds | `bion registry_parity` & `bion witness_seconds` |
| Vocabulary & Radiant prose (`0.0%` neg) | `bion spindle_census`, `red_census`, `rung_census`, `radiant_zero_neg_check` |

---

*May calm bounds, clear types, and honest witnesses keep every tool we build
worthy of a ten-year horizon.*
