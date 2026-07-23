import 'package:flutter/material.dart';

import '../models/cafe.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/photo_placeholder.dart';
import 'write_screen.dart';

class CafeDetailScreen extends StatelessWidget {
  final AppState appState;
  final String cafeId;

  const CafeDetailScreen({super.key, required this.appState, required this.cafeId});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final cafe = appState.cafeById(cafeId);
        final entries = appState.entriesForCafe(cafeId);
        final isFavorite = appState.isFavorite(cafeId);
        final filledStars = cafe.rating.round();

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Stack(
              children: [
                ListView(
                  padding: const EdgeInsets.only(bottom: 110),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _RoundIconButton(
                            icon: Icons.arrow_back_ios_new,
                            iconSize: 15,
                            onTap: () => Navigator.of(context).pop(),
                          ),
                          _RoundIconButton(
                            icon: isFavorite ? Icons.favorite : Icons.favorite_outline,
                            iconColor: AppColors.brand,
                            onTap: () => appState.toggleFavorite(cafeId),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 150,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: cafe.photoCount,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (_, __) => const PhotoPlaceholder(width: 120, height: 150, borderRadius: 6),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(cafe.name, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 23)),
                          const SizedBox(height: 6),
                          Text(
                            '${cafe.neighborhood} · ${cafe.theme.label}',
                            style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: List.generate(5, (i) {
                              final filled = i < filledStars;
                              return Icon(
                                filled ? Icons.star : Icons.star_border,
                                size: 15,
                                color: filled ? AppColors.brand : const Color(0xFFDCD0BB),
                              );
                            }),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            cafe.desc,
                            style: const TextStyle(fontSize: 14, height: 1.7, color: Color(0xFF4A3D31)),
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: cafe.tags
                                .map(
                                  (tag) => Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.tagGreenBg,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text('#$tag', style: const TextStyle(fontSize: 11, color: AppColors.tagGreenText)),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 24),
                          Text('나의 표류 기록', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14.5)),
                          const SizedBox(height: 10),
                          if (entries.isEmpty)
                            const Padding(
                              padding: EdgeInsets.only(bottom: 12),
                              child: Text(
                                '아직 기록이 없어요. 지금 첫 표류를 남겨보세요.',
                                style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                              ),
                            )
                          else
                            Column(
                              children: entries
                                  .map(
                                    (e) => Container(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: AppColors.surface,
                                        border: Border.all(color: AppColors.border),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(e.date, style: appMonoStyle(fontSize: 10.5)),
                                          const SizedBox(height: 6),
                                          Text(e.text, style: const TextStyle(fontSize: 13, height: 1.6, color: Color(0xFF4A3D31))),
                                        ],
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [AppColors.background, AppColors.background.withOpacity(0)],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => WriteScreen(appState: appState, initialCafeId: cafeId),
                        ),
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.brand,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '이 카페 기록하기',
                          style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.background),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final double iconSize;
  final Color iconColor;
  final VoidCallback onTap;

  const _RoundIconButton({
    required this.icon,
    this.iconSize = 16,
    this.iconColor = AppColors.textPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, size: iconSize, color: iconColor),
      ),
    );
  }
}
