# Orbit 34 Zero-Libc Linux Kernel Services & Parallel Cold Seed

**Language:** EN
**Stamp:** `20261206.213454` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight)
**Style:** `0.0%` prose negation (`radiant_zero_neg_check`), pure 7-bit ASCII,
`<= 80` columns on prose, public-seed-safe
**Status:** Living (`Room: checkable` -- all seven Orbit 34 bions
`#501..#507` execute live on Oregon metal, pass inside the `126`-bion
8-core parallel zero-`vendor/` cold seed in `91.50 s`, and sit at `0/80`
`build_census` drift across `2,139` living Rye targets!)

**Navigation:** [docs-geode Home](../README.md) |
[Sovereign-500 Stack](sovereign-500-linux-kernel-stack.md) |
[Production Static Stack](production-static-stack-molt-breach.md) |
[Fractal Storage](fractal-ram-only-and-vn-mode-storage.md) |
[Bions Tutorial `011`](../tutorials/011-bions-on-metal-registry-laps-and-confirmations.md)

---

## 1. Live Linux Daemons, Supervisors, Async Pools, & Locked KV

Building straight atop [Sovereign-500](sovereign-500-linux-kernel-stack.md),
Orbit 34 carries Grain from **`500 -> 507` registered bions** (`683` live
proofs, **`1,756 / 1,770` proven live programs** = `99.2%` repo-wide and
`100.0%` of all Linux-buildable programs across `28 / 33` rooms at `100%`!).
Every engine compiles with **zero `-lc`**, **zero `libssl`**, **zero
`ncurses`**, and **zero ring climbs** (`0` climbs across `35` seated rooms),
speaking directly to Linux kernel syscalls from static Rye executables.

Orbit 34 adds six composable production service engines (`#501..#505`, `#507`)
behind one unified CLI front door (`grain-ww service`, proven live by `#506`),
drops `build_census` Linux mendables from `10 -> 8` (`2,012 / 2,139` targets
green at `0/80` drift), upgrades zero-`ncurses` Conifer `con --tty` with live
`/dev/ptmx` `<a-i>` text objects and inline `:rye-check`, and accelerates the
zero-`vendor/` cold seed across `8` parallel OS lanes (`119` serial in `132.03 s`
-> **`126` parallel in `91.50 s`**, **`-40.53 s`** faster while running seven
extra bions!).

---

## 2. The Seven Orbit 34 Production Bions (`#501..#507`)

| `#` | Bion & Source | Ring | Kernel Primitives | Live Proof & Warm Time |
|---|---|---|---|---|
| `#501` | [`service_lifecycle_daemon.rye`](../../modules/loop/service_lifecycle_daemon.rye) | `3` | `signalfd(SIGINT\|SIGTERM)`, `timerfd_create(.MONOTONIC)`, `AF_UNIX`, `epoll` | `2` procs, atomic `.kyri` ckpts, real `SIGTERM` drain `exit 0`, `14` ref (`263 ms`) |
| `#502` | [`inotify_config_watcher.rye`](../../modules/loop/inotify_config_watcher.rye) | `3` | `inotify_init1`, `inotify_add_watch(MOVED_TO\|CLOSE_WRITE)`, `signalfd`, `epoll` | `2` procs, atomic `rename` hot-reload `gen 1->2->3`, bad cfg rollback, `14` ref (`135 ms`) |
| `#503` | [`epoll_http_telemetry.rye`](../../modules/comlink/epoll_http_telemetry.rye) | `2` | `epoll`, `AF_INET` TCP (`TCP_NODELAY`), `sysinfo(2)`, `signalfd`, SHA3 `ETag` | `5` procs (`4` clients, 7B split writes), `/health`/`/ready`/`/metrics.kyri`, `14` ref (`120 ms`) |
| `#504` | [`pidfd_supervisor.rye`](../../modules/loop/pidfd_supervisor.rye) | `3` | `pidfd_open(2)`, `pidfd_send_signal(2)`, `timerfd` backoff, `signalfd`, `epoll` | `4` procs, `2` crashes -> backoff -> stable -> race-free `SIGTERM` `exit 0`, `14` ref (`320 ms`) |
| `#505` | [`eventfd_work_pool.rye`](../../modules/caravan/eventfd_work_pool.rye) | `1` | Vyukov lock-free MPSC ring + `eventfd2(EFD_CLOEXEC\|NONBLOCK)` in `epoll` | `8` OS threads, `64` SHA3 jobs coalesced, `4`-vs-`8` exact root, `14` ref (`106 ms`) |
| `#506` | [`grain_ww_service_doors_witness.rish`](../../tools/loop/grain_ww_service_doors_witness.rish) | `3` | Unified `grain-ww service` front door (`languages/rishi/grain_ww_cli.rye`) | All `6/6` services (`help`, `60` unit refs, `6` live OS demos, CLI refs) (`741 ms`) |
| `#507` | [`flock_kv_store.rye`](../../modules/amphora/flock_kv_store.rye) | `2` | `flock(2)` (`LOCK_EX`/`LOCK_SH`/`LOCK_NB`) on `.lock` inode + `fsync`+`rename` | `7` procs (`6` concurrent writers x `8` tx = `48`, `0` lost, exact root), `14` ref (`244 ms`) |

