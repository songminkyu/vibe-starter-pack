import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../../core/config/admob_config.dart';
import '../../../core/utils/logger.dart';

/// 광고 서비스
/// 
/// AdMob 광고를 관리하는 서비스
class AdService {
  AdService._();

  static bool _isInitialized = false;
  
  // 광고 로더
  static BannerAd? _bannerAd;
  static InterstitialAd? _interstitialAd;
  static RewardedAd? _rewardedAd;
  
  // 광고 로드 상태
  static bool _isBannerAdReady = false;
  static bool _isInterstitialAdReady = false;
  static bool _isRewardedAdReady = false;

  /// AdMob 초기화
  static Future<void> initialize() async {
    if (_isInitialized) {
      Logger.info('AdMob 이미 초기화됨');
      return;
    }
    
    try {
      Logger.info('AdMob 초기화 시작...');
      final initializationStatus = await MobileAds.instance.initialize();
      
      // 초기화 상태 로깅
      initializationStatus.adapterStatuses.forEach((key, value) {
        Logger.debug('Adapter $key: ${value.state} - ${value.description}');
      });
      
      _isInitialized = true;
      Logger.info('AdMob 초기화 완료 - 테스트 모드: ${AdMobConfig.useTestIds}');
      
      // 테스트 디바이스 설정 (선택사항)
      if (AdMobConfig.useTestIds) {
        MobileAds.instance.updateRequestConfiguration(
          RequestConfiguration(
            testDeviceIds: <String>[
              'YOUR_TEST_DEVICE_ID', // 실제 테스트 디바이스 ID로 교체
            ],
          ),
        );
      }
    } catch (e) {
      Logger.error('AdMob 초기화 실패', error: e);
      _isInitialized = false;
    }
  }

  /// 플랫폼별 광고 ID 가져오기
  static String _getAdId(String Function() androidId, String Function() iosId) {
    if (kIsWeb) {
      throw UnsupportedError('AdMob은 웹을 지원하지 않습니다');
    }
    return Platform.isAndroid ? androidId() : iosId();
  }

  // ===== 배너 광고 =====

