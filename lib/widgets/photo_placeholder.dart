import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// 실제 사진 대신 쓰는 대각선 스트라이프 플레이스홀더.
/// 목업의 "FILM/PHOTO" 필름 롤 모티프를 그대로 가져왔습니다.
class PhotoPlaceholder extends StatelessWidget {
  final double? width;
  final double? height;
  final double borderRadius;
  final String label;

  const PhotoPlaceholder({
    super.key,
    this.width,
    this.height,
    this.borderRadius = 8,
    this.label = 'PHOTO',
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        width: width,
        height: height,
        child: CustomPaint(
          painter: _StripePainter(),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 8,
                color: AppColors.filmLabel,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StripePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = AppColors.filmStripeLight;
    canvas.drawRect(Offset.zero & size, bg);

    final stripe = Paint()..color = AppColors.filmStripeDark;
    const gap = 12.0;
    final total = size.width + size.height;
    for (double x = -size.height; x < total; x += gap) {
      final path = Path()
        ..moveTo(x, 0)
        ..lineTo(x + 6, 0)
        ..lineTo(x + 6 + size.height, size.height)
        ..lineTo(x + size.height, size.height)
        ..close();
      canvas.drawPath(path, stripe);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
