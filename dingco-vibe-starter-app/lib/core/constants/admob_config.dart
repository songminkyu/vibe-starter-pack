import 'dart:io';

/// AdMob 광고 설정
/// 
/// AdMob 광고 ID와 관련 설정을 관리합니다.
/// 실제 광고 ID로 교체해주세요!
class AdMobConfig {
  AdMobConfig._();

  // 테스트 모드 설정 (출시 전에는 true, 출시 시 false로 변경)
  static const bool testMode = true;

  // Android 광고 ID
  static const String androidAppId = "ca-app-pub-3940256099942544~3347511713"; // 테스트 ID
  static const String androidBannerId = "ca-app-pub-3940256099942544/6300978111"; // 테스트 ID
  static const String androidInterstitialId = "ca-app-pub-3940256099942544/1033173712"; // 테스트 ID
  static const String androidRewardedId = "ca-app-pub-3940256099942544/5224354917"; // 테스트 ID
  static const String androidNativeId = "ca-app-pub-3940256099942544/2247696110"; // 테스트 ID

  // iOS 광고 ID
  static const String iosAppId = "ca-app-pub-3940256099942544~1458002511"; // 테스트 ID
  static const String iosBannerId = "ca-app-pub-3940256099942544/2934735716"; // 테스트 ID
  static const String iosInterstitialId = "ca-app-pub-3940256099942544/4411468910"; // 테스트 ID
  static const String iosRewardedId = "ca-app-pub-3940256099942544/1712485313"; // 테스트 ID
  static const String iosNativeId = "ca-app-pub-3940256099942544/3986624511"; // 테스트 ID

  // 실제 광고 ID (여기에 본인의 AdMob ID를 입력하세요)
  static const String realAndroidAppId = "ca-app-pub-YOUR_ANDROID_APP_ID";
  static const String realAndroidBannerId = "ca-app-pub-YOUR_ANDROID_BANNER_ID";
  static const String realAndroidInterstitialId = "ca-app-pub-YOUR_ANDROID_INTERSTITIAL_ID";
  static const String realAndroidRewardedId = "ca-app-pub-YOUR_ANDROID_REWARDED_ID";
  static const String realAndroidNativeId = "ca-app-pub-YOUR_ANDROID_NATIVE_ID";

  static const String realIosAppId = "ca-app-pub-YOUR_IOS_APP_ID";
  static const String realIosBannerId = "ca-app-pub-YOUR_IOS_BANNER_ID";
  static const String realIosInterstitialId = "ca-app-pub-YOUR_IOS_INTERSTITIAL_ID";
  static const String realIosRewardedId = "ca-app-pub-YOUR_IOS_REWARDED_ID";
  static const String realIosNativeId = "ca-app-pub-YOUR_IOS_NATIVE_ID";

  // 현재 플랫폼에 맞는 광고 ID 반환
  static String get appId {
    if (testMode) {
      return Platform.isAndroid ? androidAppId : iosAppId;
    }
    return Platform.isAndroid ? realAndroidAppId : realIosAppId;
  }

  static String get bannerId {
    if (testMode) {
      return Platform.isAndroid ? androidBannerId : iosBannerId;
    }
    return Platform.isAndroid ? realAndroidBannerId : realIosBannerId;
  }

  static String get interstitialId {
    if (testMode) {
      return Platform.isAndroid ? androidInterstitialId : iosInterstitialId;
    }
    return Platform.isAndroid ? realAndroidInterstitialId : realIosInterstitialId;
  }

  static String get rewardedId {
    if (testMode) {
      return Platform.isAndroid ? androidRewardedId : iosRewardedId;
    }
    return Platform.isAndroid ? realAndroidRewardedId : realIosRewardedId;
  }

  static String get nativeId {
    if (testMode) {
      return Platform.isAndroid ? androidNativeId : iosNativeId;
    }
    return Platform.isAndroid ? realAndroidNativeId : realIosNativeId;
  }

  // 광고 설정
  static const int bannerRefreshInterval = 60; // 초
  static const int interstitialCooldown = 180; // 초 (3분)
  static const int rewardedCooldown = 300; // 초 (5분)
  
  // 광고 위치 설정
  static const bool showBannerOnHome = true;
  static const bool showBannerOnProfile = false;
  static const bool showBannerOnSettings = false;
  
  // 전면 광고 표시 조건
  static const int actionsBeforeInterstitial = 5; // 5번의 액션 후 전면 광고
  static const int screensBeforeInterstitial = 3; // 3개 화면 이동 후 전면 광고
  
  // 보상형 광고 보상
  static const int rewardAmount = 10; // 보상 포인트
  static const String rewardType = "points"; // 보상 타입
}