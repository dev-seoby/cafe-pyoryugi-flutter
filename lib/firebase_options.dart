// web은 Firebase 콘솔(프로젝트 설정 → 내 앱 → 웹 앱)에서 값을 직접 복사해 채웠습니다
// (flutterfire configure CLI가 두 번 다 중간에 실패해서 수동으로 넣었어요).
//
// android/ios는 아직 자리표시자(REPLACE_ME)입니다. 그 플랫폼에서 실제로 로그인이
// 되게 하려면 flutterfire configure를 다시 돌리거나(안드로이드는 이미
// android/app/google-services.json이 있으니 CLI가 성공하면 자동으로 채워집니다),
// Firebase 콘솔에서 해당 플랫폼 값을 복사해 아래 android/ios 블록에 같은 방식으로 넣어주세요.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDPXSzuZekTjhpk0YEqYEokyB8TFzdqF_w',
    appId: '1:13834925513:web:c3ed215b521fc9e25b2418',
    messagingSenderId: '13834925513',
    projectId: 'cafe-pyoryugi',
    authDomain: 'cafe-pyoryugi.firebaseapp.com',
    storageBucket: 'cafe-pyoryugi.firebasestorage.app',
    measurementId: 'G-3280FPQ2CK',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'REPLACE_ME',
    appId: 'REPLACE_ME',
    messagingSenderId: 'REPLACE_ME',
    projectId: 'REPLACE_ME',
    storageBucket: 'REPLACE_ME.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'REPLACE_ME',
    appId: 'REPLACE_ME',
    messagingSenderId: 'REPLACE_ME',
    projectId: 'REPLACE_ME',
    storageBucket: 'REPLACE_ME.appspot.com',
    iosBundleId: 'com.example.cafePyoryugi',
  );
}
