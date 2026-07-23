import 'package:flutter/material.dart';

import '../models/cafe.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/cafe_list_card.dart';
import '../widgets/theme_selector.dart';
import 'cafe_detail_screen.dart';

/// 홈 = "발견" 화면. 검색 + 테마 필터 + 카페 리스트.
class HomeScreen extends StatefulWidget {
  final AppState appState;

  const HomeScreen({super.key, required this.appState});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TextEditingController _searchController;

  AppState get _state => widget.appState;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: _state.searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetail(Cafe cafe) {
    _state.logCafeView(cafe.id);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CafeDetailScreen(appState: _state, cafeId: cafe.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _state,
      builder: (context, _) {
        final cafes = _state.discoverCafes;
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                _buildSearchBar(),
                const SizedBox(height: 12),
                SizedBox(
                  height: 34,
                  child: ThemeSelector(
                    selected: _state.homeFilter,
                    onChanged: (theme) => setState(() => _state.setHomeFilter(theme)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '${cafes.length}곳의 카페',
                      style: appMonoStyle(fontSize: 11.5),
                    ),
                  ),
                ),
                Expanded(
                  child: cafes.isEmpty
                      ? Center(
                          child: Text(
                            '검색 결과가 없어요. 다른 지역이나 테마로 찾아보세요.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                          itemCount: cafes.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final cafe = cafes[index];
                            return CafeListCard(
                              cafe: cafe,
                              isFavorite: _state.isFavorite(cafe.id),
                              onTap: () => _openDetail(cafe),
                              onFavoriteTap: () => _state.toggleFavorite(cafe.id),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('전국 카페 탐색', style: appMonoStyle(color: AppColors.brand)),
          const SizedBox(height: 4),
          Text('카페표류기', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(
            '테마로 골라 표류할 다음 카페를 찾아보세요',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, size: 18, color: AppColors.textMuted),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (v) => _state.setSearchQuery(v),
                style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary),
                decoration: const InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: '지역, 카페 이름, 태그로 검색',
                  hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 13.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
