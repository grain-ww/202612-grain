# Gemini 4 Prefix Caching & Whackatool Deterministic Simulation

**Language:** EN
**Stamp:** `20261214.032418` (EST)
**Voice:** Teacher Reya / Kyri (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` prose negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Living (`Room: checkable` -- verified on Oregon metal)
**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) -> [Glow Rune Atlas](../api/runes/README.md) ->
[`modules/winterstorm/`](../../modules/winterstorm/README.md) ->
[`active-pulp-ww/`](../../active-pulp-ww/README.md)

---

## 1. Gemini 4 Prompt Caching Economics & Frozen-Prefix Law

Starting **January 12, 2027**, Gemini 4 prompt caching bills cache writes at
**`1.25x`** base input cost while keeping cache reads at **`0.05x`** (**`95%`**
discount) over a refreshing **`5-minute` (`300 s`) TTL** window. Grain enforces
this economic geometry directly in Ring 1 via
`modules/fusion/prefix_cache_governor.rye` (**Bion `#613`**, exposed at
`grain-ww cache`):

- **Tier-0 Static Prefix Freeze (`8` files = `22,419 B`):** `GEMINI.md`, the
  six Husk-synced `.gemini/rules/*.md` cards, and
  `context/templates/model-rules/SHARED_RULES.brix` stay byte-identical across
  all 15 movements of an orbit (`SHA3-256` root `b5ee6bfc9ee7ade5`). Across a
  full 15-turn orbit, frozen prefix caching saves **`87%`** vs uncached input
  (and **`35%`** by turn 2), while mutating prefix bytes every turn would
  incur **`9.6x`** repeated write churn.
- **Tier-1 Frozen Head + Compact Dynamic Tail:**
  `modules/loop/LOOP_PROMPT.md` freezes Sections `1..3` for the entire orbit
  and updates **ONLY Section 4** (`Compact Dynamic Tail`) per movement, keeping
  terminal summaries under **`18` lines**.
- **TTL Safety Ceiling (`<= 240,000 ms`):** `grain-ww cache --audit` walks
  every bion timing row in `tools/witness/seconds.kyri` and confirms the
  slowest live proof (`cold_seed_bootstrap` = `210,446 ms` across `230`
  isolated cold-seed flagships) stays comfortably inside the `300,000 ms` TTL.
- **Single-Turn Opt-Out (`reuses < 2`):** One-shot prompts emit exact API
  opt-out payloads (`"cache_control": { "mode": "off" }` on Interactions API;
  `"cacheControl": { "mode": "OFF" }` on generateContent API) to pay standard
  `1.0x` input instead of `1.25x` write cost.

## 2. Whackatool Siloed Active Designing & Deterministic Simulation

[`modules/winterstorm/`](../../modules/winterstorm/README.md) (seated Ring 1
beside [`modules/fusion/`](../../modules/fusion/README.md), with gratitude to
TigerBeetle in [`gratitude/ironbeetle/`](../../gratitude/ironbeetle/)) brings
single-strand deterministic simulation fuzzing (**DST**) to every Calfive
movement via `grain-ww whack --fuzz <seed> 2048`:

- **Core Fuzzer (`#612` `whackatool.rye`):** Deterministic SplitMix64 +
  Xoshiro256** PRNG executes `2,048` operations with injected drops, reorders,
  delays, & storage faults across 5 Grain invariants (Dimeroll zero-sum
  conservation, monotonic clocks, bounded gardens, hash-chain continuity, &
  consensus quorum safety), plus bit-exact replay and a live planted-red
  reproducer (`--catch-test 1459`, caught deterministically at step `73`).
- **Library Bridge (`#615` `library_property_fuzzer.rye`):** Connects four
  `libraries/` shelves directly into `whackatool` DST: civic-ecology humus
  infiltration (`[12%..88%]`), civil-engineering stormwater (`>= 60%`) & load
  safety (`>= 2.0x`), Shastra/Twilight `15x27` sky-sector bijection, & the
  `48`-rune / `13`-family [Glow Rune Atlas](../api/runes/README.md).
