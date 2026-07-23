/// 카페표류기 안에서 서로의 표류 기록을 구경하는 친구.
class Friend {
  final String id;
  final String name;
  final String bio;
  final int cafesVisited;
  final int mutual; // 함께 다녀온 카페 수

  const Friend({
    required this.id,
    required this.name,
    required this.bio,
    required this.cafesVisited,
    required this.mutual,
  });

  String get initial => name.isNotEmpty ? name.substring(0, 1) : '?';
}
