import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../data/cafes_seed.dart';
import '../models/cafe.dart';
import '../services/analytics_service.dart';
import '../services/favorites_service.dart';
import 'cafe_detail_screen.dart';
import '../widgets/cafe_card.dart';
import '../widgets/theme_selector.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  final AnalyticsService analytics;
  final FavoritesService favoritesService;
  final SessionClock sessionClock;

  const HomeScreen({
    super.key,
    required this.analytics,
    required this.favoritesService,
    required this.sessionClock,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CafeTheme? _selectedTheme;
  bool _showMap = false;
  Set<String> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final ids = await widget.favoritesService.getFavoriteIds();
    setState(() => _favoriteIds = ids);
  }

  List<Cafe> get _filteredCafes {
    if (_selectedTheme == null) return seedCafes;
    return seedCafes.where((c) => c.theme == _selectedTheme).toList();
  }

  void _onThemeChanged(CafeTheme? theme) {
    setState(() => _selectedTheme = theme);
    // 가설 1 검증용: 테마가 실제 탐색 기준으로 쓰이는지 보려면 이 이벤트가 핵심입니다.
    widget.analytics.logThemeSelect(theme?.analyticsValue ?? 'all');
  }

  Future<void> _toggleFavorite(Cafe cafe) async {
    final nowFavorite = await widget.favoritesService.toggleFavorite(cafe.id);
    setState(() {
      if (nowFavorite) {
        _favoriteIds.add(cafe.id);
      } else {
        _favoriteIds.remove(cafe.id);
      }
    });
    if (nowFavorite) {
      // 가설 2 검증용: 첫 방문부터 저장까지 걸린 시간.
      widget.analytics.logCafeSave(
        cafe.id,
        msSinceSessionStart: widget.sessionClock.elapsedMs(),
      );
    }
  }

  void _openDetail(Cafe cafe) {
    widget.analytics.logCafeView(
      cafe.id,
      msSinceSessionStart: widget.sessionClock.elapsedMs(),
    );
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CafeDetailScreen(
          cafe: cafe,
          isFavorite: _favoriteIds.contains(cafe.id),
          onFavoriteTap: () => _toggleFavorite(cafe),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('카페표류기'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.brandLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: IconButton(
                icon: Icon(
                  _showMap ? Icons.view_agenda_outlined : Icons.map_outlined,
                  color: AppColors.brand,
                ),
                tooltip: _showMap ? '리스트로 보기' : '지도로 보기',
                onPressed: () => setState(() => _showMap = !_showMap),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          ThemeSelector(selected: _selectedTheme, onChanged: _onThemeChanged),
          Expanded(child: _showMap ? _buildMap() : _buildList()),
        ],
      ),
    );
  }

  Widget _buildList() {
    final cafes = _filteredCafes;
    if (cafes.isEmpty) {
      return Center(
        child: Text(
          '해당 테마의 카페가 아직 없어요',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 4, bottom: 24),
      itemCount: cafes.length,
      itemBuilder: (context, index) {
        final cafe = cafes[index];
        return CafeCard(
          cafe: cafe,
          isFavorite: _favoriteIds.contains(cafe.id),
          onTap: () => _openDetail(cafe),
          onFavoriteTap: () => _toggleFavorite(cafe),
        );
      },
    );
  }

  Widget _buildMap() {
    final cafes = _filteredCafes;
    // 제주 대략 중심좌표로 초기 카메라 위치를 잡습니다.
    const initialCenter = LatLng(33.38, 126.55);

    return GoogleMap(
      initialCameraPosition: const CameraPosition(target: initialCenter, zoom: 9.3),
      markers: cafes.map((cafe) {
        return Marker(
          markerId: MarkerId(cafe.id),
          position: LatLng(cafe.lat, cafe.lng),
          icon: BitmapDescriptor.defaultMarkerWithHue(_markerHue(cafe.theme)),
          infoWindow: InfoWindow(
            title: cafe.name,
            snippet: cafe.viewDescription,
            onTap: () => _openDetail(cafe),
          ),
        );
      }).toSet(),
    );
  }

  double _markerHue(CafeTheme theme) {
    switch (theme) {
      case CafeTheme.forest:
        return BitmapDescriptor.hueGreen;
      case CafeTheme.ocean:
        return BitmapDescriptor.hueBlue;
      case CafeTheme.city:
        return BitmapDescriptor.hueRose;
    }
  }
}
