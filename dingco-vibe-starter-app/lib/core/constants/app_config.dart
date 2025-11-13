import 'package:flutter/animation.dart';

/// 앱 기본 설정
/// 
/// 앱의 기본 정보와 설정을 관리합니다.
class AppConfig {
  AppConfig._();

  // 앱 기본 정보
  static const String appName = "바이브코딩 스타터";
  static const String packageName = "com.vibecoding.starter";
  static const String description = "4주 만에 앱스토어 출시 + 첫 광고 수익까지!";
  
  // 버전 정보
  static const String appVersion = "1.0.0";
  static const int buildNumber = 1;
  
  // API 엔드포인트
  static const String apiBaseUrl = "https://api.vibecoding.com";
  static const String apiVersion = "v1";
  
  // 타임아웃 설정
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // 페이지네이션
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // 캐시 설정
  static const Duration cacheMaxAge = Duration(hours: 24);
  static const int cacheMaxEntries = 100;
  
  // 이미지 설정
  static const double maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> supportedImageFormats = ['jpg', 'jpeg', 'png', 'gif'];
  
  // 애니메이션 설정
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Curve defaultAnimationCurve = Curves.easeInOut;
  
  // 디버그 설정
  static const bool enableLogging = true;
  static const bool enableCrashlytics = true;
  static const bool enableAnalytics = true;
  
  // 소셜 로그인 설정
  static const bool enableKakaoLogin = true;
  static const bool enableGoogleLogin = true;
  static const bool enableAppleLogin = true;
  
  // 기능 플래그
  static const bool enableAds = true;
  static const bool enableInAppPurchase = false;
  static const bool enablePushNotifications = true;
  static const bool enableDarkMode = true;
  
  // 지원 정보
  static const String supportEmail = "support@vibecoding.com";
  static const String privacyPolicyUrl = "https://vibecoding.com/privacy";
  static const String termsOfServiceUrl = "https://vibecoding.com/terms";
  
  // 앱스토어 정보
  static const String appStoreId = "1234567890";
  static const String playStoreId = "com.vibecoding.starter";
  
  // 딥링크 설정
  static const String deepLinkScheme = "vibecoding";
  static const String deepLinkHost = "app";
}