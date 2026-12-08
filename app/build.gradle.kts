plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("com.google.gms.google-services")
}

// 앱 화면(index.html)의 APP_VERSION 을 그대로 버전 이름으로 사용
val appVersionName: String = Regex("APP_VERSION = '([^']+)'")
    .find(file("src/main/assets/index.html").readText())?.groupValues?.get(1) ?: "1.0.0"
// GitHub Actions 실행 번호를 버전 번호로 사용 (새 APK가 항상 더 높은 번호 → 덮어 설치 가능)
val appVersionCode: Int = System.getenv("GITHUB_RUN_NUMBER")?.toIntOrNull() ?: 1

android {
    namespace = "com.screenjoin.app"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.screenjoin.app"
        minSdk = 26
        targetSdk = 35
        versionCode = appVersionCode
        versionName = appVersionName
    }

    // 어느 컴퓨터에서 빌드해도 같은 서명 → 웹에서 받은 새 APK를 기존 앱 위에 그대로 설치
    signingConfigs {
        getByName("debug") {
            storeFile = file("signing/screenjoin-debug.jks")
            storePassword = "android"
            keyAlias = "androiddebugkey"
            keyPassword = "android"
        }
    }

    buildTypes {
        // 휴대폰에 배포하는 APK는 release(디버그 아님)로 만들고, 기존과 같은 키로 서명
        // → 이미 설치된 앱 위에 그대로 업데이트되고, Play 프로텍트 검사에서 덜 막힘
        release {
            signingConfig = signingConfigs.getByName("debug")
            isDebuggable = false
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
