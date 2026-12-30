# 10 -- Singing in Pure Math (`resonance` Music Sketchpad SLC)

**Language:** EN - **Voice:** Kyri - **Style:** Teacher & Radiant (Wing-Beside-You)
**Prerequisites:** [Chapter 09](09-a-tiny-garden-game-in-skate.md).

---

## 1. Sound Waves Are Numbers Dancing 48,000 Times a Second

In **`modules/resonance/`**, your Mac's speakers play music by reading `48,000` numbers per second (**48 kHz PCM**):

- **`modules/resonance/composition/`** turns plain musical notes and rhythms into smooth waveforms with zero audio dropouts (because **Tally** never pauses for garbage collection!),
- **`modules/resonance/mikrophone/`** (*the firmware that forgets*) records your voice into a bounded ring buffer and cryptographically wipes unkept audio so your privacy stays whole.

---

## 2. Clear-Written Audio Folds in Glow

Open [`modules/resonance/glow/fold-resonance-session.glow`](../../../resonance/glow/fold-resonance-session.glow) to read how Resonance guards 48 kHz session parameters in plain-English Clear-Written Glow ([`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)), run `./tools/.build/grain-ww tidyup check modules/resonance/glow/fold-resonance-session.glow`, and browse [`|-` (`barhep`)](../../../../docs-geode/api/runes/barhep.md) in the [62-Page Glow Rune Atlas](../../../../docs-geode/api/runes/README.md)!

Next: **[11 -- Meeting Gemini Safely (`comlink-gemini` TAME Package SLC)](11-meeting-gemini-safely.md)** | *Home:* [Tree Root](../../../../README.md) &middot; [Bloom Series Map](README.md) &middot; [Clear-Written Canon](../../../../context/CLEAR_WRITING.md)
