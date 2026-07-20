# 카페표류기 — Flutter MVP

테마별(숲/바다/도시) 제주 카페 검색 서비스의 첫 MVP 코드입니다.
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

## 3. 지도(Google Maps) API 키 설정

`google_maps_flutter`는 API 키가 있어야 지도가 정상적으로 뜹니다. 키가 없어도
앱 자체는 실행되지만 지도 화면이 빈 화면으로 보일 수 있어요(리스트 화면은
키 없이도 100% 동작합니다).

1. [Google Cloud Console](https://console.cloud.google.com/)에서 프로젝트 생성 →
   "Maps SDK for Android" / "Maps SDK for iOS" 활성화 → API 키 발급
2. **Android**: `android/app/src/main/AndroidManifest.xml`의 `<application>` 태그 안에 추가

   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="여기에_API_키"/>
   ```

3. **iOS**: `ios/Runner/AppDelegate.swift`에 추가

   ```swift
   import GoogleMaps // 상단에 추가

   GMSServices.provideAPIKey("여기에_API_키") // application(_:didFinishLaunchingWithOptions:) 안에 추가
   ```

> 참고: `google_maps_flutter`는 Android `minSdkVersion 21` 이상이 필요해요.
> `android/app/build.gradle`의 `minSdkVersion`이 그보다 낮으면 21로 올려주세요.

## 4. 실행

```bash
flutter run
```

## 지금 MVP에 들어있는 것

- 테마 필터(전체/숲/바다/도시) — `lib/widgets/theme_selector.dart`
- 카페 리스트 + 지도 토글 — `lib/screens/home_screen.dart`
- 카페 상세 화면 — `lib/screens/cafe_detail_screen.dart`
- 즐겨찾기(로그인 없이 기기에 저장) — `lib/services/favorites_service.dart`
- 분석 이벤트 훅(지금은 콘솔 로그만 찍음) — `lib/services/analytics_service.dart`
  - `theme_select`, `cafe_view`, `cafe_save` 3개 이벤트, Notion 트래커에 정리한 가설과
    바로 연결됩니다.
- 제주 카페 18곳 시드 데이터(숲6·바다8·도시4) — `lib/data/cafes_seed.dart`
  - `needsVerification: true`인 항목은 위치·정보가 아직 검증 안 된 것이라 상세 화면에
    경고 배지가 뜹니다. 검증 끝나면 이 값을 false로 바꿔주세요.

## 다음 단계 (Notion 트래커와 매칭)

| Notion 트래커 항목 | 이 코드에서의 상태 |
| --- | --- |
| 기술 스택 결정 | 완료 (Flutter) |
| 지도 API 연동 | 1차 구현됨 (Google Maps). 카카오맵/네이버지도로 바꾸고 싶으면 `home_screen.dart`의 `_buildMap()`만 교체하면 됨 |
| 분석 툴 연동 | 이벤트 훅은 만들어짐. `firebase_analytics` 붙여서 `AnalyticsService`를 실제로 구현하면 완료 |
| 카페 데이터 수집 | 19곳 1차 반영. 검증 진행하면서 `cafes_seed.dart` 좌표/설명 업데이트 필요 |
| 웹앱 배포 | Flutter는 `flutter build web`으로 웹 빌드도 나와서, 네이티브 앱과 별개로 Vercel/Netlify에 웹 버전도 올릴 수 있음 |
| 개인정보처리방침 작성 | 즐겨찾기는 기기 로컬에만 저장되고, Firebase Analytics를 붙이면 그 시점부터 실제 수집이 시작되니 그 전에 작성 필요 |

## 실행 전 꼭 확인할 것

- `cafes_seed.dart`의 좌표는 대부분 지역 대략값입니다. 실제 배포 전에 정확한 주소로
  좌표를 보정해주세요(네이버지도에서 좌표 복사 가능).
- 지금은 계정/로그인이 없는 완전 로컬 앱이라 개인정보 이슈가 거의 없지만,
  Firebase Analytics를 붙이는 순간부터는 개인정보처리방침이 필요해집니다.
