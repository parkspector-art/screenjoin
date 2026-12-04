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
npx --yes firebase-tools@13 login
npx --yes firebase-tools@13 deploy --only hosting,firestore:rules --project screenjoin-9ffa3
echo ""
echo " 완료되면 휴대폰에서 https://screenjoin-9ffa3.web.app 을 여세요."
read -n 1 -s -r -p " 아무 키나 누르면 닫힙니다."
