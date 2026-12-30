# `012` -- Authoring Production `.glow` Bions (Zero `.rye` Harness)

**Nav:** [<- Previous: `011` Bions on Metal](011-bions-on-metal-registry-laps-and-confirmations.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Tree Root ->](../../README.md)

**Language:** EN
**Stamp:** `20261214.150000` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant + Twilight)
**Style:** Teacher + Radiant + Twilight (`0.0%` prose negation, pure 7-bit
ASCII, `<= 80` cols, public-seed-safe)
**Status:** Living (`Geode #141/141`, `Room: checkable` -- every `.glow` file,
build command, confirmation count, and runtime figure stands live inside our
`275`-bion isolated cold-seed confirmation suite!)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) -> [Tutorials Index](000-index.md) ->
[Bions on Metal (`011`)](011-bions-on-metal-registry-laps-and-confirmations.md) ->
[`glowc` Compiler API](../api/glowc-driver.md) ->
[Glow Rune Atlas](../api/runes/README.md) ->
[Bions & Glow Sovereign Loom](../architecture/bions-and-glow-sovereign-loom.md) ->
[Wilhelm Reich Gratitude](../../gratitude/wilhelm-reich.md) ->
[Alexander Grothendieck Gratitude](../../gratitude/alexander-grothendieck.md)

---

## 1. Seeing the Whole Forest: Pure `.glow` Straight to Bare Metal

When a builder opens a fresh `.glow` file today, they step into a calm,
well-lit room: **zero `.rye` glue harness**, **zero C library (`-lc`)**,
**zero dynamic heap allocation**, and **one cached command**
(`grain-ww glow build <file.glow> -femit-bin=<bin> --emit-exe`) that compiles
pure Glow source straight to a standalone Linux ELF in roughly **`450 ms`**
cold and **`< 5 ms`** on a warm `.glowkey` cache hit.

With gratitude to
**[Wilhelm Reich](../../gratitude/wilhelm-reich.md)** (for the luminous
**bion** unit) and
**[Alexander Grothendieck](../../gratitude/alexander-grothendieck.md)** (for
the house of clear rooms, sheaves, and humble bare-metal **confirmations**),
Orbit `102` delivered **`7`** real production `.glow` bions spanning seven
distinct subsystems plus a self-hosting expressiveness kit (`#645`) and a
7-way Sheaf differential soak (`#646`). Every one of them runs live inside our
`275/275` zero-vendor isolated cold seed.

---

## 2. The Seven Orbit 102 Production `.glow` Bions + Kit & Soak

| Bion | Pure `.glow` Source | Subsystem & Confirmed Invariant | Cold Build |
|---|---|---|---|
| **`#638`** | [`modules/tally/watermark_desk.glow`](../../modules/tally/watermark_desk.glow) | **Tally** bump-watermark garden: monotonic alloc, `push-mark`, exact `rollback-to`, Ed25519 receipt | `446 ms` |
| **`#639`** | [`modules/caravan/frame_filter.glow`](../../modules/caravan/frame_filter.glow) | **Caravan** `CVN1` binary frame filter: magic check, XOR checksum, `lane-route` enum switch | `450 ms` |
| **`#640`** | [`modules/crypto/merkle_leaf.glow`](../../modules/crypto/merkle_leaf.glow) | **Crypto** post-quantum SHA3-256 4-leaf Merkle verifier + constant-time `ct-eql32` tamper check | `455 ms` |
| **`#641`** | [`modules/tablecloth/row_predicate.glow`](../../modules/tablecloth/row_predicate.glow) | **Tablecloth / Skate** 16-shard account hash, `vis-mode` visibility gate, push/pull fan-out lane | `452 ms` |
| **`#642`** | [`modules/vantage/conifer_motion.glow`](../../modules/vantage/conifer_motion.glow) | **Vantage / Conifer** Kakoune selection-first word scan, `sel-span` mutation, collapse algebra | `448 ms` |
| **`#643`** | [`modules/market/patronage_clear.glow`](../../modules/market/patronage_clear.glow) | **Market / Dimeroll** double-entry patronage clearing with exact zero-sum balance conservation | `450 ms` |
| **`#644`** | [`modules/caravan/gcra_pacer.glow`](../../modules/caravan/gcra_pacer.glow) | **Caravan / Skate** GCRA rate pacer: exact burst admission (`4/6`) and post-cooldown recovery | `455 ms` |
| **`#645`** | [`languages/glow/examples/selfhost_kit.glow`](../../languages/glow/examples/selfhost_kit.glow) | **Self-Hosting Kit**: per-arm mutability, nested `|-`, `??`/`?|`/`?.`, `arr-u64-64`, native `++ glow-cli` | `460 ms` |
| **`#646`** | [`languages/glow/examples/orbit102_diff_soak.glow`](../../languages/glow/examples/orbit102_diff_soak.glow) | **7-Way Sheaf Soak**: imports all `7` bions via `/-` and confirms `4,096` seeded invariants in one ELF | `544 ms` |

---

## 3. Anatomy of a Standalone Production `.glow` Bion

Every standalone `.glow` bion follows five crisp, `<= 80`-column building
blocks:

