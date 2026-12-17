# Grain Terrarium Carry RLCD & Mobile Wrapper (`Kotlin` for GrapheneOS + Android)

**Stamp:** `20261215.040000` (EST -- Orbit `125` / Sagittarius `1,869`, Bion `#856`)
**Myofascia Home:** [Tree Root](../../../README.md) ->
[Docs Geode](../../../docs-geode/README.md) ->
[Brushstroke Geode #161](../../../docs-geode/architecture/brushstroke-conifer-compositor-and-smilies.md) ->
[Dive Geode #162](../../../docs-geode/architecture/dive-flagship-community-app-and-husk-profiles.md) ->
[Prepended Dive/RC Board](../../../active-pulp-ww/projects/dive-brushstroke-smilies-rc-and-mosh.md)

---

## Dual-Flavor Sovereign Mobile & Carry RLCD Architecture

This Linux-buildable Kotlin JNI wrapper hosts Grain's zero-`-lc` Brushstroke
compositor, `dive` community client, `smilies` pixel renderer, and `comlink rc`
post-quantum remote connect on BOTH **GrapheneOS** (hardened `arm64-v8a` /
`riscv64`, zero GMS) and **AOSP Android** (`1280x800` Carry RLCD tablet +
`412x915` mobile) while preserving RAM-only `Blazepod` (`tally-ram`) volatile
zeroize semantics on power drop.

- **Contract Heart:** [`kotlin_graphene_jni_bridge.glow`](../../apps/mycelium/kotlin_graphene_jni_bridge.glow) (`#853`, Mirror-Rye `155/155`)
- **Live Simulation Verification:** [`constellation_sim_live.rye`](../../apps/mycelium/constellation_sim_live.rye) (`#856`)
- **macOS/iOS Swift Terrarium Bookmark:** Tracked for Apple hardware in Quest `26` (`Orbit 130`).

## Files

| File | Role |
|---|---|
| [`GrainTerrariumBridge.kt`](GrainTerrariumBridge.kt) | Typed Kotlin JNI external declarations for Constellation boot, Brushstroke RGBA8888 blit, `comlink rc` PQ connect, and `tally-ram` key zeroize |
| [`CarryRlcdSurfaceView.kt`](CarryRlcdSurfaceView.kt) | Backlight-free (`bl=0`) Carry RLCD `1280x800` tablet & `412x915` mobile surface with Tanizaki cubic easing & Conifer `hjkl` keyboard dispatch |
| [`build.gradle.kts`](build.gradle.kts) | Zero-GMS reproducible Gradle build with `grapheneos` and `android` product flavors (`arm64-v8a`, `riscv64`) |