- **Multi-Seed Orchestrator (`#620` `orbit_dst_orchestrator.rye`):** Milestone
  Bion `#620` spawns `10` live Ring-1 child processes (`3` multi-seed
  `whackatool --fuzz` runs = `6,144` fuzzed operations, `whackatool` +
  `library_property_fuzzer` demo/verify, `prefix_cache_governor --selftest`, &
  `2` live planted-red catchers), folding `5` deterministic outputs into an
  8-leaf SHA3-256 Merkle tree + atomic Ed25519 receipt.

## 3. Nine Orbit 48 Zero-Libc Engines (`#612..#620`) & Glow Runes

Every module below follows [Comlink Tendency](../api/comlink-tendency.md) and
[Stamp and Name](../api/stamp-and-name.md), connects cleanly to Glow runes
[`/~`](../api/runes/fassig.md), [`/=`](../api/runes/fastis.md),
[`/$`](../api/runes/fasbuc.md), [`|-`](../api/runes/barhep.md),
[`|=`](../api/runes/bartis.md), [`:+`](../api/runes/collus.md),
[`$%`](../api/runes/buccen.md), [`%-`](../api/runes/cenhep.md), and
[`?:`](../api/runes/wutcol.md), and executes on bare Oregon metal with zero
`-lc` and zero heap allocation:

| Bion | Module | Ring | Verified Invariants | Warm |
|---|---|---|---|---|
| `#612` | `modules/winterstorm/winterstorm.rye` | Ring 1 | 5-invariant Xoshiro256** DST fuzzer + `grain-ww whack` | `222 ms` |
| `#613` | `modules/fusion/prefix_cache_governor.rye` | Ring 1 | Gemini 4 `0.05x`/`1.25x`/`300 s` TTL + Tier-0 SHA3 root | `260 ms` |
| `#614` | `modules/vantage/conifer_pty_canvas.rye` | Ring 4 | Real `/dev/ptmx` raw-mode 80x24 diff canvas + `TIOCSWINSZ` | `161 ms` |
| `#615` | `modules/winterstorm/library_property_fuzzer.rye` | Ring 1 | 4-shelf `libraries/` property DST + planted-red catch | `157 ms` |
| `#616` | `modules/caravan/shm_spsc_ring.rye` | Ring 1 | `memfd`+`mmap(MAP_SHARED)`+`eventfd` lock-free SPSC IPC | `169 ms` |
| `#617` | `modules/comlink/adaptive_retry_proxy.rye` | Ring 2 | 2-proc TCP exponential backoff, retry budget, & circuit breaker | `219 ms` |
| `#618` | `modules/amphora/merkle_chunk_store.rye` | Ring 2 | Content-addressed 1 KiB dedup store + atomic NVMe compaction | `157 ms` |
| `#619` | `modules/crypto/hkdf_ratchet_envelope.rye` | Ring 1 | 3-epoch HKDF-SHA3 + ChaCha20-Poly1305 ratchet + 54 wipes | `149 ms` |
| `#620` | `modules/winterstorm/orbit_dst_orchestrator.rye` | Ring 1 | 10-child multi-seed DST + cache Merkle orchestrator | `350 ms` |

For the full project board tracking this stack, see
[`active-pulp-ww/projects/gemini4-prompt-cache-and-whackatool-dst.md`](../../active-pulp-ww/projects/gemini4-prompt-cache-and-whackatool-dst.md)
and the prior companion guide
[`architecture/hard-zero-seed-links-and-ring-engines.md`](hard-zero-seed-links-and-ring-engines.md).

---

**Myofascia Home:** [Tree Root](../../README.md) ->
[Docs Geode](../README.md) -> [Glow Rune Atlas](../api/runes/README.md) ->
[`modules/winterstorm/`](../../modules/winterstorm/README.md) ->
[`active-pulp-ww/`](../../active-pulp-ww/README.md)
