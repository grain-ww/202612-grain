// 20261215.040000-est -- Zero-GMS Reproducible Gradle Build (GrapheneOS + Android)
plugins {
    id("com.android.application") version "8.7.0"
    id("org.jetbrains.kotlin.android") version "2.0.21"
}

android {
    namespace = "org.grainww.terrarium"
    compileSdk = 35

    defaultConfig {
        applicationId = "org.grainww.terrarium"
        minSdk = 31
        targetSdk = 35
        versionCode = 20261215
        versionName = "20261215.040000"
        ndk {
            abiFilters += listOf("arm64-v8a", "riscv64")
        }
    }

    flavorDimensions += "sovereignty"
    productFlavors {
        create("grapheneos") {
            dimension = "sovereignty"
            buildConfigField("int", "GRAIN_FLAVOR", "1")
            buildConfigField("boolean", "HARDENED_MALLOC", "true")
        }
        create("android") {
            dimension = "sovereignty"
            buildConfigField("int", "GRAIN_FLAVOR", "2")
            buildConfigField("boolean", "HARDENED_MALLOC", "false")
        }
    }

    buildFeatures {
        buildConfig = true
    }
}

dependencies {
    // Zero Google Mobile Services (GMS), zero telemetry, pure Kotlin + Grain JNI.
}
