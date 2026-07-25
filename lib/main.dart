import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'screens/auth_gate.dart';
import 'services/analytics_service.dart';
import 'services/auth_service.dart';
import 'services/favorites_service.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // firebase_options.dart가 아직 자리표시자 상태라면(flutterfire configure를
  // 실행하기 전) 초기화가 실패할 수 있습니다. 그래도 앱은 뜨게 해서 화면은
  // 확인할 수 있게 하고, 로그인 버튼을 눌렀을 때만 에러를 보여줍니다.
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } catch (e) {
    debugPrint('[firebase] 초기화 실패 — README의 Firebase 설정을 먼저 해주세요: $e');
  }

  runApp(const CafePyoryugiApp());
}

class CafePyoryugiApp extends StatelessWidget {
  const CafePyoryugiApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppState(
      // 기본은 콘솔 로그만 찍는 no-op 구현입니다.
      // Firebase Analytics를 붙이려면 이 자리에 FirebaseAnalyticsService()를 넣어주세요.
      analytics: ConsoleAnalyticsService(),
      favoritesService: FavoritesService(),
      sessionClock: SessionClock(),
    );
    final authService = FirebaseAuthService();

    return MaterialApp(
      title: '카페표류기',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: AuthGate(authService: authService, appState: appState),
    );
  }
}
