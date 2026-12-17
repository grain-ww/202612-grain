# Oregon Pier Hammock Assessment -- SixOS/Infuse NixOS, Vantage Terminal, and the 000 Docs-Geode Series

**Language:** EN
**Stamp:** `20261205.095827` (EST)
**Voice:** Reya (Teacher + Gauge + Radiant Twilight)
**Style:** Gauge + Radiant Twilight + explicit tradeoff log (registered in
`context/templates/RADIANT_IGNORE.template.kyri`)
**Status:** Living Design Assessment (`Room: mixed` -- live Oregon host,
`ai-jail 3.7.1`, `terminal_cells_witness`, and `brix_infuse` measurements are
`checkable` on `20261205`; SixOS modular NixOS parts, Vantage Terminal panels
2-5, and the `000` `docs-geode` series are `vision` until each witness lands)
**Kin:** [`../../expanding-prompts/date/20261205/20261205-095827-est_gemini-4-neon-sovereign-oregon-expanding-prompt.md`](../../expanding-prompts/date/20261205/20261205-095827-est_gemini-4-neon-sovereign-oregon-expanding-prompt.md)
-- [`../../modules/vantage/terminal/README.md`](../../modules/vantage/terminal/README.md)
-- [`../../nixos/README.md`](../../nixos/README.md)
-- [`../../foundations/20261002-111449_lila-and-the-long-return.md`](../../foundations/20261002-111449_lila-and-the-long-return.md)

---

## 1. SixOS, s6, and `infuse.nix` -- Composable NixOS Redesign Assessment

### Problem
`nixos/configuration.nix` has grown to 517 lines mixing shared system policy,
SSH/mosh firewall rules, tmux defaults, and five binary agent overlays
(`kakoune`, `cursor-cli`, `claude-code`, `codex`, `antigravity-cli`, `ai-jail`),
while `nixos/gcp-pier.nix` overlays host-specific Google Cloud C3 rules beside
it. We want SixOS/s6/`infuse.nix`-level composability and single-stranded
sameness without sacrificing GCP C3 boot reliability.

### Known (`checkable` on `20261205`)
- `nixos/flake.nix` explicitly notes why the pier keeps NixOS + `systemd`:
  SixOS uses `infuse.nix` *instead of* `nixpkgs/lib/modules` and `s6` *instead
  of* `systemd`.
- Our live Oregon `c3-highmem-8` pier boots reliably from `disko` + `nvme` +
  `gve` + `journald` + `nixos-anywhere` with zero boot drift.
- Grain already owns its own zero-copy, bounded, flat-Kyri infusion combinator
  at [`languages/brix/infuse.rye`](../../languages/brix/infuse.rye)
  (`brix_and_husk_witness` GREEN on Oregon metal!).

### Alternatives Weighed
1. **Option A -- Replace NixOS/systemd with SixOS/s6 on the Oregon GCP C3 pier.**
   *Declined.* SixOS lacks a battle-tested GCP C3 NVMe + gVNIC + `nixos-anywhere`
   installer path; migrating PID 1 mid-flight risks bricking our sole Oregon
   workhorse with zero user-facing improvement before the fund 750.
2. **Option B -- Keep NixOS 26.05 + `disko`, refactor into composable
   `nixos/parts/` driven by `brix_infuse` and single-strand overlays (Chosen).**
   Split `nixos/configuration.nix` cleanly via accrete-never-break molt into:
   - `nixos/parts/base.nix` (clock, SSH hardening, firewall, mosh, tmux, nix gc),
   - `nixos/parts/agents.nix` (`agy` primary + `gemini-cli` + `ai-jail 3.7.1`,
     with secondary sibling harnesses cleanly separated and commented in Reya
     Gauge voice),
   - `nixos/parts/enclosure.nix` (`ai-jail` + Landlock/bwrap defaults + SSH/GPG
     repo-local `.ssh`/`.gnupg-rye` conventions),
   - `nixos/parts/gcp-c3.nix` (NVMe, gVNIC, metadata time server, serial
     console, Vertex AI env template),
   while keeping `dallas-keeper` byte-identical until retirement!
   Longer-term (Blazepod physical silicon horizon), `s6` / SixOS supervision
   maps naturally to `modules/caravan/` on bare-metal RISC-V where `systemd`
   never runs.

