import 'package:flutter/foundation.dart';

import '../data/cafes_seed.dart';
import '../data/entries_seed.dart';
import '../data/friends_seed.dart';
import '../models/cafe.dart';
import '../models/diary_entry.dart';
import '../models/friend.dart';
import '../services/analytics_service.dart';
import '../services/favorites_service.dart';

/// 앱 전체에서 공유하는 상태. 목업 프로토타입의 단일 Component 상태 컨테이너와
/// 같은 역할을 하는 자리 — 화면들은 이 객체를 구독해서 그리고, 이 객체를 통해서만 데이터를 바꿉니다.
class AppState extends ChangeNotifier {
  AppState({
    required this.favoritesService,
    required this.analytics,
    required this.sessionClock,
  }) {
    _loadFavorites();
  }

  final FavoritesService favoritesService;
  final AnalyticsService analytics;
  final SessionClock sessionClock;

  final List<Cafe> cafes = seedCafes;
  final List<Friend> friends = seedFriends;
  final List<String> tags = tagOptions;

  final List<DiaryEntry> _entries = List.of(seedEntries);
  List<DiaryEntry> get entries => List.unmodifiable(_entries);

  Set<String> _favoriteIds = {};
  Set<String> get favoriteIds => _favoriteIds;

  final Set<String> _followedIds = Set.of(seedFollowedIds);

  String searchQuery = '';
  CafeTheme? homeFilter; // null = 전체
  String? toast;

  final DraftEntry draft = DraftEntry();

  Cafe cafeById(String id) => cafes.firstWhere((c) => c.id == id);

  Future<void> _loadFavorites() async {
    _favoriteIds = await favoritesService.getFavoriteIds();
    notifyListeners();
  }

  bool isFavorite(String cafeId) => _favoriteIds.contains(cafeId);

  Future<void> toggleFavorite(String cafeId) async {
    final nowFavorite = await favoritesService.toggleFavorite(cafeId);
    if (nowFavorite) {
      _favoriteIds.add(cafeId);
      analytics.logCafeSave(cafeId, msSinceSessionStart: sessionClock.elapsedMs());
    } else {
      _favoriteIds.remove(cafeId);
    }
    notifyListeners();
  }

  bool isFollowed(String friendId) => _followedIds.contains(friendId);

  void toggleFollow(String friendId) {
    if (_followedIds.contains(friendId)) {
      _followedIds.remove(friendId);
    } else {
      _followedIds.add(friendId);
    }
    notifyListeners();
  }

  void setSearchQuery(String value) {
    searchQuery = value;
    notifyListeners();
  }

  void setHomeFilter(CafeTheme? theme) {
    homeFilter = theme;
    analytics.logThemeSelect(theme?.analyticsValue ?? 'all');
    notifyListeners();
  }

  void logCafeView(String cafeId) {
    analytics.logCafeView(cafeId, msSinceSessionStart: sessionClock.elapsedMs());
  }

  List<Cafe> get discoverCafes {
    final q = searchQuery.trim().toLowerCase();
    return cafes.where((c) {
      final themeOk = homeFilter == null || c.theme == homeFilter;
      final searchOk = q.isEmpty ||
          c.name.toLowerCase().contains(q) ||
          c.neighborhood.toLowerCase().contains(q) ||
          c.tags.any((t) => t.toLowerCase().contains(q));
      return themeOk && searchOk;
    }).toList();
  }

  List<Cafe> get favoriteCafes =>
      cafes.where((c) => _favoriteIds.contains(c.id)).toList();

  List<DiaryEntry> entriesForCafe(String cafeId) =>
      _entries.where((e) => e.cafeId == cafeId).toList();

  int get totalVisits => _entries.length;

  int get totalCafesVisited => _entries.map((e) => e.cafeId).toSet().length;

  List<CafeTheme> get visitedThemeBadges => _entries
      .map((e) => cafeById(e.cafeId).theme)
      .toSet()
      .toList(growable: false);

  void startDraftFor(String cafeId) {
    draft.cafeId = cafeId;
    notifyListeners();
  }

  void openWriteBlank() {
    notifyListeners();
  }

  void setDraftCafe(String cafeId) {
    draft.cafeId = cafeId;
    notifyListeners();
  }

  void setDraftRating(int rating) {
    draft.rating = rating;
    notifyListeners();
  }

  void toggleDraftTag(String tag) {
    if (draft.tags.contains(tag)) {
      draft.tags.remove(tag);
    } else {
      draft.tags.add(tag);
    }
    notifyListeners();
  }

  void setDraftText(String text) {
    draft.text = text;
    notifyListeners();
  }

  void addDraftPhoto() {
    if (draft.photos < 4) draft.photos++;
    notifyListeners();
  }

  /// 저장 후 새로 생긴 기록을 반환합니다 (저장 실패 시 null).
  DiaryEntry? saveDraft() {
    if (!draft.isReady) return null;
    final entry = DiaryEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      cafeId: draft.cafeId!,
      date: _todayLabel(),
      rating: draft.rating == 0 ? 4 : draft.rating,
      tags: List.of(draft.tags),
      text: draft.text.trim().isEmpty ? '오늘도 좋은 시간이었다.' : draft.text.trim(),
      photos: draft.photos,
    );
    _entries.insert(0, entry);
    draft.reset();
    _showToast('기록이 저장되었어요 ✎');
    notifyListeners();
    return entry;
  }

  void _showToast(String message) {
    toast = message;
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 2200), () {
      toast = null;
      notifyListeners();
    });
  }

  String _todayLabel() {
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${now.year}.${two(now.month)}.${two(now.day)}';
  }
}
