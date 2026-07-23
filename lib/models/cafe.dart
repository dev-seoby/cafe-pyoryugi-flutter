/// 카페 "투어" 테마. 뷰 기준(숲/바다/도시)에서 카페 성격 기준으로 개편.
enum CafeTheme { bookCafe, rooftop, roastery, garden, retro }

extension CafeThemeLabel on CafeTheme {
  /// 화면에 보여줄 한글 라벨
  String get label {
    switch (this) {
      case CafeTheme.bookCafe:
        return '북카페 투어';
      case CafeTheme.rooftop:
        return '루프탑 투어';
      case CafeTheme.roastery:
        return '로스터리 투어';
      case CafeTheme.garden:
        return '정원카페 투어';
      case CafeTheme.retro:
        return '레트로 투어';
    }
  }

  /// GA4/Firebase Analytics로 보낼 때 쓰는 안정적인 값 (한글 대신 영문 코드 사용)
  String get analyticsValue {
    switch (this) {
      case CafeTheme.bookCafe:
        return 'book_cafe';
      case CafeTheme.rooftop:
        return 'rooftop';
      case CafeTheme.roastery:
        return 'roastery';
      case CafeTheme.garden:
        return 'garden';
      case CafeTheme.retro:
        return 'retro';
    }
  }
}

class Cafe {
  final String id;
  final String name;
  final String neighborhood;
  final CafeTheme theme;
  final double rating;
  final String desc;
  final List<String> tags;

  /// 지도 화면에서 쓰는 위치 — 실제 위경도가 아니라 화면 내 상대 좌표(0~100%)입니다.
  /// 목업 프로토타입과 동일하게 "대략적인 배치"만 표현하는 용도라 실제 좌표 연동은 추후 과제입니다.
  final double pinX;
  final double pinY;

  /// 상세화면 사진 캐러셀에 보여줄 자리 수 (실제 사진 없이 플레이스홀더로 표시)
  final int photoCount;

  const Cafe({
    required this.id,
    required this.name,
    required this.neighborhood,
    required this.theme,
    required this.rating,
    required this.desc,
    required this.tags,
    required this.pinX,
    required this.pinY,
    this.photoCount = 3,
  });
}
