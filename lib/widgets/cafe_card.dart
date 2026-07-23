import 'package:flutter/material.dart';
import '../models/cafe.dart';
import '../theme/app_theme.dart';

class CafeCard extends StatelessWidget {
  final Cafe cafe;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const CafeCard({
    super.key,
    required this.cafe,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = AppColors.themeColor(cafe.theme);
    final themeColorLight = AppColors.themeColorLight(cafe.theme);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: themeColorLight,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    cafe.theme.label.substring(0, 1),
                    style: TextStyle(color: themeColor, fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              cafe.name,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_outline,
                              color: isFavorite ? AppColors.brand : AppColors.textMuted,
                              size: 22,
                            ),
                            onPressed: onFavoriteTap,
                          ),
                        ],
                      ),
                      Text(
                        cafe.location,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cafe.viewDescription,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      if (cafe.needsVerification) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.brandLight,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '검증 필요',
                            style: TextStyle(
                              color: AppColors.brand,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
