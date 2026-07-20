import 'package:flutter/foundation.dart';

/// 가설 검증에 필요한 최소 이벤트만 정의합니다.
/// (Notion "분석 툴 연동" 항목에 정리된 가설 참고)
///
///  1) theme_select : 테마 필터를 눌렀을 때 — 테마가 실제 탐색 기준으로 쓰이는지 확인
///  2) cafe_view    : 카페 상세를 열었을 때 — 첫 방문~클릭까지 걸린 시간(ms) 같이 기록
///  3) cafe_save    : 즐겨찾기 했을 때 — 첫 방문~저장까지 걸린 시간(ms) 같이 기록
///
/// 기본 구현(ConsoleAnalyticsService)은 콘솔에 로그만 찍는 no-op이라
/// Firebase 설정 없이도 앱이 바로 실행됩니다. 나중에 Firebase Analytics를 붙일 때는
/// 이 인터페이스를 구현하는 FirebaseAnalyticsService를 만들어서 main.dart에서 교체하면 됩니다.
abstract class AnalyticsService {
  void logThemeSelect(String themeValue);
  void logCafeView(String cafeId, {required int msSinceSessionStart});
  void logCafeSave(String cafeId, {required int msSinceSessionStart});
}

class ConsoleAnalyticsService implements AnalyticsService {
  @override
  void logThemeSelect(String themeValue) {
    debugPrint('[analytics] theme_select: theme=$themeValue');
  }

  @override
  void logCafeView(String cafeId, {required int msSinceSessionStart}) {
    debugPrint(
      '[analytics] cafe_view: cafe_id=$cafeId, ms_since_start=$msSinceSessionStart',
    );
  }

  @override
  void logCafeSave(String cafeId, {required int msSinceSessionStart}) {
    debugPrint(
      '[analytics] cafe_save: cafe_id=$cafeId, ms_since_start=$msSinceSessionStart',
    );
  }
}

/// 세션 시작 시각을 기준으로 "첫 방문~행동까지 걸린 시간"을 계산해주는 헬퍼.
class SessionClock {
  final DateTime _start = DateTime.now();

  int elapsedMs() => DateTime.now().difference(_start).inMilliseconds;
}
