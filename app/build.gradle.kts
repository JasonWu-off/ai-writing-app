plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.kotlin.android)
    alias(libs.plugins.kotlin.compose)
    alias(libs.plugins.licensee)
}

android {
    namespace = "com.aiwriting.app"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.aiwriting.app"
        minSdk = 26
        targetSdk = 34
        versionCode = 1
        versionName = "0.1.0-wp1.0"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    buildFeatures {
        compose = true
    }
}

// 许可证策略来自受保护路径 config/license-allowlist.txt（由监督方维护）。
// 此处逐项显式声明，与 allowlist 保持一致；改动需走 docs/REVIEW.md。
licensee {
    allow("Apache-2.0")
    allow("MIT")
    allow("BSD-2-Clause")
    allow("BSD-3-Clause")
    allow("ISC")
    allow("0BSD")
    allow("Unlicense")
    allow("CC0-1.0")
    allow("Unicode-3.0")
    allow("Unicode-DFS-2016")
    allow("Zlib")
    allow("BSL-1.0")
    allow("PostgreSQL")
    allow("Python-2.0")
}

dependencies {
    implementation(libs.androidx.core.ktx)
    implementation(libs.androidx.lifecycle.runtime.ktx)
    implementation(libs.androidx.activity.compose)
    implementation(platform(libs.androidx.compose.bom))
    implementation(libs.androidx.ui)
    implementation(libs.androidx.ui.graphics)
    implementation(libs.androidx.ui.tooling.preview)
    implementation(libs.androidx.material3)
    debugImplementation(libs.androidx.ui.tooling)

    testImplementation(libs.junit)
}
