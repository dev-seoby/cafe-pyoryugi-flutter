import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/cafe.dart';

/// 카페표류기 브랜드 컬러/타이포/셰이프 시스템.
/// 무드: 잔잔하고 따뜻한 여행 일기장 느낌. 채도 낮춘 뮤트 컬러, 웜톤 뉴트럴 베이스.
class AppColors {
  AppColors._();

  // 베이스
  static const background = Color(0xFFFAF6F0); // 웜 크림
  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFEDE6DA); // 옅은 웜그레이
  static const textPrimary = Color(0xFF2B2621); // 웜톤 차콜 (순블랙 지양)
  static const textMuted = Color(0xFF8A8177);

  // 브랜드 포인트
  static const brand = Color(0xFFB8734F); // 톤다운 테라코타
  static const brandLight = Color(0xFFF2E4D8);

  // 테마 컬러 (뮤트 톤, 서로 톤 맞춰서 통일감 있게)
  static const forest = Color(0xFF7C9473); // 세이지 그린
  static const forestLight = Color(0xFFE6EBE1);
  static const ocean = Color(0xFF6E93AC); // 더스티 블루
  static const oceanLight = Color(0xFFE3EAEE);
  static const city = Color(0xFFA97C93); // 클레이 로즈
  static const cityLight = Color(0xFFF0E4EA);

  static Color themeColor(CafeTheme theme) {
    switch (theme) {
      case CafeTheme.forest:
        return forest;
      case CafeTheme.ocean:
        return ocean;
      case CafeTheme.city:
        return city;
    }
  }

  static Color themeColorLight(CafeTheme theme) {
    switch (theme) {
      case CafeTheme.forest:
        return forestLight;
      case CafeTheme.ocean:
        return oceanLight;
      case CafeTheme.city:
        return cityLight;
    }
  }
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
        titleLarge: base.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: AppColors.textPrimary,
        ),
        titleMedium: base.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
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
        titleTextStyle: GoogleFonts.notoSansKr(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: AppColors.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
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
