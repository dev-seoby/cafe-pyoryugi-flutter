# 카페표류기 — Flutter MVP

"투어 테마"(북카페/루프탑/로스터리/정원카페/레트로)로 카페를 발견하고,
방문 후에는 별점·태그·사진과 함께 짧은 일기(표류 기록)를 남기는 서비스입니다.
지금 이 폴더는 `lib/` 소스코드와 `pubspec.yaml`만 있는 상태예요. Flutter 프로젝트를
실제로 빌드하려면 `android/`, `ios/` 같은 플랫폼 폴더가 필요한데, 이건 손으로 만드는
게 아니라 `flutter create` 명령으로 한 번에 생성하는 게 맞아서, 아래 순서대로
"빈 프로젝트 생성 → 이 코드 덮어쓰기" 방식으로 진행해주세요.

## 1. 사전 준비

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 설치 (3.3 이상)
- `flutter doctor`로 iOS/Android 툴체인 정상인지 확인
- 에디터: VS Code + Flutter/Dart 확장 추천

## 2. 프로젝트 생성 및 코드 이식

```bash
flutter create cafe_pyoryugi
cd cafe_pyoryugi

# 아래 두 개를 이 폴더에 있는 파일로 덮어써주세요 (Finder/탐색기로 복사해도 되고,
# 터미널에서 cp -r 로 옮겨도 됩니다)
#   - pubspec.yaml
#   - lib/  (전체 폴더)

flutter pub get
```

## 2-1. Firebase / 구글 로그인 설정 (필수 — 안 하면 로그인 화면에서 막힘)

앱을 열면 제일 먼저 로그인 화면이 떠요. 카카오/네이버/애플 버튼은 아직 UI만 있는
스텁이고, **구글 로그인만 실제로 동작**하는데 이것도 본인 Firebase 프로젝트를
연결해야 작동합니다. 안 하면 로그인 화면은 뜨지만 버튼을 눌러도 로그인이 안 돼요.

