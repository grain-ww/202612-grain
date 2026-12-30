# Grain Complete System Architecture & Unified CLI Reference (`Geode #194/194`)

> *A single, clear door into the entire living Grain computer: all seven small languages, every Ring `0..4` module from open RISC-V silicon to Brushstroke and Dive, and every solidified `grain-ww` command-line interface.*

- **Voice:** Teacher & Outreach Reya (`0.0%` negation, timeless single-strand dharma names)
- **Chronological stamp:** `20261230.132521` (EST)
- **Return Home:** [Grain Root](../../README.md) · [Operator Geode](../README.md) · [Map](../../MAP.md) · [Lexicon](../../LEXICON.md) · [The First Hour](../tutorials/the-first-hour.md)

---

## 1. Seven Small Languages, One Shared Static Value Model

Instead of packing every concern into one sprawling grammar, Grain composes
seven focused languages ([`languages/README.md`](../../languages/README.md))
that share one static byte layout and explicit compile-time ceilings:

| Language | Extension | Directory | Dharma Essence |
|---|---|---|---|
| **Glow** | `.glow` | [`languages/glow/`](../../languages/glow/README.md) | Pure citizen logic: total functions, bounded wire validators, and replayable state folds lowering byte-exact to Mirror-Rye and `RV64GC` |
| **Rye** | `.rye` | [`languages/rye/`](../../languages/rye/README.md) | Systems kernel language compiled on pinned Zig `0.17.1` with zero `-lc`, fixed Tally gardens, and raw Linux/RISC-V syscalls |
| **Rishi** | `.rish` | [`languages/rishi/`](../../languages/rishi/README.md) | Deterministic witness and automation scripting language hosting `grain-ww` and executable metal confirmations |
| **Kyri** | `.kyri` | [`languages/kyri/`](../../languages/kyri/README.md) | Line-oriented, human-readable data, signed receipts, registries, and census ledgers |
| **Brix** | `.brix` | [`languages/brix/`](../../languages/brix/README.md) | Declarative course descriptors, personal OS blueprints, and Comlink RC peer configurations sharing the unified Fusion engine with Husk |
| **Husk** | `.husk` | [`languages/husk/`](../../languages/husk/README.md) | Single-strand template expander generating root doors, model rules (`20/20` synced), and citizen profiles from live tree state |
| **Kresfa** | `.kres` | [`languages/kresfa/`](../../languages/kresfa/README.md) | Linear resource-object smart-contract language for Mycelium (Sui-Move-inspired four-ability model fused with Clear-Written Glow) |

---

## 2. Complete Whole-System Ring Architecture (`Ring 0` through `Ring 4`)

Grain enforces strict downward-only ring imports (`ring_census` holds **`0`
ring climbs** across every living module):

