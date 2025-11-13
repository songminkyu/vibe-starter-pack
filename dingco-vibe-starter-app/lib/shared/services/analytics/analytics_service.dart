import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

/// Firebase Analytics 서비스
class AnalyticsService {
  static final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver get observer => FirebaseAnalyticsObserver(analytics: _analytics);

  /// 화면 조회 이벤트
  static Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    try {
      await _analytics.logScreenView(
        screenName: screenName,
        screenClass: screenClass ?? screenName,
      );
      
      // 디버그 모드에서는 자세한 로그 출력
      if (kDebugMode) {
        debugPrint('📊 Analytics: Screen viewed - $screenName');
      }
    } catch (e) {
      debugPrint('❌ Analytics error: $e');
    }
  }

  /// 로그인 이벤트
  static Future<void> logLogin({required String method}) async {
    try {
      await _analytics.logLogin(loginMethod: method);
      debugPrint('📊 Analytics: Login - $method');
      
      // 디버그용 추가 이벤트
      if (kDebugMode) {
        await _analytics.logEvent(
          name: 'debug_login',
          parameters: {
            'method': method,
            'timestamp': DateTime.now().toIso8601String(),
          },
        );
        debugPrint('📊 Analytics Debug: Additional login event sent');
      }
    } catch (e) {
      debugPrint('❌ Analytics error: $e');
    }
  }

  /// 회원가입 이벤트
  static Future<void> logSignUp({required String method}) async {
    try {
      await _analytics.logSignUp(signUpMethod: method);
      debugPrint('📊 Analytics: Sign up - $method');
    } catch (e) {
      debugPrint('Analytics error: $e');
    }
  }

  /// 버튼 클릭 이벤트
  static Future<void> logButtonClick({
    required String buttonName,
    String? screen,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'button_click',
        parameters: {
          'button_name': buttonName,
          if (screen != null) 'screen': screen,
          ...?parameters,
        },
      );
      debugPrint('📊 Analytics: Button clicked - $buttonName');
    } catch (e) {
      debugPrint('Analytics error: $e');
    }
  }

  /// 광고 클릭 이벤트
  static Future<void> logAdClick({
    required String adType,
    String? adUnitId,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'ad_click',
        parameters: {
          'ad_type': adType,
          if (adUnitId != null) 'ad_unit_id': adUnitId,
        },
      );
      debugPrint('📊 Analytics: Ad clicked - $adType');
    } catch (e) {
      debugPrint('Analytics error: $e');
    }
  }

  /// 기능 사용 이벤트
  static Future<void> logFeatureUse({
    required String feature,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'feature_use',
        parameters: {
          'feature_name': feature,
          ...?parameters,
        },
      );
      debugPrint('📊 Analytics: Feature used - $feature');
    } catch (e) {
      debugPrint('Analytics error: $e');
    }
  }

  /// 에러 이벤트 (Crashlytics가 없을 때 대체)
  static Future<void> logError({
    required String error,
    String? errorType,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'app_error',
        parameters: {
          'error_message': error,
          if (errorType != null) 'error_type': errorType,
          ...?parameters,
        },
      );
      debugPrint('📊 Analytics: Error logged - $error');
    } catch (e) {
      debugPrint('Analytics error: $e');
    }
  }

  /// 사용자 속성 설정
  static Future<void> setUserProperty({
    required String name,
    required String value,
  }) async {
    try {
      await _analytics.setUserProperty(name: name, value: value);
      debugPrint('📊 Analytics: User property set - $name: $value');
    } catch (e) {
      debugPrint('Analytics error: $e');
    }
  }

  /// 사용자 ID 설정 (로그인 시)
  static Future<void> setUserId(String? userId) async {
    try {
      await _analytics.setUserId(id: userId);
      debugPrint('📊 Analytics: User ID set');
    } catch (e) {
      debugPrint('Analytics error: $e');
    }
  }
}