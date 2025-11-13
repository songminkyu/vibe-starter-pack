// Firebase Crashlytics 설정 가이드
// 
// 현재 Crashlytics는 iOS 빌드 문제로 비활성화되어 있습니다.
// 활성화하려면 다음 단계를 따르세요:
//
// 1. pubspec.yaml에서 주석 해제:
//    firebase_crashlytics: ^4.0.4
//
// 2. main.dart에서 주석 해제:
//    import 'package:firebase_crashlytics/firebase_crashlytics.dart';
//    
//    // main() 함수 내에서:
//    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
//    PlatformDispatcher.instance.onError = (error, stack) {
//      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
//      return true;
//    };
//
// 3. iOS 설정:
//    - Xcode에서 Runner 프로젝트 선택
//    - Build Phases 탭으로 이동
//    - New Run Script Phase 추가
//    - 다음 스크립트 추가:
//      "${PODS_ROOT}/FirebaseCrashlytics/run"
//
// 4. Android는 자동으로 설정됨
//
// 5. 사용 예시:
//    try {
//      // 위험한 코드
//    } catch (error, stack) {
//      await FirebaseCrashlytics.instance.recordError(
//        error,
//        stack,
//        reason: 'a non-fatal error',
//      );
//    }