import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// 카페표류기 브랜드 컬러/타이포/셰이프 시스템.
/// 무드: "필름 다이어리" — 짙은 세피아톤의 여행 일기장. 세리프 헤드라인 +
/// 모노스페이스 메타정보 + 러스트 포인트 컬러로 개성 있으면서 차분한 톤.
///
/// 테마(투어 카테고리)가 5종으로 늘어나면서 카테고리별 색 구분 대신,
/// 모든 활성 상태에 브랜드 컬러 하나만 쓰는 목업 방식을 그대로 따릅니다.
class AppColors {
  AppColors._();

  // 베이스 (짙은 크림/세피아)
  static const background = Color(0xFFF3ECDD); // 세피아 크림 배경
  static const surface = Color(0xFFFBF6EC); // 카드 표면 (배경보다 살짝 밝게)
  static const border = Color(0xFFD8CBC1); // 웜그레이 보더
  static const textPrimary = Color(0xFF2E241C); // 다크 브라운
  static const textMuted = Color(0xFF7C6C5C);
  static const textFaint = Color(0xFF9C8D78); // 비활성 아이콘/보조 텍스트

  // 브랜드 포인트 — 러스트/테라코타 (모든 활성 상태 공용)
  static const brand = Color(0xFFA44C1D);
  static const brandLight = Color(0xFFEBD7C7);
  static const brandTint = Color(0x1FA44C1D); // brand 12% — 배지 배경용

  // 태그 칩 전용 그린
  static const tagGreenBg = Color(0x1F467922);
  static const tagGreenText = Color(0xFF294D0D);

  // 필름/사진 플레이스홀더 스트라이프
  static const filmStripeLight = Color(0xFFE4D5BE);
  static const filmStripeDark = Color(0xFFD8C4A5);
  static const filmLabel = Color(0xFF8A7256);
}

/// 메타 정보(번호·거리·좌표 등)에 쓰는 모노스페이스 폰트.
/// 한글은 지원하지 않아 라틴/숫자에만 적용됩니다 — "필름 로그" 무드를 위한 디테일.
TextStyle appMonoStyle({
  double fontSize = 11,
  FontWeight fontWeight = FontWeight.w500,
  Color color = AppColors.textMuted,
  double letterSpacing = 0.4,
}) {
  return GoogleFonts.jetBrainsMono(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    letterSpacing: letterSpacing,
  );
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final base = GoogleFonts.notoSansKrTextTheme();

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.brand,
        brightness: Brightness.light,
        surface: AppColors.surface,
      ),
      textTheme: base.copyWith(
        titleLarge: GoogleFonts.notoSerifKr(
          textStyle: base.titleLarge,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: AppColors.textPrimary,
        ),
        titleMedium: GoogleFonts.notoSerifKr(
          textStyle: base.titleMedium,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.1,
          color: AppColors.textPrimary,
        ),
        bodyLarge: base.bodyLarge?.copyWith(
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),
        bodyMedium: base.bodyMedium?.copyWith(
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),
        bodySmall: base.bodySmall?.copyWith(color: AppColors.textMuted),
        labelLarge: base.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.textMuted,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        titleTextStyle: GoogleFonts.notoSerifKr(
          fontSize: 21,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: AppColors.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.brand,
        side: const BorderSide(color: AppColors.border),
        shape: const StadiumBorder(),
        labelStyle: GoogleFonts.notoSansKr(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        secondaryLabelStyle: GoogleFonts.notoSansKr(
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      dividerColor: AppColors.border,
    );
  }
}
