# 09 -- A Tiny Garden Game (`skate` Interactive SLC)

**Language:** EN - **Voice:** Kyri - **Style:** Teacher & Radiant (Wing-Beside-You)
**Prerequisites:** [Chapter 08](08-painting-pixels-and-sprites.md).

---

## 1. How a Game Runs at 60 Frames Per Second Clean of Reds

Every interactive game or app in **`modules/brushstroke/skate/`** follows one calm loop:

```text
  (Old Garden State + Mac Keypress)  -->  Pure Glow Fold  -->  (New Garden State + FrameGrid)
```

Because the state machine is **pure** (`|_` + `=^` + `%=`), pressing `Left Arrow`, `Right Arrow`, or `Space` (to plant a seed!) is 100% replayable: feed the same keypresses back in and the exact same garden blooms on screen!

Inspect the pure layout and scene gates inside [`modules/brushstroke/`](../../../brushstroke/README.md) and [`modules/skate/`](../../../skate/README.md) to see how Skate keeps visual state deterministic.

---

## 2. Clear-Written Pure State Folds (`|_` + `=^` + `%=`)

Look up [`|_` (`barcab`)](../../../../docs-geode/api/runes/barcab.md), [`=^` (`tisket`)](../../../../docs-geode/api/runes/tisket.md), and [`%=` (`centis`)](../../../../docs-geode/api/runes/centis.md) in the [62-Page Glow Rune Atlas](../../../../docs-geode/api/runes/README.md), then inspect [`modules/skate/skate_router.glow`](../../../skate/skate_router.glow) (`./tools/.build/grain-ww tidyup check modules/skate/skate_router.glow`) to see [`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md) in live Skate code!

Next: **[10 -- Singing in Pure Math (`resonance` Music Sketchpad SLC)](10-singing-in-pure-math-with-resonance.md)** | *Home:* [Tree Root](../../../../README.md) &middot; [Bloom Series Map](README.md) &middot; [Clear-Written Canon](../../../../context/CLEAR_WRITING.md)
