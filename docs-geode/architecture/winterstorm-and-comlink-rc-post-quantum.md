# Winterstorm Strong-House DST & Comlink RC Post-Quantum Transport (`Geode #193/193`)

> *Built for the gale before the first cloud forms: seven deterministic storm classes, ML-KEM-768 + SHA3-WOTS+ resilience, roaming UDP sessions, and `188/188` zero-`-lc` kernel doors.*

- **Voice:** Outreach Reya (Teacher-at-the-Door, `0.0%` negation)
- **Chronological stamp:** `20261230.125845` (EST)
- **Return Home:** [Grain Root](../../README.md) · [Operator Geode](../README.md) · [Lexicon](../../LEXICON.md) · [Map](../../MAP.md)

---

## 1. Why We Build Strong Houses Against Winterstorm

Every distributed computer faces weather. Packets drop on mountain roads,
laptops sleep mid-sentence, NAT gateways shift addresses overnight, clocks
drift, links partition across regions, and frontier mathematical intelligence
can shorten the shelf life of algebraic assumptions overnight.

Grain names every distributed-systems failure class a **Storm** (our
distributed-systems sibling of `reds` in [`LEXICON.md`](../../LEXICON.md))
and tests every module inside [`modules/winterstorm/`](../../modules/winterstorm/README.md)
before shipping a single byte to citizens. Rather than hoping calm skies
persist, we run deterministic multi-seed simulation across all seven storm
classes -- blackout, packet drop, NAT rebind, clock skew, silent bitflip,
asymmetric split-brain, and crash-reboot -- on every movement via:

```sh
./tools/.build/grain-ww winterstorm --fuzz <seed> 2048
```

When a seed surfaces a crack in the roof, replaying that exact integer seed
reproduces the exact fault sequence byte for byte until the house holds tight.

---

## 2. The Nine Clear-Written Comlink RC Twins & Live Metal Gate

Inside Ring-2 [`modules/comlink/`](../../modules/comlink/README.md), nine
Clear-Written `.glow` Mirror-Rye twins (`#1,105..#1,113`) plus one unified
zero-`-lc` live metal gate (`#1,114`) bring post-quantum remote access
(`comlink rc`) to **HISTORIC `360/360` Mirror-Rye** and **HISTORIC `1,290`
confirmations (`2,335/2,335` live programs, `0` ring climbs)**:

| Bion | Source | Proven Contract |
|---|---|---|
| **`#1,105`** | [`comlink_rc_pq_handshake.glow`](../../modules/comlink/comlink_rc_pq_handshake.glow) | ML-KEM-768 hybrid key exchange (`1,568`-byte encapsulation, `256`-bit shared secret, `3` rounds, zero classical downgrade) |
| **`#1,106`** | [`comlink_rc_brix_config.glow`](../../modules/comlink/comlink_rc_brix_config.glow) | Declarative `.grain-ww/comlink/rc/config.brix` & `authorized_keys.brix` scrub-safe config validation |
| **`#1,107`** | [`comlink_rc_aes_ratchet.glow`](../../modules/comlink/comlink_rc_aes_ratchet.glow) | AES-256-GCM-SIV forward-secret session ratchet (`128`-bit nonce, bounded rekey window, zeroized prior keys) |
| **`#1,108`** | [`comlink_rc_hash_sig_fallback.glow`](../../modules/comlink/comlink_rc_hash_sig_fallback.glow) | Pure hash-based SHA3-WOTS+ Merkle fallback (`67` chains, `w=16`, zero algebraic dependency, zero leaf reuse) |
| **`#1,109`** | [`comlink_rc_roaming_udp.glow`](../../modules/comlink/comlink_rc_roaming_udp.glow) | Mosh-class roaming UDP (`60000..61000`) with zero-drop IP migration and monotonic roam epochs |
| **`#1,110`** | [`comlink_rc_terrarium_onboard.glow`](../../modules/comlink/comlink_rc_terrarium_onboard.glow) | Terrarium Carry, Mobile, and Pier first-run onboarding with pinned server fingerprint verification |
| **`#1,111`** | [`comlink_rc_winterstorm_dst.glow`](../../modules/comlink/comlink_rc_winterstorm_dst.glow) | `375`-peer, `7`-storm Winterstorm deterministic simulation contract with zero silent corruption |
| **`#1,112`** | [`comlink_rc_pq_session_audit.glow`](../../modules/comlink/comlink_rc_pq_session_audit.glow) | Continuous PQ suite lock (`768`), bounded key rotation cadence, and zero-leak audit ring |
| **`#1,113`** | [`comlink_rc_pq_seal.glow`](../../modules/comlink/comlink_rc_pq_seal.glow) | `9/9` Orbit Seal crossing **HISTORIC `360/360` Mirror-Rye** |
| **`#1,114`** | [`comlink_rc_pq_gate.rye`](../../modules/comlink/comlink_rc_pq_gate.rye) | Unified zero-`-lc` live metal gate importing all `9` lowered twins, driving `375`-peer `7`-storm replay & `67`-chain WOTS+ verification |

---

## 3. Live Kernel Doors & `715/715` Cold-Seed Confirmation

- **Unified CLI Front Doors (`188/188`):** Wired `rcpqseal` (`#187`) and
  `rcpqgate` (`#188`) into [`languages/rishi/grain_ww_cli.rye`](../../languages/rishi/grain_ww_cli.rye),
  alongside the primary `./tools/.build/grain-ww winterstorm` command.
- **Zero-Vendor Isolated Cold-Seed (`715/715`):** Verified from a clean
  public seed projection (`FUSION_SOW_DELTA withheld=0`) on **Zig `0.17.1`**
  with `RYE_PID_SHADOWS=1` in **`338.46 s`** (`0.473 s/bion`, `27.2 s` cold
  bootstrap, `188/188` live kernel doors, `360/360` Mirror-Rye parity).

---

## 4. Return Home

- [Grain Root (`README.md`)](../../README.md)
- [Operator Geode Index (`docs-geode/README.md`)](../README.md)
- [Winterstorm Module (`modules/winterstorm/README.md`)](../../modules/winterstorm/README.md)
- [Comlink Module (`modules/comlink/README.md`)](../../modules/comlink/README.md)
- [The Return That Feeds Everyone](../../foundations/20261214-160200_the-return-that-feeds-everyone.md)
