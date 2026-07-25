import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// 로그인 화면에서 고를 수 있는 소셜 로그인 종류.
/// 지금은 구글만 실제로 붙어있고, 나머지는 UI만 있는 상태(스텁)입니다.
enum SocialProvider { kakao, naver, google, apple }

extension SocialProviderLabel on SocialProvider {
  String get buttonLabel {
    switch (this) {
      case SocialProvider.kakao:
        return '카카오로 시작하기';
      case SocialProvider.naver:
        return '네이버로 시작하기';
      case SocialProvider.google:
        return 'Google로 계속하기';
      case SocialProvider.apple:
        return 'Apple로 계속하기';
    }
  }
}

/// 아직 실제 연동이 안 된 로그인 수단을 눌렀을 때 던지는 예외.
/// 화면에서는 이걸 잡아서 "준비 중이에요" 토스트만 보여주면 됩니다.
class ProviderNotReadyException implements Exception {
  final SocialProvider provider;
  ProviderNotReadyException(this.provider);
}

/// 로그인한 사용자 정보. Firebase User를 그대로 노출하지 않고
/// 앱에서 필요한 필드만 뽑아 씁니다(화면/모델이 firebase_auth에 직접 의존하지 않도록).
class AppUser {
  final String uid;
  final String? displayName;
  final String? email;
  final String? photoUrl;

  const AppUser({
    required this.uid,
    this.displayName,
    this.email,
    this.photoUrl,
  });

  factory AppUser.fromFirebase(fb.User user) => AppUser(
        uid: user.uid,
        displayName: user.displayName,
        email: user.email,
        photoUrl: user.photoURL,
      );
}

abstract class AuthService {
  Stream<AppUser?> get userChanges;
  AppUser? get currentUser;
  Future<void> signIn(SocialProvider provider);
  Future<void> signOut();
}

/// Firebase Auth 기반 구현. 구글 로그인만 실제로 동작하고,
/// 카카오/네이버/애플은 아직 각 플랫폼 SDK가 안 붙어 있어서 예외를 던집니다.
///
/// 이게 동작하려면 README의 Firebase 설정을 먼저 끝내야 합니다 —
/// 설정 전에는 화면은 뜨지만 로그인 버튼을 눌렀을 때 에러가 납니다.
class FirebaseAuthService implements AuthService {
  final fb.FirebaseAuth _auth = fb.FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  @override
  Stream<AppUser?> get userChanges =>
      _auth.authStateChanges().map((u) => u == null ? null : AppUser.fromFirebase(u));

  @override
  AppUser? get currentUser {
    final u = _auth.currentUser;
    return u == null ? null : AppUser.fromFirebase(u);
  }

  @override
  Future<void> signIn(SocialProvider provider) async {
    switch (provider) {
      case SocialProvider.google:
        await _signInWithGoogle();
        return;
      case SocialProvider.kakao:
      case SocialProvider.naver:
      case SocialProvider.apple:
        throw ProviderNotReadyException(provider);
    }
  }

  Future<void> _signInWithGoogle() async {
    if (kIsWeb) {
      final googleProvider = fb.GoogleAuthProvider();
      await _auth.signInWithPopup(googleProvider);
      return;
    }
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return; // 사용자가 로그인 취소
    final googleAuth = await googleUser.authentication;
    final credential = fb.GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    await _auth.signInWithCredential(credential);
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
    if (!kIsWeb) {
      await _googleSignIn.signOut();
    }
  }
}