1. [Firebase 콘솔](https://console.firebase.google.com/)에서 새 프로젝트 생성
2. Authentication → Sign-in method → **Google** 제공업체 사용 설정
3. 터미널에서 FlutterFire CLI 설치 후 프로젝트 연결:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   방금 만든 Firebase 프로젝트를 선택하고, 지원할 플랫폼(web 포함)을 고르면
   `lib/firebase_options.dart`가 실제 값으로 자동 덮어써집니다.
4. **웹에서 테스트할 경우**: Firebase 콘솔 → Authentication → Settings →
   Authorized domains에 `localhost`와(배포 후에는) `dev-seoby.github.io`를 추가해주세요.
   안 하면 구글 로그인 팝업이 도메인 불일치로 막힙니다.
5. `flutter pub get` 후 다시 실행하면 구글 로그인이 실제로 동작합니다.

로그인 없이 화면만 빨리 확인하고 싶다면, `lib/screens/auth_gate.dart`를 잠깐
`RootShell(...)`로 바꿔서 게이트를 우회할 수도 있어요(테스트용 임시 방편).

## 3. 실행

```bash
flutter run -d chrome   # 웹으로 빠르게 확인
# 또는
flutter run              # 연결된 기기/시뮬레이터
```

지도 화면은 실제 지도 SDK 없이, 카페의 상대 위치(0~100% 좌표)를 격자 배경 위에
점으로 찍어 보여주는 방식이라 별도 API 키 설정 없이 바로 실행됩니다.

## 3-1. 실기기에서 확인하기 (지인 테스트용)

지인한테 보여줄 땐 시뮬레이터보다 실기기가 훨씬 체감이 좋아요.

- **iPhone**: 케이블로 연결 → Xcode에서 해당 기기를 신뢰(trust) → `flutter run` 실행 시
  기기 목록에 뜨면 선택. 무료 Apple ID로도 실행은 되지만 앱이 7일마다 만료되니,
  그 안에 다시 실행하거나 유료 개발자 계정으로 서명하면 됩니다.
- **Android**: 휴대폰 설정에서 개발자 옵션 → USB 디버깅 켜기 → 케이블 연결 →
  `flutter devices`로 잡히는지 확인 → `flutter run`.
- 둘 다 번거로우면 아래 4번의 웹 배포 링크를 공유하는 게 가장 빠릅니다(설치 없이 브라우저로 바로 확인 가능).

## 4. 웹 배포 (GitHub Pages, 자동)

`main` 브랜치에 푸시하면 `.github/workflows/deploy-web.yml`이 자동으로
`flutter build web` → GitHub Pages 배포까지 해줍니다. 최초 1회만 아래 설정이 필요해요.

1. GitHub 리포 → **Settings → Pages** → Source를 **GitHub Actions**로 변경
2. `main`에 푸시(또는 Actions 탭에서 워크플로우 수동 실행)
3. 몇 분 후 `https://dev-seoby.github.io/cafe-pyoryugi-flutter/` 에서 접속 확인

링크 하나로 공유되니, 지인 베타 테스트는 이 URL로 진행하면 됩니다.

## 지금 MVP에 들어있는 것

- **로그인** — 카카오/네이버/구글/애플 4버튼 UI, 구글만 실제 동작(Firebase Auth) ·
  `lib/screens/auth_screen.dart`, `lib/services/auth_service.dart`
- **홈(발견)** — 검색 + 투어 테마 필터 + 카페 리스트 · `lib/screens/home_screen.dart`
- **지도** — 카페 위치를 점으로 표시 + 리스트 · `lib/screens/map_screen.dart`
- **즐겨찾기** — 2열 그리드 · `lib/screens/favorites_screen.dart`
- **프로필** — 방문 통계, 다녀온 테마, 사진 갤러리, 친구 목록 · `lib/screens/profile_screen.dart`
- **카페 상세 + 나의 표류 기록** · `lib/screens/cafe_detail_screen.dart`
- **글쓰기(표류 기록 작성)** — 카페 선택 → 별점 → 태그 → 사진 → 본문 · `lib/screens/write_screen.dart`
- **친구 프로필 + 팔로우** · `lib/screens/friend_screen.dart`
- 즐겨찾기(로그인 없이 기기에 저장) — `lib/services/favorites_service.dart`
- 분석 이벤트 훅(지금은 콘솔 로그만 찍음) — `lib/services/analytics_service.dart`
  - `theme_select`, `cafe_view`, `cafe_save` 3개 이벤트, Notion 트래커에 정리한 가설과
    바로 연결됩니다.
- 카페 9곳 + 표류 기록 4건 + 친구 3명의 샘플 데이터 — `lib/data/`
  - 화면/기능 검증용 플레이스홀더입니다. 실제 카페 리서치 데이터로 교체 예정.

## 테마 체계가 바뀌었어요

기존 "숲/바다/도시"(제주 뷰 기준) → **북카페 투어 / 루프탑 투어 / 로스터리 투어 /
정원카페 투어 / 레트로 투어**(카페 성격 기준, 전국 단위)로 개편했습니다.
`lib/models/cafe.dart`의 `CafeTheme` enum과 `lib/data/cafes_seed.dart`를 보면 됩니다.

## 다음 단계 (Notion 트래커와 매칭)

| Notion 트래커 항목 | 이 코드에서의 상태 |
| --- | --- |
| 기술 스택 결정 | 완료 (Flutter) |
| 카페 데이터 수집 | 샘플 9곳만 반영된 상태. 새 테마 체계 기준으로 실데이터 리서치 필요 |
| 분석 툴 연동 | 이벤트 훅은 만들어짐. `firebase_analytics` 붙여서 `AnalyticsService`를 실제로 구현하면 완료 |
| 표류 기록(일기) 영속화 | 지금은 앱을 재시작하면 초기화됨(메모리 상태). 로컬 DB나 서버 저장이 다음 과제 |
| 친구/팔로우 실제 연동 | 지금은 하드코딩된 친구 3명 + 로컬 팔로우 상태. 계정/서버 붙이면 실제 소셜 기능으로 확장 가능 |
| 웹앱 배포 | 완료 — GitHub Actions 자동 배포(`.github/workflows/deploy-web.yml`) + Pages Source를 Actions로 전환 완료. `https://dev-seoby.github.io/cafe-pyoryugi-flutter/` |
| 로그인/인증 | 구글 로그인 코드는 완료. 본인 Firebase 프로젝트 연결(`flutterfire configure`)만 하면 바로 동작. 카카오/네이버/애플은 스텁 |
| 개인정보처리방침 작성 | **이제 진짜 급해짐** — 구글 로그인으로 이름·이메일·프로필사진을 실제로 수집하기 시작했으므로, 서비스를 실제로 열기 전에 반드시 작성 필요 |

## 실행 전 꼭 확인할 것

- `cafes_seed.dart`의 카페 9곳은 디자인 프로토타입에서 가져온 예시 데이터입니다.
  실서비스 전에 실제 리서치한 카페 목록으로 교체해주세요.
- 표류 기록(일기)·즐겨찾기는 여전히 로컬/메모리 상태지만, **로그인 자체는 이제
  실제 개인정보(구글 이름·이메일·프로필사진)를 수집합니다.** 지인 베타 테스트라도
  시작하기 전에 최소한의 개인정보처리방침 문구는 준비해두는 걸 권장해요.
- CI(GitHub Actions)에서 `flutter build web`은 `lib/firebase_options.dart`가
  더미값이어도 정상적으로 빌드됩니다(컴파일 타임에는 문제 없음, 런타임에 로그인
  시도할 때만 실패). 즉 Firebase 설정 전에 푸시해도 배포 자체는 깨지지 않아요.
