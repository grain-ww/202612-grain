# 06 -- Two Macs Talking Across the Room (`comlink` P2P Chat SLC)

**Language:** EN - **Voice:** Kyri - **Style:** Teacher & Radiant (Wing-Beside-You)
**Prerequisites:** [Chapter 05](05-your-sovereign-name-card.md).

---

## 1. How Comlink Carries a Turn Safely

When you send a message across Wi-Fi or the internet in **`modules/comlink/`**, your words travel inside a fixed-size encrypted **112-byte** (or **1,200-byte**) UDP packet authenticated by your **Kumara** key:

- Fixed packet ceilings prevent memory-exhaustion attacks,
- Vowel-free local test piers (`modules/comlink/constel/`) let you practice on your own Mac (`127.0.0.1` loopback) with zero chance of accidentally messaging a real ship on the public network!

---

## 2. Verify Comlink Topology on Your Mac

Inspect [`modules/comlink/README.md`](../../../comlink/README.md) and [`modules/comlink/glow/fold-comlink-turn.glow`](../../../comlink/glow/fold-comlink-turn.glow), then check Comlink's Clear-Written Glow fold live:

```sh
./tools/.build/grain-ww tidyup check modules/comlink/glow/fold-comlink-turn.glow
```

Every `comlink` `.glow` file follows [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) with plain vowel-bearing fields and Teacher-at-the-Door `::` headers; look up [`;;` (`micmic`)](../../../../docs-geode/api/runes/micmic.md) in the [62-Page Glow Rune Atlas](../../../../docs-geode/api/runes/README.md) to see how wire slices stay bounded!

Next: **[07 -- Installing Tools Over the Wire (`comlink parcel` SLC)](07-installing-tools-with-comlink-parcel.md)** | *Home:* [Tree Root](../../../../README.md) &middot; [Bloom Series Map](README.md) &middot; [Clear-Written Canon](../../../../context/CLEAR_WRITING.md)