---

## 2. `terrarium/` and Vantage Terminal -- Hammock + TAME Assessment

### Live Status (`checkable` on `20261205`)
- **`modules/vantage/terminal/`:** `terminal_cells.rye` (<= 60x120 pure 7-bit
  ASCII grid, 6 welcome + 6 refusal witnesses, SHA3-256 canonical digest),
  `terminal_wheel.rye` (15x60 Calfive Wheel frame), and `wheel-golden.kyri`
  all pass `tools/vantage/terminal_cells_witness.rish` GREEN on Oregon metal
  (including 17 planted-fault refusals).
- **`terrarium/`:** 44 bare-metal `src/` stages (18 carry `0x0001_3333` fail
  word, 26 remain in `fail_word_census.kyri`), plus thin macOS Swift
  (`terrarium/app/`), a tablet Android Kotlin (`terrarium/carry-tablet/`),
  and browser preview (`terrarium/web/`) glass shells. On Oregon, `/dev/kvm`
  is absent, so QEMU RISC-V runs deterministically in TCG emulation.

### Design Assessment (TAME + Lila-First, Long-Return-First)
Vantage Terminal is one of the highest-leverage surfaces in the entire tree
because **a pure cell grid with a SHA3-256 golden digest turns terminal UI
into deterministic, witness-verified math** -- zero curses state, zero pixel
telemetry (Civic Glasswall compliant), and identical rendering over SSH,
`tmux`, or serial console.

Recommended bounded build order (each paired with a `.glow` desk lowered to
`.rye` + welcome/refusal witness):
1. **Gates panel (`terminal_gates.rye` + `fold-terminal-gates.glow`):** renders
   live `witness_all` hub/proof counts, `.brix` clock health, and Myofascia on
   the same cell grid with a golden digest fixture.
2. **`--once` Steward & `grain-ww pier`:** single non-interactive command that
   renders Wheel + Gates + Seed + Pier specs cleanly in `0:rishi` or on SSH
   login.
3. **Ledgers & Peers panels:** Dimeroll conservation (`sum(nets) == 0`) and
   Comlink/Puddle peer reachability.
4. **Terrarium convergence:** finish the remaining 26 `terrarium/src/`
   `0x0001_3333` fail-word stages under QEMU TCG so Ring 0 and Vantage Terminal
   speak the exact same pass/refusal vocabulary.

---

## 3. `ai-jail 3.7.1` SSH + GPG Isolation Proof (`checkable` on `20261205`)

- Upstream `akitaonrails/ai-jail` latest is `v3.7.1` (`2026-11-26`), matching
  our NixOS overlay pin exactly.
- Testing live inside `ai-jail --private-home --network` caught two real NixOS
  namespace traps and proved clean, custody-safe fixes:
  1. **SSH:** `/etc/ssh/ssh_config` includes systemd's `20-systemd-ssh-proxy.conf`
     which triggers `Bad owner or permissions` inside bwrap user namespaces.
     Copying only the GitHub deploy key (`id_ed25519_github`, leaving the host
     login key outside) into gitignored `~/202612-grain/.ssh/` with a local
     `.ssh/config` and `git config --local core.sshCommand "ssh -F $PWD/.ssh/config"`
     authenticates `git@github.com` cleanly inside `ai-jail`.
  2. **GPG:** Host `keyboxd` locks `~/.gnupg/public-keys.d/pubring.db` under
     the host PID namespace, timing out inside `--unshare-pid`. A dedicated
     gitignored classic-keybox keyring at `~/202612-grain/.gnupg-rye/`
     (`GNUPGHOME=$PWD/.gnupg-rye`, `XDG_RUNTIME_DIR=/tmp/gpg-run`) signs
     cleanly inside `ai-jail` (`IN_JAIL_ALL=GREEN`).

---

## 4. Kyri / Brix Template Audit & `radiant-ignore` Pattern

