// 20261215.040000-est -- Grain Terrarium Kotlin JNI Bridge (GrapheneOS + Android)
// Matches pure .glow contract: modules/apps/mycelium/kotlin_graphene_jni_bridge.glow (#853)
package org.grainww.terrarium

object GrainTerrariumBridge {
    const val ABI_ARM64_V8A = 1
    const val ABI_RISCV64 = 2
    const val FLAVOR_GRAPHENEOS = 1
    const val FLAVOR_AOSP_ANDROID = 2
    const val GMS_TELEMETRY_ALLOWED = 0

    init {
        System.loadLibrary("grain_terrarium_jni")
    }

    external fun nativeBootConstellation(
        abi: Int,
        flavor: Int,
        ramOnlyBlazepod: Int,
        handleLen: Int
    ): Long

    external fun nativeRenderBrushstrokeFrame(
        rgbaBuffer: ByteArray,
        width: Int,
        height: Int,
        strideBytes: Int
    ): Int

    external fun nativeComlinkRcConnect(
        configBrixPath: String,
        authorizedKeysPath: String
    ): Int

    external fun nativeZeroizeVolatileKeys(): Int
}
