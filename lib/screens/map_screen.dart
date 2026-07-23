import 'package:flutter/material.dart';

import '../models/cafe.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/photo_placeholder.dart';
import 'cafe_detail_screen.dart';

/// 지도 화면. 실제 지도 연동 전 단계라 목업과 동일하게
/// 카페의 상대 위치(pinX/pinY, 0~100%)를 격자 배경 위에 점으로 표시합니다.
class MapScreen extends StatelessWidget {
  final AppState appState;

  const MapScreen({super.key, required this.appState});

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
        final cafes = appState.cafes;
        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 12, 20, 14),
                  child: _MapHeader(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _PinCanvas(cafes: cafes, onTap: (c) => _openDetail(context, c)),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                  child: Text('주변 카페', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15)),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      for (final cafe in cafes) _MapListRow(cafe: cafe, onTap: () => _openDetail(context, cafe)),
                    ],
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

class _MapHeader extends StatelessWidget {
  const _MapHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('지도로 표류하기', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22)),
        const SizedBox(height: 6),
        Text('근처에 정박할 카페를 찾아보세요', style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _PinCanvas extends StatelessWidget {
  final List<Cafe> cafes;
  final ValueChanged<Cafe> onTap;

  const _PinCanvas({required this.cafes, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 300,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          color: const Color(0xFFE7DDC7),
        ),
        child: CustomPaint(
          painter: _GridPainter(),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: cafes.map((cafe) {
                  final left = constraints.maxWidth * cafe.pinX / 100;
                  final top = constraints.maxHeight * cafe.pinY / 100;
                  return Positioned(
                    left: left - 15,
                    top: top - 15,
                    child: GestureDetector(
                      onTap: () => onTap(cafe),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.brand,
                          border: Border.all(color: AppColors.background, width: 2),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                            bottomRight: Radius.circular(15),
                          ),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFDCCFAF)
      ..strokeWidth = 1;
    const step = 28.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MapListRow extends StatelessWidget {
  final Cafe cafe;
  final VoidCallback onTap;

  const _MapListRow({required this.cafe, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border)),
        ),
        child: Row(
          children: [
            const PhotoPlaceholder(width: 44, height: 44, borderRadius: 4, label: ''),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cafe.name, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  const SizedBox(height: 2),
                  Text('${cafe.neighborhood} · ${cafe.theme.label}', style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted)),
                ],
              ),
            ),
            Text('★${cafe.rating}', style: appMonoStyle(fontSize: 12, color: AppColors.brand)),
          ],
        ),
      ),
    );
  }
}
