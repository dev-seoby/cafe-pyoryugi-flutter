enum CafeTheme { forest, ocean, city }

extension CafeThemeLabel on CafeTheme {
  /// 화면에 보여줄 한글 라벨
  String get label {
    switch (this) {
      case CafeTheme.forest:
        return '숲';
      case CafeTheme.ocean:
        return '바다';
      case CafeTheme.city:
        return '도시';
    }
  }

  /// GA4/Firebase Analytics로 보낼 때 쓰는 안정적인 값 (한글 대신 영문 코드 사용)
  String get analyticsValue {
    switch (this) {
      case CafeTheme.forest:
        return 'forest';
      case CafeTheme.ocean:
        return 'ocean';
      case CafeTheme.city:
        return 'city';
    }
  }
}

class Cafe {
  final String id;
  final String name;
  final CafeTheme theme;
  final String location;
  final String viewDescription;
  final double lat;
  final double lng;

  /// 좌표가 정확한 주소 기반 지오코딩이 아니라 지역 대략값인 경우 true.
  /// Notion 트래커의 "검증필요" 플래그와 동일한 의미 — 실제 방문 전 정확한 위치를
  /// 네이버지도/카카오맵으로 한 번 더 확인해야 함.
  final bool needsVerification;

  const Cafe({
    required this.id,
    required this.name,
    required this.theme,
    required this.location,
    required this.viewDescription,
    required this.lat,
    required this.lng,
    this.needsVerification = false,
  });
}
