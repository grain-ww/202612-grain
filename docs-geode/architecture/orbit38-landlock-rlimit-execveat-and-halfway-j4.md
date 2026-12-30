# Orbit 38 Landlock, `prlimit64`, `execveat`, & Halfway Journey 4

**Language:** EN
**Stamp:** `20261207.024508` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight)
**Style:** `0.0%` prose negation (`radiant_zero_neg_check`), pure 7-bit ASCII,
`<= 80` columns on prose, public-seed-safe
**Status:** Living (`Room: checkable` -- all eight Orbit 38 bions
`#529..#536` execute live on Oregon metal, `153` flagship bions bootstrap
cold across `8` parallel OS lanes free of `vendor/` in `137.94 s`, `build_census`
holds `0/80` drift across `2,165` living Rye targets with `2,043` green and
only `3` Linux mendables remaining, Journey 4 & Quest 18 both cross halfway at
Scorpio 1313, and `60/60` (`100.0%`) of `docs-geode/` projects cleanly into the
public seed!)

**Navigation:** [docs-geode Home](../README.md) |
[Orbit 37 `seccomp`/`mlock`](orbit37-rolling-handoff-seccomp-and-700-proofs.md) |
[Orbit 36 `io_uring`](orbit36-io-uring-and-quest18-dawn.md) |
[Orbit 35 Mesh](orbit35-service-mesh-and-quest17-seal.md) |
[Orbit 34 Services](orbit34-linux-kernel-services.md) |
[Sovereign-500 Stack](sovereign-500-linux-kernel-stack.md) |
[Bions Tutorial `011`](../tutorials/011-bions-on-metal-registry-laps-and-confirmations.md)

---

## 1. Crossing Halfway of Journey 4 & Quest 18 on Real Metal

Continuing **Quest 18** (`17 water-fire Uttara Ashadha` / `22 aether-fire
Revati`), Orbit 38 carries Grain past the midpoint of **Journey 4** (`188/375`
at Scorpio 1313 -> `193/375 = 51.5%` at Cardinal Sky 1318) and **Quest 18**
(`43/75 = 57.3%`), lifting our proven catalog from **`528 -> 536` registered
bions** and **`704 -> 712` live proofs** (**`1,790 / 1,798` proven live
programs** = `99.56%` repo-wide and **`100.0%`** of all Linux-buildable
programs across **`29 / 33` rooms at `100%`**, including **`caravan 129/129`**,
**`crypto 101/101`**, **`comlink 94/94`**, **`fusion 59/59`**, **`market
38/38`**, **`amphora 17/17`**, and **`loop 15/15`**!).

Every engine compiles with **zero `-lc`**, **zero `libssl`**, **zero
`ncurses`**, and **zero ring climbs** (`0` climbs across `35` seated rooms):

1. **Linux `landlock(7)` ABI v7 Filesystem Jail (`#529`):** Creates a real LSM
   ruleset over all `13` v1 filesystem access bits, attaches explicit `rw/` and
   `ro/` `PATH_BENEATH` rules, enforces `PR_SET_NO_NEW_PRIVS` +
   `landlock_restrict_self` inside an isolated forked child, and proves `2`
   permitted operations alongside `4` live kernel `-EACCES` blocks (including
   `/etc/hostname`).
2. **Linux `prlimit64(2)` Resource-Quota Sandbox (`#530` Milestone):** Drives
   four isolated forked quota children proving `RLIMIT_CORE=0` (with hard-cap
   `-EPERM` raise refusal), `RLIMIT_NOFILE=16 -> -EMFILE`, `RLIMIT_FSIZE=4096
   -> -EFBIG` (`SIG_IGN`) & `SIGXFSZ` (`SIG_DFL`), and `RLIMIT_AS=64 MiB ->
   -ENOMEM` on a `128 MiB` anonymous `mmap`.
3. **Zero-TOCTOU Sealed `memfd` + `execveat(AT_EMPTY_PATH)` (`#531`):** Reads
   `/proc/self/exe` into RAM, verifies `\x7fELF` + SHA3-256 + Ed25519 signature
   (refusing a 1-byte tampered ELF ahead of `memfd`), seals an anonymous `memfd`
   with `F_SEAL_WRITE|SHRINK|GROW|SEAL` (proving post-seal `-EPERM`), and runs
   an isolated child via `execveat(AT_EMPTY_PATH)` confirming `/memfd:` over a
   kernel pipe (`-OReleaseSafe` delivers `345 ms` warm).
