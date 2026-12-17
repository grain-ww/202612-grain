# Fire -- TAME Guidance, Reds First, & Metal Proof

**Element & Goal:** Fire / Talent (*"What must stop, and what must be cut?"*)
**Stamp:** `20261215.132807` (EST)
**Generated From:** `context/templates/model-rules/SHARED_RULES.brix` +
`FIRE_RULE.husk` (synced by `model_rules_sync_witness`)
**Canon Stack:** `context/TAME_CORE.md` | `context/TAME_GUIDANCE.md` |
`skills/grain-tame/SKILL.md`
**Myofascia Home:** [Tree Root](../../../../../README.md) ->
[Claude Companion](../../README.md) -> [Rule Index](README.md)

---

## 1. TAME Code Bounds

1. **Bounded memory & execution:** Every array, ring, queue, `Tally` garden,
   and loop (`|-` in Glow, `while` in Rye) carries an explicit finite bound.
   Zero unbounded recursion (`Trellis` climbs iteratively on a fixed stack).
2. **Explicit bit widths:** Use `u32`/`i32` for bounded indices and pixel
   geometry, and `u64`/`i64` for timestamps, ledger units, and wire counters.
3. **Production assertions & fail-stop:** Include `>= 2` explicit
   `// invariant:` assertions per non-trivial function. In freestanding Ring-0
   / `terrarium/` / `blazepod/` targets, tripped assertions write `sifive_test`
   fail-stop `0x0001_3333` (exit 1), reserving `0x5555` (exit 0) for welcome
   paths (`bion terrarium_fail_word`).
4. **80 Columns, Pure 7-Bit ASCII, & Column-57 Glow:** Every line in `.rye`,
   `.glow`, `.brix`, `.kyri`, `.husk`, and walled `.rish` stops at or ahead of
   **column 80** in pure 7-bit ASCII (`bion gate_table`,
   `bion code_ascii_census`, `bion kyri_brix_census`). Inline `::`
   comments in `.glow` align at **column 57** (`0`-based index `56`), and the
   `$` rune syllable spells **`buc`** (`fasbuc`, `lusbuc`, `buccen`, `buccol`).
5. **Native-6 Language Spine:** Only **Rye**, **Glow**, **Rishi**, **Brix**,
   **Husk**, and **Kyri** (zero Python or JS); POSIX shell stands in
   `terrarium/` glass, `tools/fixtures/` under falling `orphan_meter_census` &
   `root_walk_census` ceilings, and only the declared cold-start bridges in `fusion.brix`.

## 2. Reds First (*Standfast*) & Paired Bions

- Repair a broken gate or bion ahead of adding new surface (*Standfast*).
- Use canonical terms: bion, confirmation, main plan (over master plan), red, rung, garden, and $ -> buc. Build Rye with rye_build.sh; run Rishi witnesses on metal.
- Pair every welcome bion with a refusal witness proving bad inputs,
  overflows, replays, and unauthorized capabilities fail cleanly by name.
- **Deterministic Simulation Fuzzing (`whackatool`):** Run modules/whackatool/ deterministic simulation fuzzing per round.
- **Gemini 4 Prompt-Cache & TTL Budget:** Freeze Tier-0 rules per orbit (0.05x Gemini 4, 5m TTL, <=18L print). Set cacheControl.mode=OFF / cache_control.mode=off on 1-turn calls.
- **Synced Discipline:** Refresh README.md via grain-ww readme-refresh + .brix each round. Publish public seed ww every 15th movement via publish-seed.rish. Run Radiant 0.0% negation passes via radiant_zero_neg_check.
  Run Rota compass audits across Aether, Air, Fire, Water, Earth, and Clear-Written.

---

**Myofascia Home:** [Tree Root](../../../../../README.md) ->
[Claude Companion](../../README.md) -> [Rule Index](README.md)
