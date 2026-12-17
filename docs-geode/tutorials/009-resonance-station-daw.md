# `009` -- Resonance Desktop DAW in Vantage Station

**Nav:** [<- Previous: `008` Vantage & Carry Surfaces](008-vantage-and-carry-interfaces.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `010` Walking One Lane Lease ->](010-walking-one-lane-lease-on-metal.md)

**Language:** EN
**Stamp:** `20261205.121223` (EST)
**Voice:** Teacher Reya / Ace / Kyri
**Style:** Teacher + Radiant + Twilight (`0.0%` prose negation, pure 7-bit
ASCII, public-seed-safe)
**Status:** Living (`Room: mixed` -- `modules/resonance/` 48 kHz DSP engine,
`WOOD` stewardship ledger, and `Vantage` Station layout compile and self-test
on metal; interactive macOS GUI launch requires a local desktop host)
**Related:** [`008` Vantage & Carry Surfaces](008-vantage-and-carry-interfaces.md)
| [`001` Living Garden](001-glow-rye-riscv-and-the-living-garden.md) |
[`../../modules/resonance/README.md`](../../modules/resonance/README.md) |
[`../architecture/market-loom-pollen-and-exchange.md`](../architecture/market-loom-pollen-and-exchange.md)

---

## In This Guide

- [1. One Session, Posture-Adaptive Depth](#1-one-session-posture-adaptive-depth)
- [2. Launching Live & Proving the DSP Engine](#2-launching-live--proving-the-dsp-engine)
- [3. Next Doors After the Tutorials](#3-next-doors-after-the-tutorials)
- [Kirtan](#kirtan)

---

## 1. One Session, Posture-Adaptive Depth

Inside `modules/vantage/resonance_station.rye` and
`modules/resonance/dsp_engine.rye`, **Vantage** adapts **Resonance**
automatically to your device's posture while sharing one declarative `.brix`
session and one conserved `WOOD` studio token ledger:

- **Vantage Station (`>= 960dp` Desktop Workstation):** Opens the full
  **Three-Zone Desktop DAW**:
  1. **Zone 1 -- Multi-Track Timeline:** Reversible clip regions
     (`start_bar`, `len_bars`) backed by instant Weave Undo
     (`undo_timeline_edit`).
  2. **Zone 2 -- Stereo Mixer Console:** Per-track `gain_permille` faders,
     constant-headroom `pan_pct` (`-100..+100`), true solo-in-place (`[S]`),
     mute (`[M]`), and stereo `PeakL`/`PeakR` meters.
  3. **Zone 3 -- 4-Slot Insert FX Rack:** Series `TiltEQ -> BusComp -> Limiter`
     mastering chain with **Simple vs Expert** faces and **Delta Solo**
     (auditioning `wet - dry` in isolation).
- **Carry Tablet & Carry Mobile (`< 960dp`):** Presents a calm, glare-free
  **Field Stem Sketchpad** synced over `Blaze` directly to your Station desk.

---

## 2. Launching Live & Proving the DSP Engine

On a local macOS workstation, launch the interactive Vantage shell:

```sh
languages/rishi/bin/grain-ww vantage
```

Select **Resonance** in the top bar: in **Station** posture (`1200dp`), all
three desktop DAW zones appear immediately; click **Cycle Posture** to watch
the identical `.brix` session fold cleanly into Carry Tablet and Carry Mobile.

On any Linux or macOS terminal (including a headless Oregon pier), prove the
unified Mycelium token ring carrying `WOOD` studio patronage on live metal:

```sh
languages/rishi/bin/rishi run tools/market/mycelium_token_ring_witness.rish
```

---

## 3. Next Doors After the Tutorials

You have walked through `009`! Continue into
[`010` Walking One Lane Lease on Metal](010-walking-one-lane-lease-on-metal.md),
or step onward into:

- **Operations & Declared NixOS Piers:**
  [`../operations/a-pier-in-oregon-on-google-cloud.md`](../operations/a-pier-in-oregon-on-google-cloud.md)
  and [`../operations/brix-infusion-and-jailed-custody.md`](../operations/brix-infusion-and-jailed-custody.md)
- **Architecture & Measured Compiler Tables:**
  [`../architecture/glow-mill-runes-and-passes-measured.md`](../architecture/glow-mill-runes-and-passes-measured.md)
  and [`../architecture/module-ring-and-root-audit.md`](../architecture/module-ring-and-root-audit.md)
- **Full Wiki Trailhead:** [`000-index.md`](000-index.md)

---

**Nav:** [<- Previous: `008` Vantage & Carry Surfaces](008-vantage-and-carry-interfaces.md) |
[`000` Tutorials Index](000-index.md) | [`docs-geode Home`](../README.md) |
[Next: `010` Walking One Lane Lease ->](010-walking-one-lane-lease-on-metal.md)

## Kirtan

Three studio zones fold softly to the hand,
One session sings on desk or sunlit field;
Pure 48 kHz sound across the land,
Where craft and timber keep their harvest sealed.