4. **4-Layer Composed Hardened Worker Daemon (`#532`):** Unites **all four**
   Linux `6.18.52` kernel security shields simultaneously inside ONE `AF_UNIX`
   `socketpair`-connected forked child (`mlock`+`PROT_NONE`+`MADV_WIPEONFORK`
   key vault, `prlimit64` quotas, `landlock(7)` FS jail blocking `/etc/hostname`
   with `-EACCES`, and a `15`-insn `seccomp-bpf` allowlist blocking `socket()`
   & `mkdir()` with `-EPERM`) while signing parent challenges over `AF_UNIX`.
5. **Conifer `:relnum`/`:hlsearch`, `24/24` `grain-ww service` Doors, Equinox
   Canopy Clearing (`#533`), & Sovereign-534 (`#534`):** Adds relative/absolute
   gutters and ANSI/Skate search match highlighting over live `/dev/ptmx` (`7/7`
   Conifer witnesses GREEN), expands unified `grain-ww service` to **`24/24`**
   live zero-`-lc` doors, clears `15` Revati-Ashvini agroforestry lots across
   `6` conserved Mycelium tokens (`drift=0`), and executes all **`28/28`** Orbit
   34..38 engines live twice (`56` child runs) under Sovereign-534!
6. **Cold Seed `150+` Milestone (`153` Flagships), Circuit-Breaker Proxy
   (`#535`), & Encrypted Audit-Log Merkle Chain (`#536`):** Crosses **`153` cold
   flagship bions** in `137.94 s` (`0.90 s/bion`) on `8` parallel lanes,
   adds a live 3-process `timerfd`+`epoll` TCP circuit-breaker proxy (`429`
   shedding, `503` fast-fail, `CLOSED -> OPEN -> HALF_OPEN -> CLOSED`), and
   lands an append-only ChaCha20-Poly1305 + SHA3-256 binary Merkle audit log
   with `16/16` inclusion proofs and `37 B` torn-tail `ftruncate` recovery!

---

## 2. The Eight Orbit 38 Production Bions (`#529..#536`)

| `#` | Bion & Source | Ring | Kernel & Civic Primitives | Live Proof & Warm Time |
|---|---|---|---|---|
| `#529` | [`landlock_fs_jail.rye`](../../modules/caravan/landlock_fs_jail.rye) | `1` | Linux `landlock(7)` ABI v7 LSM (`13` FS bits, `rw/`+`ro/` `PATH_BENEATH`) | `allowed=2`, `blocked=4` real `-EACCES`, Ed25519 `51e85cefc491231c`, `15+4` ref (`134 ms`) |
| `#530` | [`rlimit_quota_guard.rye`](../../modules/caravan/rlimit_quota_guard.rye) | `1` | Linux `prlimit64(2)` across `4` forked quota children (`CORE`/`NOFILE`/`FSIZE`/`AS`) | **Milestone `#530`!** `core0`+`-EPERM`, `-EMFILE`, `-EFBIG`+`SIGXFSZ`, `-ENOMEM` (`380 ms`) |
| `#531` | [`memfd_signed_exec.rye`](../../modules/crypto/memfd_signed_exec.rye) | `1` | In-RAM Ed25519 ELF verify + `F_SEAL_*` `memfd` + `execveat(AT_EMPTY_PATH)` | Tamper refused, post-seal `-EPERM`, child `/memfd:` verified, `-OReleaseSafe` (`345 ms`) |
| `#532` | [`hardened_worker_daemon.rye`](../../modules/loop/hardened_worker_daemon.rye) | `3` | All `4` shields composed in `1` child (`mlock`+`prlimit64`+`landlock`+`seccomp`+`AF_UNIX`) | `ll_eacces=1`, `sc_eperm=2`, live Ed25519 IPC sig, `secureZero`, `15+4` ref (`151 ms`) |
| `#533` | [`linengrow_equinox_canopy_clearing.rye`](../../modules/market/linengrow_equinox_canopy_clearing.rye) | `4` | `15` canopy lots (`336 kg` linen, `1.16M L` water, `378 kWh`, `183.75 kg` humus) | `6` Mycelium tokens `drift=0`, `fwd==rev`, exact `512 B` Ed25519, `16+5` ref (`155 ms`) |
| `#534` | [`sovereign_534_stack.rye`](../../modules/fusion/sovereign_534_stack.rye) | `1` | Live full-stack attestor executing all `28/28` Orbit 34..38 zero-`-lc` binaries | **Halfway J4 & Q18!** `56` live runs, Ed25519 `f9731ee2504a9738`, `14+4` ref (`4,170 ms`) |
| `#535` | [`circuit_breaker_proxy.rye`](../../modules/comlink/circuit_breaker_proxy.rye) | `2` | `3`-proc loopback TCP + `epoll` + dual `timerfd` token-bucket & circuit breaker | `429` shed, `timerfd` refill, `502` trip, `503` fast-fail, `HALF_OPEN` heal (`520 ms`) |
| `#536` | [`audit_merkle_daemon.rye`](../../modules/amphora/audit_merkle_daemon.rye) | `2` | ChaCha20-Poly1305 AEAD records + SHA3-256 chain + binary Merkle tree + `ftruncate` | `16/16` `O(log N)` proofs, `37 B` torn-tail recovery, `AeadAuthFailed` (`155 ms`) |

