# Sovereign-500 Zero-Libc Linux Kernel Production Stack

**Language:** EN
**Stamp:** `20261206.201229` (EST)
**Voice:** Teacher Reya / Ace / Kyri (Gauge + Radiant + Twilight)
**Style:** `0.0%` prose negation (`radiant_zero_neg_check`), pure 7-bit ASCII,
`<= 80` columns, public-seed-safe
**Status:** Living (`Room: checkable` -- all nine Orbit 33 bions
`#492..#500` execute live on Oregon metal, pass inside the `119`-bion
zero-`vendor/` cold seed in `132.03 s`, and sit at `0/80` `build_census`
drift across `2,133` living Rye targets!)

**Navigation:** [docs-geode Home](../README.md) |
[Production Static Stack](production-static-stack-molt-breach.md) |
[Fractal RAM-Only & VN-Mode Storage](fractal-ram-only-and-vn-mode-storage.md) |
[Bions Tutorial `011`](../tutorials/011-bions-on-metal-registry-laps-and-confirmations.md)

---

## 1. Five Hundred Bions on Bare Linux Syscalls

At **Capricorn 1240** (`6d8aa2c9`), Grain reached **`500` registered bions**,
**`676` proofs**, and **`1,750 / 1,764` live proven programs** (`99.2%`
repo-wide and `100.0%` of all Linux-buildable programs across `28 / 33` rooms
at `100%` live!). Every one of the nine Orbit 33 production engines
(`#492..#500`) compiles with **zero `-lc`**, **zero `libssl`**, **zero
`ncurses`**, and **zero ring climbs** (`0` climbs across `35` seated rooms),
talking straight to Linux kernel syscalls from static Rye binaries.

Across a single run of Historic Bion `#500`
([`sovereign_500_stack.rye`](../../modules/fusion/sovereign_500_stack.rye)),
**`35` real OS processes** exercise TCP streaming, Unix domain peer credentials,
kernel `sysinfo`, 8-core atomic worker queues, X25519 + Ed25519 +
ChaCha20-Poly1305 duplex tunnels, `mmap(MAP_SHARED)` lock-free shared-memory
rings, single-threaded `epoll` 8-client multiplexing, and kernel-sealed
`memfd_create` + zero-copy `sendfile(2)` streaming -- finishing in **`611 ms`**
under one deterministic SHA3-256 + Ed25519 receipt (`root=eac84352fac28641`)!

---

## 2. The Nine Orbit 33 Production Bions (`#492..#500`)

| `#` | Bion & Source | Ring | Kernel Primitives | Live Proof & Warm Time |
|---|---|---|---|---|
| `#492` | [`comlink_tcp_framed_broker.rye`](../../modules/comlink/comlink_tcp_framed_broker.rye) | `2` | `AF_INET` `SOCK_STREAM`, `TCP_NODELAY`, `MSG_NOSIGNAL`, atomic WAL | `7` procs, `96` frames, split/burst/reconnect, `13` ref (`200 ms`) |
| `#493` | [`amphora_unix_ipc_daemon.rye`](../../modules/amphora/amphora_unix_ipc_daemon.rye) | `2` | `AF_UNIX`, `SO_PEERCRED` PID/UID, ChaCha20-Poly1305, atomic WAL | `7` procs, `48` secrets, UID refusal, `14` ref (`197 ms`) |
| `#494` | [`pier_doctor.rye`](../../modules/fusion/pier_doctor.rye) | `1` | Linux `sysinfo(2)` + `7` canonical `.kyri` ledgers | `bions=500 parity=1 climbs=0 red=0 rung=0`, `12` ref (`247 ms`) |
| `#495` | [`parallel_lane_runner.rye`](../../modules/fusion/parallel_lane_runner.rye) | `1` | `8`-core OS threads, lock-free atomic work queue, `clock_gettime` | `1/4/8` lanes `3.72x` wall speedup, bit-exact root, `12` ref (`3,658 ms`) |
| `#496` | [`aead_tcp_tunnel.rye`](../../modules/crypto/aead_tcp_tunnel.rye) | `1` | `AF_INET` TCP + Ed25519 + X25519 ECDH + ChaCha20-Poly1305 ratchet | `4` procs, `256` records, `2` rekeys, MITM refusal, `14` ref (`277 ms`) |
| `#497` | [`shm_ring_ipc.rye`](../../modules/caravan/shm_ring_ipc.rye) | `1` | `open`, `ftruncate`, `mmap(MAP_SHARED)`, `64 B`-padded SPSC ring | `3` procs, `10,000` msgs / `156` wraps at `82k msgs/s`, `13` ref (`497 ms`) |
| `#498` | [`epoll_reactor_server.rye`](../../modules/comlink/epoll_reactor_server.rye) | `2` | `epoll_create1`, `epoll_ctl`, `epoll_wait`, `accept4(NONBLOCK)` | `9` procs (`8` live TCP clients), `256` frames, `leaked=0`, `13` ref (`120 ms`) |
| `#499` | [`amphora_sendfile_stream.rye`](../../modules/amphora/amphora_sendfile_stream.rye) | `2` | `memfd_create(MFD_ALLOW_SEALING)`, `fcntl(F_ADD_SEALS)`, `sendfile(2)` | `2` procs, `2 MiB` in `1` syscall, post-seal `EPERM`, `13` ref (`409 ms`) |
| `#500` | [`sovereign_500_stack.rye`](../../modules/fusion/sovereign_500_stack.rye) | `1` | Multi-process orchestrator, SHA3-256 + Ed25519, `fsync` + `rename` | All `8` engines / `35` procs in `611 ms`, disk verify, `14` ref (`2,446 ms`) |

