import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'services/analytics_service.dart';
import 'services/favorites_service.dart';

void main() {
  runApp(const CafePyoryugiApp());
}

class CafePyoryugiApp extends StatelessWidget {
  const CafePyoryugiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '카페표류기',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFA9744F),
      ),
      home: HomeScreen(
        // 기본은 콘솔 로그만 찍는 no-op 구현입니다.
        // Firebase Analytics를 붙이려면 이 자리에 FirebaseAnalyticsService()를 넣어주세요.
        analytics: ConsoleAnalyticsService(),
        favoritesService: FavoritesService(),
        sessionClock: SessionClock(),
      ),
    );
  }
}