---

## 3. Unified `grain-ww service` (`24/24` Doors) & Conifer PTY Gutter/Search

All twenty-four zero-`-lc` Linux kernel production services now sit behind one
walled front door in
[`languages/rishi/grain_ww_cli.rye`](../../languages/rishi/grain_ww_cli.rye),
proven live by
[`grain_ww_service_doors_witness.rish`](../../tools/loop/grain_ww_service_doors_witness.rish)
(`#506`, `3,787 ms` warm):

```sh
./tools/.build/grain-ww service help
./tools/.build/grain-ww service landlock --demo /tmp/landlock.kyri
./tools/.build/grain-ww service rlimit --demo /tmp/rlimit.kyri
./tools/.build/grain-ww service memfdexec --demo /tmp/memfdexec.kyri
./tools/.build/grain-ww service hardened --demo /tmp/hardened.kyri
```

Alongside the `24` kernel doors,
[`con_kak.rye`](../../modules/pond/apps/con_kak.rye),
[`con_surface.rye`](../../modules/pond/apps/con_surface.rye), and
[`con_tty.rye`](../../modules/pond/apps/con_tty.rye) add `:relnum`, `:absnum` /
`:number`, `:nonumber`, `:hlsearch`, and `:nohlsearch` with live ANSI
(`\x1b[0;30;43m`) and Brushstroke Skate search match highlighting verified over
Linux `/dev/ptmx` (`--pty-gutter-search`) by
[`conifer_con_tty_witness.rish`](../../tools/pond/conifer_con_tty_witness.rish)
(`7/7` Conifer witnesses GREEN, preserving every prior golden SHA3).

---

## 4. Verify Orbit 38 on Real Metal in Two Minutes

```sh
# 1. Run all 28 Orbit 34..38 engines live under Sovereign-534 (4.2 s warm)
languages/rishi/bin/rishi run tools/fusion/sovereign_534_stack_witness.rish

# 2. Run circuit-breaker proxy (#535) & encrypted Merkle audit log (#536) (0.7 s)
languages/rishi/bin/rishi run tools/comlink/circuit_breaker_proxy_witness.rish
languages/rishi/bin/rishi run tools/amphora/audit_merkle_daemon_witness.rish

# 3. Run all 24 unified grain-ww service doors live (3.8 s warm)
languages/rishi/bin/rishi run tools/loop/grain_ww_service_doors_witness.rish

# 4. Run the full 153-bion 8-core zero-vendor cold seed (~138 s cold)
languages/rishi/bin/rishi run tools/fusion/cold_seed_bootstrap_witness.rish
```

---

## Kirtan

Landlock, rlimit, memfd execveat, and four composed shields hold the wall,
Circuit-breaker timers and Merkle logs recover cleanly from any fall;
One fifty-three cold flagships wake past Journey Four's midpoint bright,
While sixty Geode crystals shine whole in pure public seed daylight!
