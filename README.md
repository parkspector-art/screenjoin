# 스크린조인 Android 앱 (com.screenjoin.app)

스크린조인 HTML 앱(`app/src/main/assets/index.html`)을 앱 화면(WebView)으로 띄우는 Android Studio 프로젝트입니다.
Firebase 프로젝트 `screenjoin-9ffa3` 설정(`app/google-services.json`)이 들어 있습니다.

## 실행 방법
1. Android Studio(최신 버전)에서 **Open** → 이 `ScreenJoinAndroid` 폴더를 엽니다.
2. Gradle Sync가 끝날 때까지 기다립니다. (처음엔 Gradle·라이브러리를 내려받느라 몇 분 걸려요)
   - "Gradle wrapper 파일이 없다"는 안내가 나오면 Android Studio가 제안하는 대로 생성/업데이트하면 됩니다.
   - AGP·Kotlin 버전 업그레이드 안내가 나오면 그대로 받아도 됩니다.
3. 에뮬레이터나 USB로 연결한 휴대폰을 고르고 ▶ Run 을 누릅니다.

## 설치 파일(APK) 만들기
### 방법 1. Android Studio
1. 메뉴 **Build → Build App Bundle(s) / APK(s) → Build APK(s)**
2. 완료 알림의 **locate** 를 누르면 `app/build/outputs/apk/debug/app-debug.apk` 가 열립니다.
3. 이 파일을 휴대폰으로 옮겨 실행하면 설치됩니다. (처음엔 '출처를 알 수 없는 앱 설치 허용'이 필요)

### 방법 2. GitHub (Android Studio 없이)
1. 이 폴더를 GitHub 저장소에 올립니다.
2. 저장소의 **Actions → 설치 파일(APK) 만들기 → Run workflow** (main 에 올릴 때마다 자동 실행)
3. 완료된 실행 화면 아래 **Artifacts → screenjoin-apk** 를 내려받아 압축을 풀면 APK 가 있습니다.

## 구조
| 파일 | 역할 |
|---|---|
| `app/src/main/assets/index.html` | 스크린조인 앱 화면 (Firebase 연결 버전) |
| `app/src/main/java/com/screenjoin/app/MainActivity.kt` | WebView 설정, 뒤로가기(열린 창 닫기), 외부 링크 열기 |
| `app/google-services.json` | Firebase Android 설정 |
| `app/build.gradle.kts` | 패키지명·버전(versionCode/versionName)·SDK 버전 |

- 화면은 `https://appassets.androidplatform.net/assets/index.html` 주소로 열립니다 (로그인·저장 유지용).
- 네이버 지도 등 외부 링크는 휴대폰의 브라우저/앱으로 열립니다.
- Tailwind·Firebase 라이브러리를 인터넷에서 불러오므로 **인터넷 연결이 필요**합니다.

## 화면(HTML) 수정하기
`app/src/main/assets/index.html` 을 새 버전으로 교체하고 다시 Run 하면 됩니다.

## Play 스토어 출시 전 체크
- `app/build.gradle.kts` 의 `versionCode` 를 올릴 때마다 1씩 증가
- **Build → Generate Signed App Bundle** 로 서명된 `.aab` 생성 (키스토어 파일과 비밀번호는 잃어버리지 않게 보관)
- Play Console이 요구하는 `targetSdk` 가 바뀌었으면 `compileSdk`/`targetSdk` 를 올리기
- 관리자 비밀번호(`ADMIN_INITIAL_PW`)는 HTML 안에 그대로 보이므로 출시 전 변경 권장