Alongside those nine bions, **Taurus 1232** upgraded zero-`ncurses` Conifer
`con --tty` (`#480`) with live Caravan multi-buffer editing (`:e`, `:bn`,
`:bp`, `:b`), per-buffer atomic `:w`/`:wq` + Ring-0 auto-WAL, and dynamic
`TIOCGWINSZ` resize handling proven over a real Linux `/dev/ptmx` + `/dev/pts`
PTY (`30x100 -> 40x120`).

---

## 3. Unified `grain-ww` Front Doors & Atomic Receipts

Stewards reach the live kernel stack from
[`grain_ww_cli.rye`](../../languages/rishi/grain_ww_cli.rye) using calm,
reproducible commands:

```sh
# 1. Inspect all 7 canonical ledgers + live Linux kernel RAM/procs
./tools/.build/grain-ww doctor --pier

# 2. Run Sovereign-500 self-checks or live 8-engine / 35-proc Ed25519 seal
./tools/.build/grain-ww stack attest
mkdir -p /tmp/s500_run
./tools/.build/grain-ww stack attest tools/.build /tmp/s500_run /tmp/s500_run/receipt.kyri
./tools/.build/grain-ww stack verify /tmp/s500_run/receipt.kyri

# 3. Run TCP framed broker or AF_UNIX + SO_PEERCRED AEAD daemon doors
./tools/.build/grain-ww comlink tcp
./tools/.build/grain-ww amphora ipc
```

Every Sovereign-500 `.kyri` receipt (`format sovereign-500-receipt-v1`) writes
to `<path>.tmp`, flushes with `fsync(2)`, and commits atomically with
`rename(2)`. Any 1-bit flip in `root`, `pubkey`, or `sig` reads
`REFUSED SignatureInvalid` on `grain-ww stack verify`.

---

## 4. Cold-Seed Proof & Full `build_census` Baseline

Every promise above holds independently outside the working pier:

- **Zero-`vendor/` Cold Seed (`119` Flagship Bions):**
  [`cold_seed_bootstrap_witness.rish`](../../tools/fusion/cold_seed_bootstrap_witness.rish)
  copies the projected public seed (`closure=7589ee77ef1eaa7b`, `withheld=0`,
  `IDENT_CLEAN`, `NO_PERSONAL`), bootstraps Rye and Rishi from scratch with
  zero `vendor/` tree, and executes all **`119` flagship bions** -- including
  every Orbit 33 engine `#492..#500` -- GREEN in **`132.03 s`** (`132,033 ms`),
  recorded in [`registry.kyri`](../../tools/witness/registry.kyri) and
  [`seconds.kyri`](../../tools/witness/seconds.kyri).
- **Full `2,133`-Target Build Census (`0/80` Drift):**
  [`build_census.kyri`](../../modules/fusion/build_census.kyri) sweeps all
  `1,844` executable candidates and `289` libraries (`2,133` total targets,
  `2,004` building clean, `10` Linux mendable + `119` host-bound = `129`,
  `82` below first reading `211`), anchored cleanly at `6d8aa2c9`.

---

## 5. Key Engineering Patterns Kept on Metal

1. **Disable Nagle on fragmented RPC streams:** Setting `TCP_NODELAY = 1` cut
   Bion `#492` warm latency **`19.8x`** (`3,963 ms -> 200 ms`) by clearing
   Linux Nagle + `40 ms` delayed-ACK stalls on 5-byte split writes.
2. **Guard every socket send with `MSG_NOSIGNAL`:** Disconnect tests stay
   deterministic inside multi-process clusters by converting broken-pipe
   signals into explicit `EPIPE` errors handled cleanly in Rye.
3. **Seal memory artifacts in the kernel before zero-copy send:** Combining
   `memfd_create(MFD_ALLOW_SEALING)` with `F_ADD_SEALS` (`WRITE | SHRINK |
   GROW | SEAL`) lets the Linux kernel itself refuse post-seal mutation with
   `EPERM`, while `sendfile(2)` streams `2 MiB` straight from kernel pages into
   the socket in a single syscall.
4. **Stay inside Ring ceilings and `<= 80` columns:** Every Orbit 33 engine
   imports only `std` or lower-ring modules, keeping `ring_census` at `0`
   climbs and all `17` walled rooms held to `80` columns.
