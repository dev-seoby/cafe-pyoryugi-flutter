/// 유저가 카페 방문 후 남기는 "표류 기록" (일기 한 편).
class DiaryEntry {
  final String id;
  final String cafeId;
  final String date; // 'yyyy.MM.dd' 형태의 표시용 문자열
  final int rating; // 1~5
  final List<String> tags;
  final String text;
  final int photos; // 첨부한 사진 개수 (플레이스홀더 표시용)

  const DiaryEntry({
    required this.id,
    required this.cafeId,
    required this.date,
    required this.rating,
    required this.tags,
    required this.text,
    required this.photos,
  });
}

/// 글쓰기 화면에서 작성 중인 임시 기록.
class DraftEntry {
  String? cafeId;
  int rating;
  List<String> tags;
  String text;
  int photos;

  DraftEntry({
    this.cafeId,
    this.rating = 0,
    List<String>? tags,
    this.text = '',
    this.photos = 0,
  }) : tags = tags ?? [];

  bool get isReady => cafeId != null;

  void reset() {
    cafeId = null;
    rating = 0;
    tags = [];
    text = '';
    photos = 0;
  }
}
