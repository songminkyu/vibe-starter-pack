import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/ads/ad_service.dart';
import '../../core/utils/logger.dart';

/// 광고 상태 모델
class AdState {
  final bool isInitialized;
  final bool isBannerReady;
  final bool isInterstitialReady;
  final bool isRewardedReady;
  final int rewardPoints;
  final DateTime? lastRewardTime;
  
  const AdState({
    this.isInitialized = false,
    this.isBannerReady = false,
    this.isInterstitialReady = false,
    this.isRewardedReady = false,
    this.rewardPoints = 0,
    this.lastRewardTime,
  });
  
  AdState copyWith({
    bool? isInitialized,
    bool? isBannerReady,
    bool? isInterstitialReady,
    bool? isRewardedReady,
    int? rewardPoints,
    DateTime? lastRewardTime,
  }) {
    return AdState(
      isInitialized: isInitialized ?? this.isInitialized,
      isBannerReady: isBannerReady ?? this.isBannerReady,
      isInterstitialReady: isInterstitialReady ?? this.isInterstitialReady,
      isRewardedReady: isRewardedReady ?? this.isRewardedReady,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      lastRewardTime: lastRewardTime ?? this.lastRewardTime,
    );
  }
}

/// 광고 상태 관리 Provider
final adStateProvider = StateNotifierProvider<AdStateNotifier, AdState>((ref) {
  return AdStateNotifier();
});

/// 광고 상태 관리 Notifier
class AdStateNotifier extends StateNotifier<AdState> {
  AdStateNotifier() : super(const AdState()) {
    _initialize();
  }
  
  /// AdMob 초기화
  Future<void> _initialize() async {
    try {
      await AdService.initialize();
      state = state.copyWith(isInitialized: true);
      Logger.info('광고 서비스 초기화 완료');
      
      // 초기 광고 로드
      await loadInterstitialAd();
      await loadRewardedAd();
    } catch (e) {
      Logger.error('광고 서비스 초기화 실패', error: e);
    }
  }
  
  /// 전면 광고 로드
  Future<void> loadInterstitialAd() async {
    if (!state.isInitialized) return;
    
    await AdService.loadInterstitialAd(
      onAdLoaded: (ad) {
        state = state.copyWith(isInterstitialReady: true);
        Logger.info('전면 광고 준비 완료');
      },
      onAdFailedToLoad: (error) {
        state = state.copyWith(isInterstitialReady: false);
        Logger.error('전면 광고 로드 실패', error: error);
      },
    );
  }
  
  /// 전면 광고 표시
  Future<void> showInterstitialAd() async {
    if (!state.isInterstitialReady) {
      Logger.warning('전면 광고가 준비되지 않았습니다');
      return;
    }
    
    await AdService.showInterstitialAd(
      onAdDismissed: () {
        state = state.copyWith(isInterstitialReady: false);
        // 다음 광고 미리 로드
        loadInterstitialAd();
      },
    );
  }
  
  /// 보상형 광고 로드
  Future<void> loadRewardedAd() async {
    if (!state.isInitialized) return;
    
    await AdService.loadRewardedAd(
      onAdLoaded: (ad) {
        state = state.copyWith(isRewardedReady: true);
        Logger.info('보상형 광고 준비 완료');
      },
      onAdFailedToLoad: (error) {
        state = state.copyWith(isRewardedReady: false);
        Logger.error('보상형 광고 로드 실패', error: error);
      },
    );
  }
  
  /// 보상형 광고 표시
  Future<void> showRewardedAd({
    required void Function(int points) onRewardEarned,
  }) async {
    if (!state.isRewardedReady) {
      Logger.warning('보상형 광고가 준비되지 않았습니다');
      return;
    }
    
    await AdService.showRewardedAd(
      onUserEarnedReward: (reward) {
        final points = reward.amount.toInt();
        state = state.copyWith(
          rewardPoints: state.rewardPoints + points,
          lastRewardTime: DateTime.now(),
          isRewardedReady: false,
        );
        onRewardEarned(points);
        
        // 다음 광고 미리 로드
        loadRewardedAd();
      },
      onAdDismissed: () {
        state = state.copyWith(isRewardedReady: false);
        loadRewardedAd();
      },
    );
  }
  
  /// 일일 보상 가능 여부 확인
  bool get canWatchDailyReward {
    if (state.lastRewardTime == null) return true;
    
    final now = DateTime.now();
    final lastReward = state.lastRewardTime!;
    
    // 마지막 보상으로부터 24시간이 지났는지 확인
    return now.difference(lastReward).inHours >= 24;
  }
  
  /// 다음 보상까지 남은 시간
  Duration? get timeUntilNextReward {
    if (state.lastRewardTime == null) return null;
    
    final now = DateTime.now();
    final lastReward = state.lastRewardTime!;
    final nextReward = lastReward.add(const Duration(hours: 24));
    
    if (now.isAfter(nextReward)) return null;
    
    return nextReward.difference(now);
  }
  
  @override
  void dispose() {
    AdService.dispose();
    super.dispose();
  }
}

/// 광고 초기화 여부 Provider
final isAdInitializedProvider = Provider<bool>((ref) {
  return ref.watch(adStateProvider).isInitialized;
});

/// 전면 광고 준비 여부 Provider
final isInterstitialReadyProvider = Provider<bool>((ref) {
  return ref.watch(adStateProvider).isInterstitialReady;
});

/// 보상형 광고 준비 여부 Provider
final isRewardedReadyProvider = Provider<bool>((ref) {
  return ref.watch(adStateProvider).isRewardedReady;
});

/// 보상 포인트 Provider
final rewardPointsProvider = Provider<int>((ref) {
  return ref.watch(adStateProvider).rewardPoints;
});