1. **Frame Budget & Sheaf Imports
   ([`/!` (`fas`)](../api/runes/families/fas.md),
   [`/-` (`fashep`)](../api/runes/fashep.md),
   [`/+` (`faslus`)](../api/runes/faslus.md)):**
   Declare the module's byte ceiling (`/! 32768`) and import Ring-0 metal
   (`metal_io`, `receipt_sign`) or sibling `.glow` modules cleanly with zero
   symlinks.
2. **Static Shapes
   ([`+$` (`lusbuc`)](../api/runes/lusbuc.md),
   [`$%` (`buccen`)](../api/runes/buccen.md)):**
   Define fixed records (`+$ gcra-state [...]`), tagged enums (`$% vis-mode
   [...]`), fixed byte or integer gardens (`arr-256`, `arr-u64-64`), pointers
   (`mut-T`, `ptr-T`), and module-qualified types (`wm.wm-ledger`).
3. **Cooperating Core & Arms
   ([`|%` (`barcen`)](../api/runes/barcen.md),
   [`++` (`luslus`)](../api/runes/luslus.md),
   [`|=` (`bartis`)](../api/runes/bartis.md),
   [`^-` (`kethep`)](../api/runes/kethep.md)):**
   Group pure helper arms inside `|% ... --`. Per-arm mutability analysis
   (`is_mutated_in_arm`) infers `const` vs `var` locally inside each arm so
   sibling arms reuse short loop indices (`i`, `j`, `pos`) freely.
4. **Structured Control & Named Refusals
   ([`|-` (`barhep`)](../api/runes/barhep.md),
   [`~|` (`sigbar`)](../api/runes/sigbar.md),
   [`?>` (`wutgar`)](../api/runes/wutgar.md),
   [`?-` (`wuthep`)](../api/runes/wuthep.md)):**
   Fuel-bounded `|- <limit> <cond> ... |.` loops nest cleanly with structured
   `?? <cond> ... ?| ... ?.` blocks, `break-loop`, `cont-loop`, and early `ret`.
   Every `~| 'error-tag'` + `?>` guard lowers straight into `GlowError`.
5. **Zero-Libc Entrypoint & Ring-0 Receipt
   ([`~%` (`sigcen`)](../api/runes/sigcen.md)):**
   Name your entry arm `++ glow-main` (zero-arg) or `++ glow-cli` (`argc`,
   `a1`, `a2`, `a3`), format zero-heap receipts via `copy-bytes`, `put-ch`,
   and `put-u64`, and seal an Ed25519 signature via `rsign.write_signed_receipt`.

---

## 4. Build, Confirm, and Inspect Inside Conifer (`grain-ww con`)

Run any production `.glow` bion from the repository root:

```sh
# 1. Build a pure .glow bion straight to a zero-libc native ELF
./tools/.build/grain-ww glow build modules/caravan/gcra_pacer.glow \
  -femit-bin=/tmp/gcra_pacer --emit-exe

# 2. Confirm static zero-libc linkage and execute
ldd /tmp/gcra_pacer
/tmp/gcra_pacer

# 3. Run the 7-way pure .glow 4,096-op differential soak (#646)
languages/rishi/bin/rishi run tools/glow/glow_orbit102_diff_soak_witness.rish

# 4. Edit any .glow file in Conifer with ANSI rune highlights & :glow-check
./tools/.build/grain-ww con modules/caravan/gcra_pacer.glow
```

---

## 5. Self-Hosting Readiness Checklist (Orbit 103 Forward)

With Bion `#645` (`selfhost_kit.glow`) and Bion `#646` (`orbit102_diff_soak`)
confirmed on metal, every construct needed to author Glow's own compiler inside
`languages/glow/compiler/` stands live today:

- Per-arm `const`/`var` inference across unlimited sibling arms
- Nested `|-` fuel loops + `??`/`?|`/`?.` blocks + `break-loop`/`cont-loop`/`ret`
- Fixed `arr-u64-N` AST gardens + `mut-slice` + `(starts-with a b)` + `(not x)`
- Zero-heap output formatting (`copy-bytes`, `put-ch`, `put-u64`)
- Cross-module `.glow -> .glow` Sheaf imports + module-qualified types (`m.t`)
- Native `++ glow-cli` CLI parsing (`--selftest`, `--compile`, `--demo`, `--verify`)

---

### Mandatory Clear-Written Standard Before Every Commit

Before lowering any new `.glow` bion into Mirror-Rye (`grain-ww glow lower`), confirm full compliance with [`context/CLEAR_WRITING.md`](../../context/CLEAR_WRITING.md) (`./tools/.build/grain-ww tidyup check <file.glow>`): plain vowel-bearing struct fields ([Geode `#184`](../architecture/clear-written-glow-zero-cryptic-repo-wide.md)), one warm `<= 80`-col `::` Teacher-at-the-Door header above every `++` arm ([Geode `#185`](../architecture/clear-written-glow-zero-boilerplate-teacher-headers.md)), and clickable links in [Bloom Clear-Written Walkthrough](bloom-clear-written-glow-walkthrough.md) & the [62-Page Glow Rune Atlas](../api/runes/README.md)!

---

**Nav:** [<- Previous: `011` Bions on Metal](011-bions-on-metal-registry-laps-and-confirmations.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Tree Root ->](../../README.md)

## Kirtan

Seven pure Glow bions compile straight to silent stone with zero C,
A seventh-way Sheaf confirms four thousand checks across our living tree;
With nested loops, gardens, and native CLI now shining on the floor,
The loom prepares to weave its own compiler past the Orbit Three door.
