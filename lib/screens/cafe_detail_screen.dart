import 'package:flutter/material.dart';
import '../models/cafe.dart';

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
    return Scaffold(
      appBar: AppBar(
        title: Text(cafe.name),
        actions: [
          IconButton(
            icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.redAccent : null),
            onPressed: () {
              widget.onFavoriteTap();
              setState(() => _isFavorite = !_isFavorite);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Chip(label: Text('${cafe.theme.label} 뷰')),
            const SizedBox(height: 12),
            Text('위치', style: Theme.of(context).textTheme.labelLarge),
            Text(cafe.location),
            const SizedBox(height: 16),
            Text('뷰 포인트', style: Theme.of(context).textTheme.labelLarge),
            Text(cafe.viewDescription),
            if (cafe.needsVerification) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  '⚠️ 이 카페는 위치·정보가 아직 검증되지 않았어요. 방문 전 네이버지도/카카오맵에서 정확한 위치를 확인해주세요.',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
