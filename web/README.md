# 스크린조인 웹 배포 (Firebase 호스팅)

이 폴더를 Firebase 호스팅에 올리면 휴대폰 브라우저에서 **https://screenjoin-9ffa3.web.app** 으로 바로 쓸 수 있습니다.
(설치 파일 없이 로그인·조인방·채팅·관리자 기능이 모두 동작)

## 올리는 방법 (컴퓨터에서 한 번)
1. https://nodejs.org 에서 **LTS** 버전 Node.js 설치
2. 이 폴더에서
   - Windows: `배포하기 (Windows).bat` 더블클릭
   - Mac: `deploy-mac.command` 더블클릭 (처음엔 우클릭 → 열기)
3. 열리는 Google 로그인 창에서 Firebase 프로젝트를 만든 계정으로 로그인
4. `Deploy complete!` 가 나오면 끝

## 휴대폰에서 앱처럼 쓰기
- 안드로이드(Chrome): 주소 열기 → 오른쪽 위 ⋮ → **홈 화면에 추가**(또는 앱 설치)
- 아이폰(Safari): 주소 열기 → 공유 버튼 → **홈 화면에 추가**

## 고친 뒤 다시 올리기
`public/index.html` 을 새 파일로 바꾸고 2번을 다시 실행하면 됩니다. 휴대폰은 앱을 다시 열면 새 버전이 적용됩니다.
