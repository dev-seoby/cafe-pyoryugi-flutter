import 'package:shared_preferences/shared_preferences.dart';

/// 로그인 없이 기기 로컬에 즐겨찾기를 저장하는 서비스.
/// MVP 단계에서는 서버/계정이 필요 없어서 이 방식으로 충분합니다.
class FavoritesService {
  static const _key = 'favorite_cafe_ids';

  Future<Set<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key)?.toSet() ?? <String>{};
  }

  Future<bool> isFavorite(String cafeId) async {
    final ids = await getFavoriteIds();
    return ids.contains(cafeId);
  }

  /// 즐겨찾기 토글 후 변경된 상태(true=즐겨찾기됨)를 반환합니다.
  Future<bool> toggleFavorite(String cafeId) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList(_key)?.toSet() ?? <String>{};
    bool nowFavorite;
    if (ids.contains(cafeId)) {
      ids.remove(cafeId);
      nowFavorite = false;
    } else {
      ids.add(cafeId);
      nowFavorite = true;
    }
    await prefs.setStringList(_key, ids.toList());
    return nowFavorite;
  }
}
