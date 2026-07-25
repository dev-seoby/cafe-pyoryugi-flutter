import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';

/// 로그인 화면. 카카오/네이버/구글/애플 4개 버튼 — 지금은 구글만 실제 로그인,
/// 나머지는 눌러도 "준비 중" 토스트만 뜹니다.
class AuthScreen extends StatefulWidget {
  final AuthService authService;

  const AuthScreen({super.key, required this.authService});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _loading = false;

  Future<void> _handleTap(SocialProvider provider) async {
    if (_loading) return;
    setState(() => _loading = true);
    try {
      await widget.authService.signIn(provider);
    } on ProviderNotReadyException {
      _showMessage(
          '${provider.buttonLabel.replaceAll('로 시작하기', '').replaceAll('로 계속하기', '')} 로그인은 아직 준비 중이에요');
    } catch (e) {
      _showMessage('로그인에 실패했어요. Firebase 설정을 확인해주세요.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.textPrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 40, 32, 30),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 88,
                      height: 88,
                      decoration: const BoxDecoration(
                          color: AppColors.brand, shape: BoxShape.circle),
                      child: const Icon(Icons.coffee_rounded,
                          color: AppColors.background, size: 42),
                    ),
                    const SizedBox(height: 18),
                    Text('카페표류기',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontSize: 27)),
                    const SizedBox(height: 8),
                    const Text(
                      '오늘도 어딘가에 잠시 정박한\n\n우리의 최고의 기억',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textMuted,
                          height: 1.6),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  _SocialButton(
                    label: SocialProvider.kakao.buttonLabel,
                    background: const Color(0xFFFEE500),
                    textColor: AppColors.textPrimary,
                    icon: Icons.chat_bubble_rounded,
                    onTap: _loading
                        ? null
                        : () => _handleTap(SocialProvider.kakao),
                  ),
                  const SizedBox(height: 11),
                  _SocialButton(
                    label: SocialProvider.naver.buttonLabel,
                    background: const Color(0xFF03C75A),
                    textColor: Colors.white,
                    icon: Icons.font_download_outlined,
                    onTap: _loading
                        ? null
                        : () => _handleTap(SocialProvider.naver),
                  ),
                  const SizedBox(height: 11),
                  _SocialButton(
                    label: SocialProvider.google.buttonLabel,
                    background: Colors.white,
                    textColor: AppColors.textPrimary,
                    border: AppColors.border,
                    icon: Icons.g_mobiledata_rounded,
                    loading: _loading,
                    onTap: _loading
                        ? null
                        : () => _handleTap(SocialProvider.google),
                  ),
                  const SizedBox(height: 11),
                  _SocialButton(
                    label: SocialProvider.apple.buttonLabel,
                    background: Colors.black,
                    textColor: Colors.white,
                    icon: Icons.apple,
                    onTap: _loading
                        ? null
                        : () => _handleTap(SocialProvider.apple),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    '가입 시 이용약관 및 개인정보처리방침에 동의하게 됩니다',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: AppColors.textFaint),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final Color background;
  final Color textColor;
  final Color? border;
  final IconData icon;
  final bool loading;
  final VoidCallback? onTap;

  const _SocialButton({
    required this.label,
    required this.background,
    required this.textColor,
    required this.icon,
    this.border,
    this.loading = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(10),
          border: border != null ? Border.all(color: border!) : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (loading)
              SizedBox(
                width: 16,
                height: 16,
                child:
                    CircularProgressIndicator(strokeWidth: 2, color: textColor),
              )
            else ...[
              Icon(icon, size: 17, color: textColor),
              const SizedBox(width: 8),
              Text(label,
                  style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: textColor)),
            ],
          ],
        ),
      ),
    );
  }
}