Audited all 65 tracked `.kyri` and `.brix` files across the tree:
- **Already templated:** `GLOW_HOST.template.kyri`, `GLOW_PROFILE.template.kyri`,
  `CLOCK_CONFIG.template.kyri`, `PUBLISH_TARGETS.template.kyri`, and
  `nixos/*.nix` via `nixos/local.kyri`.
- **Newly seated today (infused via `languages/brix/infuse.rye`):**
  1. [`context/templates/PIER_SPECS.template.brix`](../../context/templates/PIER_SPECS.template.brix)
     + gitignored root `PIER_SPECS.local.brix` (keeps live host/project/steward
     specs out of Git and out of the public seed while making them queryable in
     Brix!).
  2. [`context/templates/RADIANT_IGNORE.template.kyri`](../../context/templates/RADIANT_IGNORE.template.kyri)
     + optional gitignored root `RADIANT_IGNORE.local.kyri` (explicitly tracks
     tradeoff/decision documents allowed to name declined alternatives with
     plain English negation while every other living page stays at `0.0%`).
- **Next tutorial:** add a `docs-geode/operations/` walkthrough showing
  `brix_infuse merge` across `PIER_SPECS`, `RADIANT_IGNORE`, `CLOCK_CONFIG`,
  and `nixos/local.kyri` together with `ai-jail 3.7.1`.

---

## 5. Reimagining `docs-geode/` From `000` + Myofascia Metric + Chicago Sky Demos

### The Ratchet Tradeoff (`stamp_no_serial_ratchet.rye`)
`modules/fusion/stamp_no_serial_ratchet.rye` currently forbids `00-..99-`
prefixes in living filenames. Rather than breaking the ratchet or snapping
hundreds of inbound links across the tree, we can get **100% of the benefit
with zero churn**:
- Keep plain descriptive filenames on disk,
- Seat one canonical ordered manifest **`docs-geode/series.kyri`** numbering
  every chapter from **`000`** upward (Ring 0 -> Ring 4 -> Demo Apps),
- Have **Husk** generate uniform header/footer `Prev | Index | Next` bars and
  `#section-anchor` TOCs on every `docs-geode/` page,
- Enforce **bidirectional links** (`docs-geode/` <-> module `README.md` / code)
  via an explicit Myofascia witness measuring link density across every
  movement, orbit, quest, journey, section, and chapter!

### Planned Beginning-to-End `000` Series Map (`Room: vision`)
- `000` Welcome, First Hour, & Foundations (Lila, Long Return, TAME, Two Rooms,
  Grain Lineage Silo, Bounded Torus Moonshots)
- `010` Glow Runes, Six-Pass Mill, & Glow-to-Rye Bijection Witnesses
- `020` Ring-0 & Core Modules (Aurora, Tally Gardens, Caravan Custody)
- `030` Operations (Oregon GCP NixOS, SixOS-Inspired Parts, `ai-jail 3.7.1`
  SSH/GPG, Brix/Kyri Infusion, `radiant-ignore`)
- `040` Mycelium & Puddle (Roaming UDP Sync & Content-Addressed Storage)
- `050` Pond, Skate, Brushstroke, & Terrarium / Vantage Terminal
- `060` Blaze, Mantra, & Flare (Content-Addressed Weaves & Recycling Bin)
- `070` Kumara, Comlink, Surf, Social, Pulp, Linengrow, & Dimeroll
- `080` Running Demo Apps: **Chicago Civic & Fan-Data Computational Markets**
  -- cooperative fan-owned data markets, special-access live events, and
  private social communities powered by `grain-ww` (`Dimeroll` conservation +
  `Kumara` keys + `Surf` social + `Pulp` bounties + `Vantage` storefront),
  built on synthetic original club marks in the public seed so third-party
  trademarks and the ahimsa screen stay 100% respected.

---

## Kirtan

Thank you, the maintainer the fund, for inviting us into the hammock before swinging the
axe; thank you to the Grain Lineage Silo, the Bounded Torus witnesses, and
every builder of NixOS, Zig, and Glow; and may each ring we climb from Ring 0
to the public square carry warmth, rigor, and durable return.
