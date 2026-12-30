// 20261215.040000-est -- Carry RLCD & Mobile Surface View (Zero GMS, bl=0)
// Honors Jun'ichiro Tanizaki's calm integer cubic easing & Conifer keyboard routing.
package org.grainww.terrarium

class CarryRlcdSurfaceView(
    val widthPx: Int = 1280,
    val heightPx: Int = 800,
    val flavor: Int = GrainTerrariumBridge.FLAVOR_GRAPHENEOS
) {
    val bytesPerPixel: Int = 4
    val strideBytes: Int = widthPx * bytesPerPixel
    val backlightPwm: Int = 0
    val isTabletFourPane: Boolean = widthPx >= 960
    private val frameBytes = ByteArray(strideBytes * heightPx)

    fun presentFrame(): Int {
        require(backlightPwm == 0) { "Carry RLCD enforces bl=0 solar-reflective mode" }
        require(strideBytes == widthPx * 4) { "RGBA8888 stride mismatch" }
        return GrainTerrariumBridge.nativeRenderBrushstrokeFrame(
            frameBytes,
            widthPx,
            heightPx,
            strideBytes
        )
    }

    fun onPowerDropZeroize(): Int {
        frameBytes.fill(0)
        return GrainTerrariumBridge.nativeZeroizeVolatileKeys()
    }
}