---

## 3. Unified `grain-ww service` Operator Door (`6/6` Live)

Stewards inspect, selftest, and run every Orbit 34 kernel service through one
walled (`<= 80` cols) subcommand in
[`grain_ww_cli.rye`](../../languages/rishi/grain_ww_cli.rye):

```sh
./tools/.build/grain-ww service help
./tools/.build/grain-ww service daemon
./tools/.build/grain-ww service watch
./tools/.build/grain-ww service http
./tools/.build/grain-ww service supervise
./tools/.build/grain-ww service pool
./tools/.build/grain-ww service kv
```

Running any verb with zero trailing arguments runs its built-in `selftest`
(`10` deterministic protocol, boundary, and SHA3-256 refusals each); supplying
arguments forwards directly into the production binary (`--demo`, `--serve`,
`--watch`, `--supervise`, `--run`, `--put`, `--get`, `--verify`).

---

## 4. Conifer `con --tty` Live PTY Text Objects & `:rye-check`

In **Virgo 1251**, zero-`ncurses` Conifer (`#480`) gained inline `:rye-check`
diagnostics in [`con_kak.rye`](../../modules/pond/apps/con_kak.rye) and live
compiler execution in [`con_tty.rye`](../../modules/pond/apps/con_tty.rye),
proven over a real Linux `/dev/ptmx` + `/dev/pts` PTY via
[`conifer_con_tty_witness.rish`](../../tools/pond/conifer_con_tty_witness.rish):

- Raw Kakoune inner text objects (`<a-i>"`, `<a-i>(`, `<a-i>w`) and multi-cursor
  regex selection (`%` + `s`) rewrite real Rye source inside an interactive PTY.
- Inline `:rye-check` compiles the active buffer live, reports compiler reds
  (`rye_red=1`), and confirms green (`rye_ok=2`) after an in-editor `<a-i>w`
  repair, restoring `termios` bit-for-bit on exit (`1,530 ms` warm, all `6/6`
  Conifer witnesses GREEN).

---

## 5. Eight-Core Parallel `126`-Bion Cold Seed & `0/80` Census

Two platform-wide infrastructure gains lock Orbit 34 onto clean metal:

1. **8-Core Parallel Cold Seed (`91.50 s` cold for `126` bions):**
   [`cold_seed_bootstrap_witness.rish`](../../tools/fusion/cold_seed_bootstrap_witness.rish)
   copies the clean `fusion_sow` public projection (zero `vendor/`,
   `withheld=0`, `IDENT_CLEAN`) into a fresh pen, bootstraps `rye`, `rishi`,
   `parallel_lane_runner` (`#495`), and `grain-ww` from scratch, and executes
   **`126` flagship bions** in three race-free waves:
   - **Bootstrap (`1`):** `orbit_harvest`
   - **Wave 1 (`115` across `8` parallel OS lanes):** all disjoint flagship
     soaks, Sovereign-500 engines, and Orbit 34 services (`#501..#505`, `#507`)
   - **Wave 2 (`5` across `5` parallel OS lanes):** dependent builds
     (`con_tty`, `pier_doctor`, `fractal_storage_bench`, watershed WAL,
     `con_checklist`)
   - **Wave 3 (`5` serial tail):** `conifer_con_wal`, `conifer_con_socket_collab`,
     `parallel_lane_runner`, `sovereign_500_stack` (`#500`), and
     `grain_ww_service_doors` (`#506`).
2. **Hardened `build_census` Sweep (`2,139` targets, `0/80` drift):**
   [`build_census_run.rish`](../../tools/fusion/build_census_run.rish) clears
   stale worker lock pens ahead of each lane; our full `842 s` sweep across all
   `1,850` candidates and `289` libraries finished with zero timeouts, **`2,012`
   green**, **`8` Linux mendables** (down from `10`), and **`0` new failures**
   recorded in [`build_census.kyri`](../../modules/fusion/build_census.kyri).

---

## 6. Kirtan

Six zero-libc kernel engines wake behind one calm service door,
Signals, inotify, epoll HTTP, pidfd, eventfd, and flock hold the floor;
Eight parallel lanes carry one hundred twenty-six cold bions bright,
Geode shines clear on bare Linux metal under pure Radiant light!
