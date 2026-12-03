# `modules/` -- Scoped Claude Code Instructions

1. **Vantage Owns Every Surface (`modules/vantage/`):** All posture
   selection (`station_desktop`, `carry_tablet_split`, `carry_mobile_deck`),
   6-room state (`Bloom`, `Dimeroll`, `Resonance`, `Scribe`, `Blaze`, `Surf`),
   touch/palm/stylus reduction, and live write mutations live inside `Vantage`.
   Host shells (`terrarium/app/`, `terrarium/carry-tablet/`, WASM) hold zero
   duplicated app logic. The planned Terminal posture for piers and validators
   opens in [`vantage/terminal/README.md`](vantage/terminal/README.md).
2. **Resonance (`modules/resonance/` + `vantage/resonance_station.rye`):**
   Always named **`Resonance`** (`Lotus` retired). Unlocks the full 3-Zone Desktop
   DAW (Timeline + Undo, Stereo Mixer, 4-Slot FX Rack) in `Vantage Station`
   posture while serving the Field Stem Sketchpad in `Carry` postures.
3. **Conservation & Glasswall:** `Dimeroll` enforces `sum(nets) == 0`;
   `Soundnotice` (molt successor to `Earpiece`) requires hardware mic switch +
   bystander lamp + two-party consent + `secureZero`;
   `Pond` enforces explicit capability fences.