### Ring `0` -- Silicon, Kernel, Memory Gardens, & Core Runtime
- **[`modules/aurora/`](../../modules/aurora/README.md):** Bare-metal `RV64GC` boot, Sv39 MMU, SBI UART, PLIC/CLINT interrupts, ELF64 loader, and Blazepod boot target.
- **[`modules/caravan/`](../../modules/caravan/README.md):** QEMU `riscv64` virtual machine supervisor, serial PTY, and deterministic guest harness.
- **[`modules/tally/`](../../modules/tally/README.md):** Fixed-capacity memory gardens (Grain's bounded memory discipline), zero-`-lc` Linux metal I/O, Ed25519 receipt signing, and RAM-only/VN-mode fractal storage.
- **[`modules/chipring/`](../../modules/chipring/README.md):** Silicon hardware ring interfaces and deterministic peripheral maps.

### Ring `1` -- Build Fusion, Verification, Style Hygiene, & Storm Simulation
- **[`modules/fusion/`](../../modules/fusion/README.md):** Unified `Brix + Husk` build engine, incremental public seed projector (`fusion_sow`, `withheld=0`), `8`-core parallel lane runner, and all standing tree censuses (`witness_census`, `ring_census`, `garden_census`, `link_census`, `model_rules_sync`).
- **[`modules/winterstorm/`](../../modules/winterstorm/README.md):** TigerBeetle-inspired deterministic simulation testing across seven storm classes (blackout, drop, NAT rebind, skew, bitflip, split-brain, crash-reboot) for strong-house systems engineering.
- **[`modules/tidyup/`](../../modules/tidyup/README.md):** Clear-Written Glow style linter and permanent `0/0` dual-wall ratchet (plain vowel-bearing identifiers and warm Teacher-at-the-Door `::` headers).
- **[`modules/sundial/`](../../modules/sundial/README.md):** Chronological spine (`YYYYMMDD.HHMMSS`), Calfive 15-sign cadence wheel, orbit harvest seals, and live Myofascia health readings.
- **[`modules/skislope/`](../../modules/skislope/README.md):** Multi-core Blaze DAG dispatcher and socket pool compute router.
- **[`modules/harness/`](../../modules/harness/README.md) & [`modules/loop/`](../../modules/loop/README.md):** Cached witness execution, WOOD compute ledger, and autonomous baton cadence.

### Ring `2` -- Post-Quantum Transport, Filesystem, Cold Archive, & Storage
- **[`modules/blaze/`](../../modules/blaze/README.md):** Complete content-addressed Blaze Dharma filesystem beyond POSIX, typed `7`-language USB-C-Comlink mark recognizer, volatile RAM-only Blazepod zeroize law, elastic `5`-tier memory scaling, and Web-API native I/O.
- **[`modules/amphora/`](../../modules/amphora/README.md):** Authenticated AEAD vault, converged USB-C power+data beacon transfer, and Amber cold-storage archive roundtrip verification.
- **[`modules/comlink/`](../../modules/comlink/README.md):** `375`-peer Mycelium constellation topology, `comlink rc` post-quantum remote transport (ML-KEM-768, AES-256-GCM-SIV ratchet, SHA3-WOTS+ pure-hash fallback, roaming UDP `60000..61000`, Terrarium onboarding), and loopback UDP cluster relay.
- **[`modules/crypto/`](../../modules/crypto/README.md):** Constant-time cryptographic primitives, key zeroization, and hybrid PQ envelopes.
- **[`modules/pond/`](../../modules/pond/README.md):** Local sovereign runtime sanctuary, airlock, and multi-app Puddle host.
- **[`modules/vortex/`](../../modules/vortex/README.md):** Low-friction hydrodynamic scheduling and ecological compute flow.

### Ring `3` -- Social Graph, Civic Market, & Agentic Weave
- **[`modules/tablecloth/`](../../modules/tablecloth/README.md) & [`modules/skate/`](../../modules/skate/README.md):** Hyperscalable distributed social feed, deterministic WAL/fanout engine, and **Dive** sovereign community messaging (channels, Blaze DAG ordering, `< 15`-char handles, Unicode Husk profiles, Smilies).
- **[`modules/market/`](../../modules/market/README.md):** Dimeroll WOOD compute market, Linengrow stewardship ledgers, and zero-sum `375`-peer Kresfa clearing.
- **[`modules/flare/`](../../modules/flare/README.md) & [`modules/kumara/`](../../modules/kumara/README.md):** Local agentic weave, Husk object recall, and citizen identity stewardship.

### Ring `4` -- Compositor, Modal Editor, Audio DAW, & Learning Apps
- **[`modules/brushstroke/`](../../modules/brushstroke/README.md):** Zero-Wayland keyboard-driven BSP tiling compositor, gentle Tanizaki `60 Hz` Carry RLCD easing, **Conifer (`con`)** Kakoune-inspired modal editor (multi-selection, fixed-garden piece rope, Caravan/Tally PTY), and GrapheneOS/Android Kotlin bridge.
- **[`modules/resonance/`](../../modules/resonance/README.md):** Native `48 kHz` digital audio workstation and Carry RLCD studio.
- **[`modules/apps/`](../../modules/apps/README.md):** **Bloom** (*The Art of Programming* for eighth-graders through principal engineers) and sovereign citizen applications.

---

## 3. Solidified `grain-ww` Command-Line Interface Reference

Every major module exposes a uniform top-level door through `./tools/.build/grain-ww`
([`languages/rishi/grain_ww_cli.rye`](../../languages/rishi/grain_ww_cli.rye)),
supporting `--help` / `help` for usage and zero-arg selftests:

| Command | Module / Area | Common Invocations |
|---|---|---|
| `grain-ww --help` | Root CLI | Lists all command groups and quick-start doors |
| `grain-ww first-hour` | Onboarding | Runs the verified 6-step newcomer walkthrough (`FIRST_HOUR_OK`) |
| `grain-ww status` / `doctor` / `version` | Toolchain | Live health summary, toolchain check, chronological version & Myofascia |
| `grain-ww glow` | Glow Compiler | `grain-ww glow lower <file.glow> [--check]`, cached Glow driver |
| `grain-ww kresfa` | Kresfa `.kres` | `grain-ww kresfa check <file.kres>`, `--selftest`, `--help` |
| `grain-ww tidyup` | Style Linter | `grain-ww tidyup check <file.glow>`, repo-wide Clear-Written ratchet |
| `grain-ww winterstorm` | Storm DST | `grain-ww winterstorm --fuzz <seed> 2048` (quiet alias: `whack`) |
| `grain-ww blaze` | Blaze FS / VCS | `grain-ww blaze [init\|add\|log\|status\|annotate\|version\|brix\|mantra]` |
| `grain-ww amber` | Amber Archive | `grain-ww amber [--selftest\|--help]` (cold-archive & RAM-only Blazepod) |
| `grain-ww amphora` | Amphora Vault | `grain-ww amphora [help\|...]` (AEAD vault & USB-C beacon transfer) |
| `grain-ww brix` / `husk-lower` | Brix & Husk | `grain-ww brix help`, `grain-ww husk-lower`, `grain-ww readme-refresh` |
| `grain-ww comlink` / `rc` | Comlink & RC | `grain-ww comlink help`, `grain-ww rc [--selftest\|--help]` (PQ remote transport) |
| `grain-ww brushstroke` | Compositor | `grain-ww brushstroke [--selftest\|--help]` (Zero-Wayland BSP & RLCD gate) |
| `grain-ww con` / `conifer` | Conifer Editor | `grain-ww con <file>` (`--tty`, `--wal`, `--session`), `grain-ww conifer` |
| `grain-ww dive` / `skate` | Dive & Skate | `grain-ww dive [--selftest\|--help]`, `grain-ww skate [--selftest\|--help]` |
| `grain-ww storage` | Fractal Store | `grain-ww storage [ram\|vn\|bench\|help]` (RAM-only vs VN-mode WAL) |
| `grain-ww skislope` / `stack` | Compute & Stack | `grain-ww skislope help`, `grain-ww stack [check\|closure\|attest\|verify]` |
| `grain-ww sundial` / `calfive` | Clock & Cadence | `grain-ww sundial`, `grain-ww calfive`, `grain-ww stamp`, `grain-ww orbit-harvest` |
| `grain-ww cache` | Cache Governor | `grain-ww cache` (Gemini 4 prompt-cache `0.05x` read / `300s` TTL guard) |
| `grain-ww service` | Kernel Doors | `grain-ww service help` -- **`190/190` live zero-`-lc` Linux kernel doors** |

---

## 4. Two-Field Public/Private Projection & Cold-Seed Guarantee

Grain keeps personal stewardship rooms private while projecting a clean,
verifiable public seed (`ww`) through `./tools/.build/fusion_sow` and
`publish-seed.rish`:

- **Public Companion Shelves:** [`yonder-ww/`](../../yonder-ww/README.md)
  (miscellaneous & sibling model shelves), [`active-pulp-ww/`](../../active-pulp-ww/README.md)
  (public Calfive boards), and [`active-development-ww/`](../../active-development-ww/README.md)
  (public orbit harvests & `.husk` starter templates).
- **Zero-Vendor Cold-Seed Confirmation:** Bootstrapping directly from the
  projected public seed on pinned **Zig `0.17.1`** (`RYE_PID_SHADOWS=1`)
  proves **`721/721` flagship bions**, **`190/190` live kernel doors**, and
  **`369/369` Mirror-Rye twins** in **`338.05 s`** with a **`24.99 s`** cold
  boot and **`0` broken `ww` links**.

---

## 5. Return Home

- [Grain Root (`README.md`)](../../README.md)
- [Operator Geode Index (`docs-geode/README.md`)](../README.md)
- [Room-by-Room Map (`MAP.md`)](../../MAP.md)
- [Living Vocabulary (`LEXICON.md`)](../../LEXICON.md)
- [The First Hour Tutorial](../tutorials/the-first-hour.md)
