plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("com.google.gms.google-services")
}

android {
    namespace = "com.screenjoin.app"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.screenjoin.app"
        minSdk = 26
        targetSdk = 35
        versionCode = 1
        versionName = "1.0.0"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }
}

dependencies {
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.activity:activity-ktx:1.9.3")
    implementation("androidx.webkit:webkit:1.12.1")
    // 화면은 웹(HTML) + Firebase JS SDK로 동작합니다.
    // 푸시 알림 등 네이티브 Firebase 기능이 필요하면 아래 BoM에 라이브러리를 추가하세요.
    implementation(platform("com.google.firebase:firebase-bom:33.7.0"))
}
