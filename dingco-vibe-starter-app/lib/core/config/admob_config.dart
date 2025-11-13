/// AdMob 광고 설정
/// 
/// AdMob 광고 ID를 관리합니다.
/// 테스트 ID는 AdMob에서 제공하는 공식 테스트 ID입니다.
class AdMobConfig {
  AdMobConfig._();

  // 테스트 여부
  static const bool useTestIds = false; // 프로덕션 배포 시 false로 변경

  // Android 광고 ID
  static String get androidBannerAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/6300978111' // 테스트 배너
      : 'ca-app-pub-2077503952644064/8430273256'; // 실제 배너 ID

  static String get androidInterstitialAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/1033173712' // 테스트 전면
      : 'ca-app-pub-2077503952644064/2463646612'; // 실제 전면 ID

  static String get androidRewardedAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/5224354917' // 테스트 보상형
      : 'ca-app-pub-2077503952644064/5249607967'; // 실제 보상형 ID

  static String get androidNativeAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/2247696110' // 테스트 네이티브
      : 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY'; // 실제 네이티브 ID (제공되지 않음)

  // iOS 광고 ID
  static String get iosBannerAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/2934735716' // 테스트 배너
      : 'ca-app-pub-2077503952644064/1753200174'; // 실제 배너 ID

  static String get iosInterstitialAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/4411468910' // 테스트 전면
      : 'ca-app-pub-2077503952644064/6813955169'; // 실제 전면 ID

  static String get iosRewardedAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/1712485313' // 테스트 보상형
      : 'ca-app-pub-2077503952644064/5500873491'; // 실제 보상형 ID

  static String get iosNativeAdId => useTestIds
      ? 'ca-app-pub-3940256099942544/3986624511' // 테스트 네이티브
      : 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY'; // 실제 네이티브 ID (제공되지 않음)
}