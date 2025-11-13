import 'package:flutter_dotenv/flutter_dotenv.dart';

/// 카카오 SDK 설정
class KakaoConfig {
  KakaoConfig._();

  // TODO: 실제 카카오 앱 키로 교체하세요!
  // Kakao Developers에서 앱을 생성하고 키를 발급받으세요
  // https://developers.kakao.com
  
  // 네이티브 앱 키 (Android, iOS)
  static String get nativeAppKey {
    try {
      return dotenv.env['KAKAO_NATIVE_APP_KEY'] ?? '5df87ee1ac4c1a942b32e1394ddcd13b';
    } catch (e) {
      return '5df87ee1ac4c1a942b32e1394ddcd13b';
    }
  }
  
  // JavaScript 키 (Web)
  static String get javascriptKey {
    try {
      return dotenv.env['KAKAO_JAVASCRIPT_KEY'] ?? 'a06a30ff7e38f6c21e863213454d8077';
    } catch (e) {
      return 'a06a30ff7e38f6c21e863213454d8077';
    }
  }
  
  // REST API 키
  static const String restApiKey = 'your_kakao_rest_api_key';
  
  // Admin 키 (서버에서만 사용)
  static const String adminKey = 'your_kakao_admin_key';
  
  // 리다이렉트 URI (OAuth)
  static const String redirectUri = 'https://lbfueaolbeftaondkpdl.supabase.co/auth/v1/callback';
  
  // 카카오 로그인 설정
  static const bool useKakaoLoginWebview = true;
  static const bool promptLogin = false; // 카카오톡이 설치되어 있어도 웹뷰 사용
}