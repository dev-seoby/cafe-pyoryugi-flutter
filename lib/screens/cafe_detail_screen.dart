import 'package:flutter/material.dart';
import '../models/cafe.dart';
import '../theme/app_theme.dart';

class CafeDetailScreen extends StatefulWidget {
  final Cafe cafe;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const CafeDetailScreen({
    super.key,
    required this.cafe,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  State<CafeDetailScreen> createState() => _CafeDetailScreenState();
}

class _CafeDetailScreenState extends State<CafeDetailScreen> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final cafe = widget.cafe;
    final themeColor = AppColors.themeColor(cafe.theme);
    final themeColorLight = AppColors.themeColorLight(cafe.theme);

    return Scaffold(
      appBar: AppBar(
        title: Text(cafe.name),
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_outline,
              color: _isFavorite ? AppColors.brand : AppColors.textMuted,
            ),
            onPressed: () {
              widget.onFavoriteTap();
              setState(() => _isFavorite = !_isFavorite);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: themeColorLight,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '${cafe.theme.label} 뷰',
                style: TextStyle(color: themeColor, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 20),
            Text('위치', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 4),
            Text(cafe.location, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 20),
            Text('뷰 포인트', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 4),
            Text(cafe.viewDescription, style: Theme.of(context).textTheme.bodyLarge),
            if (cafe.needsVerification) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.brandLight,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, size: 18, color: AppColors.brand),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '이 카페는 위치·정보가 아직 검증되지 않았어요. 방문 전 네이버지도/카카오맵에서 정확한 위치를 확인해주세요.',
                        style: TextStyle(color: AppColors.brand),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
