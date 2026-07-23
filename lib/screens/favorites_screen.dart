import 'package:flutter/material.dart';

import '../models/cafe.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/photo_placeholder.dart';
import 'cafe_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final AppState appState;

  const FavoritesScreen({super.key, required this.appState});

  void _openDetail(BuildContext context, Cafe cafe) {
    appState.logCafeView(cafe.id);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CafeDetailScreen(appState: appState, cafeId: cafe.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final cafes = appState.favoriteCafes;
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Text('즐겨찾기', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22)),
                  const SizedBox(height: 4),
                  Text('다시 표류하고 싶은 곳들', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 16),
                  Expanded(
                    child: cafes.isEmpty
                        ? const Center(
                            child: Text(
                              '아직 즐겨찾기한 카페가 없어요',
                              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.only(bottom: 24),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.92,
                            ),
                            itemCount: cafes.length,
                            itemBuilder: (context, index) {
                              final cafe = cafes[index];
                              return _FavoriteCard(
                                cafe: cafe,
                                onTap: () => _openDetail(context, cafe),
                                onToggleFav: () => appState.toggleFavorite(cafe.id),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FavoriteCard extends StatelessWidget {
  final Cafe cafe;
  final VoidCallback onTap;
  final VoidCallback onToggleFav;

  const _FavoriteCard({required this.cafe, required this.onTap, required this.onToggleFav});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                const PhotoPlaceholder(height: 90, borderRadius: 0, label: ''),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: onToggleFav,
                    child: Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.favorite, size: 14, color: AppColors.brand),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cafe.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 2),
                  Text(cafe.neighborhood, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
