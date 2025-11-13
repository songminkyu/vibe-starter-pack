import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'core/theme/vibe_theme.dart';
import 'shared/services/analytics/analytics_service.dart';
import 'core/constants/app_config.dart';
import 'core/config/kakao_config.dart';
import 'shared/services/supabase/supabase_service.dart';
import 'features/onboarding/presentation/screens/splash_screen.dart';
import 'shared/services/ads/ad_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Firebase 초기화
  try {
    await Firebase.initializeApp();
    
    // Analytics 초기화 확인
    final analytics = FirebaseAnalytics.instance;
    await analytics.setAnalyticsCollectionEnabled(true);
    
    // 앱 시작 이벤트 로깅
    try {
      await analytics.logAppOpen();
      debugPrint('📊 Analytics: app_open event sent');
    } catch (e) {
      debugPrint('❌ Analytics app_open error: $e');
    }
    
    // 디버그 모드에서 Analytics 즉시 확인 가능
    if (kDebugMode) {
      // 세션 타임아웃을 짧게 설정하여 이벤트가 빨리 전송되도록 함
      await analytics.setSessionTimeoutDuration(const Duration(minutes: 1));
      
      // 테스트용 커스텀 이벤트 로깅
      try {
        await analytics.logEvent(
          name: 'app_started',
          parameters: {
            'debug_mode': 'true',
            'platform': defaultTargetPlatform.name,
            'timestamp': DateTime.now().toIso8601String(),
          },
        );
        debugPrint('📊 Analytics: app_started event sent successfully');
        
        // 추가 테스트 이벤트
        await analytics.logEvent(
          name: 'test_event',
          parameters: {
            'test': 'true',
            'time': DateTime.now().millisecondsSinceEpoch.toString(),
          },
        );
        debugPrint('📊 Analytics: test_event sent');
      } catch (e) {
        debugPrint('❌ Analytics event error: $e');
      }
      
      debugPrint('📊 Analytics Debug Mode - Session timeout: 1 minute');
    }
    
    debugPrint('🔥 Firebase 초기화 완료');
    debugPrint('📊 Analytics Collection Enabled: true');
    
    // Crashlytics 설정 (일시 비활성화)
    // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  } catch (e) {
    debugPrint('Firebase 초기화 실패: $e');
  }
  
  // 환경 변수 로드 (선택사항)
  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    // .env 파일이 없어도 계속 진행
    debugPrint('.env 파일을 찾을 수 없습니다. 기본 설정을 사용합니다.');
  }
  
  // 카카오 SDK 초기화
  KakaoSdk.init(
    nativeAppKey: KakaoConfig.nativeAppKey,
    javaScriptAppKey: KakaoConfig.javascriptKey,
  );
  
  // Supabase 초기화
  try {
    await SupabaseService.initialize();
  } catch (e) {
    debugPrint('Supabase 초기화 실패: $e');
  }
  
  // AdMob 초기화
  try {
    await AdService.initialize();
    debugPrint('AdMob 초기화 완료');
  } catch (e) {
    debugPrint('AdMob 초기화 실패: $e');
  }
  
  // 화면 방향 고정 (선택사항)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // 상태바 스타일 설정
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  
  runApp(
    const ProviderScope(
      child: VibecodingApp(),
    ),
  );
}

class VibecodingApp extends ConsumerWidget {
  const VibecodingApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: VibeTheme.lightTheme,
      darkTheme: VibeTheme.darkTheme,
      themeMode: ThemeMode.system,
      navigatorObservers: [
        AnalyticsService.observer, // Firebase Analytics 화면 추적
      ],
      home: const SplashScreen(),
    );
  }
}
