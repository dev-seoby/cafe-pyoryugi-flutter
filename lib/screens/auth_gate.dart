import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'auth_screen.dart';
import 'root_shell.dart';

/// 로그인 여부에 따라 로그인 화면 또는 메인 앱(RootShell)을 보여주는 게이트.
/// AppState는 여기서 한 번만 만들어서 재사용합니다 — 매 로그인 상태 변화마다
/// 새로 만들면 즐겨찾기 로딩이 반복되고 화면 상태가 날아가버려서요.
class AuthGate extends StatelessWidget {
  final AuthService authService;
  final AppState appState;

  const AuthGate({super.key, required this.authService, required this.appState});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AppUser?>(
      stream: authService.userChanges,
      initialData: authService.currentUser,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: AppColors.background,
            body: Center(child: CircularProgressIndicator(color: AppColors.brand)),
          );
        }
        final user = snapshot.data;
        if (user == null) {
          return AuthScreen(authService: authService);
        }
        return RootShell(appState: appState, authService: authService, user: user);
      },
    );
  }
}
