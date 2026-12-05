@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo  스크린조인을 Firebase 호스팅에 올립니다.
echo  (처음 한 번은 Google 로그인 창이 열립니다. Firebase 프로젝트를 만든 계정으로 로그인하세요.)
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo  [!] Node.js가 설치되어 있지 않습니다. https://nodejs.org 에서 LTS 버전을 설치한 뒤 다시 실행해 주세요.
  pause
  exit /b 1
)
rem 최신 안드로이드 설치 파일(APK)을 받아 public\screenjoin.apk 로 넣기 (웹의 '앱 설치' 메뉴에서 내려받음)
where git >nul 2>nul
if errorlevel 1 (
  echo  [i] Git이 없어 최신 APK는 건너뜁니다. 웹의 '앱 설치'에는 홈 화면 추가 안내만 보입니다.
) else (
  git fetch --quiet origin apk-download && git show FETCH_HEAD:screenjoin.apk > public\screenjoin.apk.tmp && move /y public\screenjoin.apk.tmp public\screenjoin.apk >nul && echo  [i] 최신 APK를 넣었습니다.
  if exist public\screenjoin.apk.tmp del public\screenjoin.apk.tmp
)
call npx --yes firebase-tools@13 login
call npx --yes firebase-tools@13 deploy --only hosting,firestore:rules --project screenjoin-9ffa3
echo.
echo  완료되면 휴대폰에서 https://screenjoin-9ffa3.web.app 을 여세요.
pause
