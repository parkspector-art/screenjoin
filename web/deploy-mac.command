#!/bin/bash
cd "$(dirname "$0")"
echo ""
echo " 스크린조인을 Firebase 호스팅에 올립니다."
echo " (처음 한 번은 Google 로그인 창이 열립니다. Firebase 프로젝트를 만든 계정으로 로그인하세요.)"
echo ""
if ! command -v node >/dev/null 2>&1; then
  echo " [!] Node.js가 설치되어 있지 않습니다. https://nodejs.org 에서 LTS 버전을 설치한 뒤 다시 실행해 주세요."
  read -n 1 -s -r -p " 아무 키나 누르면 닫힙니다."
  exit 1
fi
# 최신 안드로이드 설치 파일(APK)을 받아 public/screenjoin.apk 로 넣기 (웹의 '앱 설치' 메뉴에서 내려받음)
if command -v git >/dev/null 2>&1 && git fetch --quiet origin apk-download \
   && git show FETCH_HEAD:screenjoin.apk > public/screenjoin.apk.tmp; then
  mv -f public/screenjoin.apk.tmp public/screenjoin.apk && echo " [i] 최신 APK를 넣었습니다."
else
  rm -f public/screenjoin.apk.tmp
  echo " [i] 최신 APK를 받지 못해 건너뜁니다. 웹의 '앱 설치'에는 홈 화면 추가 안내만 보입니다."
fi
npx --yes firebase-tools@13 login
npx --yes firebase-tools@13 deploy --only hosting,firestore:rules --project screenjoin-9ffa3
echo ""
echo " 완료되면 휴대폰에서 https://screenjoin-9ffa3.web.app 을 여세요."
read -n 1 -s -r -p " 아무 키나 누르면 닫힙니다."