  /// 배너 광고 로드
  static Future<void> loadBannerAd({
    AdSize adSize = AdSize.banner,
    void Function(Ad)? onAdLoaded,
    void Function(Ad, LoadAdError)? onAdFailedToLoad,
  }) async {
    if (!_isInitialized) {
      Logger.warning('AdMob이 초기화되지 않았습니다');
      return;
    }

    _bannerAd = BannerAd(
      adUnitId: _getAdId(
        () => AdMobConfig.androidBannerAdId,
        () => AdMobConfig.iosBannerAdId,
      ),
      size: adSize,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          _isBannerAdReady = true;
          Logger.info('배너 광고 로드 완료');
          onAdLoaded?.call(ad);
        },
        onAdFailedToLoad: (ad, error) {
          _isBannerAdReady = false;
          ad.dispose();
          Logger.error('배너 광고 로드 실패', error: error);
          onAdFailedToLoad?.call(ad, error);
        },
        onAdOpened: (ad) => Logger.debug('배너 광고 열림'),
        onAdClosed: (ad) => Logger.debug('배너 광고 닫힘'),
      ),
    );

    await _bannerAd!.load();
  }

  /// 배너 광고 가져오기
  static BannerAd? get bannerAd => _isBannerAdReady ? _bannerAd : null;

  /// 배너 광고 dispose
  static void disposeBannerAd() {
    _bannerAd?.dispose();
    _bannerAd = null;
    _isBannerAdReady = false;
  }

  // ===== 전면 광고 =====

  /// 전면 광고 로드
  static Future<void> loadInterstitialAd({
    void Function(InterstitialAd)? onAdLoaded,
    void Function(LoadAdError)? onAdFailedToLoad,
  }) async {
    if (!_isInitialized) {
      Logger.warning('AdMob이 초기화되지 않았습니다');
      return;
    }

    await InterstitialAd.load(
      adUnitId: _getAdId(
        () => AdMobConfig.androidInterstitialAdId,
        () => AdMobConfig.iosInterstitialAdId,
      ),
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isInterstitialAdReady = true;
          Logger.info('전면 광고 로드 완료');
          onAdLoaded?.call(ad);
        },
        onAdFailedToLoad: (error) {
          _isInterstitialAdReady = false;
          Logger.error('전면 광고 로드 실패', error: error);
          onAdFailedToLoad?.call(error);
        },
      ),
    );
  }

  /// 전면 광고 표시
  static Future<void> showInterstitialAd({
    void Function()? onAdDismissed,
    void Function(AdError)? onAdFailedToShow,
  }) async {
    if (!_isInterstitialAdReady || _interstitialAd == null) {
      Logger.warning('전면 광고가 준비되지 않았습니다');
      return;
    }

    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
        _isInterstitialAdReady = false;
        Logger.info('전면 광고 닫힘');
        onAdDismissed?.call();
        
        // 다음 광고 미리 로드
        loadInterstitialAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitialAd = null;
        _isInterstitialAdReady = false;
        Logger.error('전면 광고 표시 실패', error: error);
        onAdFailedToShow?.call(error);
      },
    );

    await _interstitialAd!.show();
  }

  // ===== 보상형 광고 =====

  /// 보상형 광고 로드
  static Future<void> loadRewardedAd({
    void Function(RewardedAd)? onAdLoaded,
    void Function(LoadAdError)? onAdFailedToLoad,
  }) async {
    if (!_isInitialized) {
      Logger.warning('AdMob이 초기화되지 않았습니다. 초기화를 시도합니다.');
      await initialize();
      if (!_isInitialized) {
        Logger.error('AdMob 초기화 실패로 광고 로드 불가');
        return;
      }
    }

    final adUnitId = _getAdId(
      () => AdMobConfig.androidRewardedAdId,
      () => AdMobConfig.iosRewardedAdId,
    );
    
    Logger.info('보상형 광고 로드 시작... (광고 단위 ID: $adUnitId)');

    await RewardedAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isRewardedAdReady = true;
          Logger.info('보상형 광고 로드 완료');
          onAdLoaded?.call(ad);
        },
        onAdFailedToLoad: (error) {
          _isRewardedAdReady = false;
          Logger.error('보상형 광고 로드 실패 - 코드: ${error.code}, 메시지: ${error.message}', error: error);
          onAdFailedToLoad?.call(error);
        },
      ),
    );
  }

  /// 보상형 광고 표시
  static Future<void> showRewardedAd({
    required void Function(RewardItem) onUserEarnedReward,
    void Function()? onAdDismissed,
    void Function(AdError)? onAdFailedToShow,
  }) async {
    Logger.info('보상형 광고 표시 시도... (준비 상태: $_isRewardedAdReady)');
    
    if (!_isRewardedAdReady || _rewardedAd == null) {
      Logger.warning('보상형 광고가 준비되지 않았습니다 (isReady: $_isRewardedAdReady, ad: ${_rewardedAd != null})');
      return;
    }

    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewardedAd = null;
        _isRewardedAdReady = false;
        Logger.info('보상형 광고 닫힘');
        onAdDismissed?.call();
        
        // 다음 광고 미리 로드
        loadRewardedAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _rewardedAd = null;
        _isRewardedAdReady = false;
        Logger.error('보상형 광고 표시 실패', error: error);
        onAdFailedToShow?.call(error);
      },
    );

    await _rewardedAd!.show(
      onUserEarnedReward: (ad, reward) {
        Logger.info('보상 획득: ${reward.type} x ${reward.amount}');
        onUserEarnedReward(reward);
      },
    );
  }

  /// 보상형 광고 준비 여부
  static bool get isRewardedAdReady => _isRewardedAdReady;

  /// 전면 광고 준비 여부
  static bool get isInterstitialAdReady => _isInterstitialAdReady;
  
  /// AdMob 초기화 여부
  static bool get isInitialized => _isInitialized;

  /// 모든 광고 정리
  static void dispose() {
    disposeBannerAd();
    _interstitialAd?.dispose();
    _rewardedAd?.dispose();
    _interstitialAd = null;
    _rewardedAd = null;
    _isInterstitialAdReady = false;
    _isRewardedAdReady = false;
  }
}