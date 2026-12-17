# 05 -- Your Sovereign Name Card (`kumara` Profile SLC)

**Language:** EN - **Voice:** Kyri - **Style:** Teacher & Radiant (Wing-Beside-You)
**Prerequisites:** [Chapter 04](04-plain-names-for-powerful-rooms.md).

---

## 1. Owning Your Own Identity Without a Password Server

On the old web, a company owns your username and can lock your account overnight. In Grain, **`modules/kumara/`** uses **Ed25519 public-key cryptography**:

- Your **secret key** stays solely on your Mac,
- Your **public key** (`32` bytes) is your mathematical seal that friends can verify anywhere offline or online.

---

## 2. Build and Prove `kumara` on Your Mac

Paste these two lines into `Terminal.app`:

```sh
mkdir -p modules/kumara/bin
languages/rye/bin/rye build modules/kumara/kumara.rye -femit-bin=modules/kumara/bin/kumara && modules/kumara/bin/kumara selftest
```

Notice the two lines printed:
1. First, `kumara` signs a real message and verifies it,
2. Second, `kumara` flips a single byte in a tampered message and confirms **`tampered message refused -- GREEN unwelcome path`**.

---

## 3. Read Clear-Written Identity Rules in Glow

Open [`modules/kumara/skate_identity.glow`](../../../kumara/skate_identity.glow) to see how key rotation, revocation, and post-quantum signing rules are written in plain-English Clear-Written Glow ([`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)). Check it directly with `./tools/.build/grain-ww tidyup check modules/kumara/skate_identity.glow` and browse [`~|` (`sigbar`)](../../../../docs-geode/api/runes/sigbar.md) in the [62-Page Glow Rune Atlas](../../../../docs-geode/api/runes/README.md)!

Next: **[06 -- Two Macs Talking Across the Room (`comlink` P2P Chat SLC)](06-two-macs-talking-over-comlink.md)** | *Home:* [Tree Root](../../../../README.md) &middot; [Bloom Series Map](README.md) &middot; [Clear-Written Canon](../../../../context/CLEAR_WRITING.md)
