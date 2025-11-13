import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/buttons/vibe_button.dart';
import '../../../../shared/widgets/cards/vibe_card.dart';
import '../../../../shared/widgets/ads/banner_ad_widget.dart';
import '../../../../shared/widgets/ads/rewarded_ad_button.dart';
import '../../../../shared/services/ads/ad_service.dart';
import '../../../../shared/services/analytics/analytics_service.dart';
import '../../../../shared/providers/ad_provider.dart';
import '../../../../core/config/admob_config.dart';

/// AdMob 광고 데모 화면
class AdMobDemoScreen extends ConsumerStatefulWidget {
  const AdMobDemoScreen({super.key});

  @override
  ConsumerState<AdMobDemoScreen> createState() => _AdMobDemoScreenState();
}

class _AdMobDemoScreenState extends ConsumerState<AdMobDemoScreen> {
  bool _showBanner = true;
  int _interstitialCount = 0;

  Future<void> _showInterstitialAd() async {
    setState(() => _interstitialCount++);
    
    // Analytics: 전면 광고 요청 이벤트
    await AnalyticsService.logButtonClick(
      buttonName: 'show_interstitial_ad',
      screen: 'admob_demo',
      parameters: {
        'count': _interstitialCount.toString(),
      },
    );
    
    // 전면 광고 로드 및 표시
    await AdService.loadInterstitialAd(
      onAdLoaded: (ad) async {
        await AdService.showInterstitialAd(
          onAdDismissed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('전면 광고가 닫혔습니다'),
              ),
            );
          },
        );
      },
      onAdFailedToLoad: (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('전면 광고 로드 실패: ${error.message}'),
            backgroundColor: VibeColors.error,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final rewardPoints = ref.watch(rewardPointsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AdMob 광고 데모'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 설명 카드
            VibeCard(
              style: VibeCardStyle.gradient,
              gradient: LinearGradient(
                colors: [VibeColors.accent, VibeColors.accent.withValues(alpha: 0.8)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: VibeColors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.monetization_on_rounded,
                          color: VibeColors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AdMob 광고 수익화',
                              style: VibeTextStyles.titleMedium.copyWith(
                                color: VibeColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '다양한 광고 형식으로 수익 창출',
                              style: VibeTextStyles.bodySmall.copyWith(
                                color: VibeColors.white.withValues(alpha: 0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '배너, 전면, 보상형 광고를 직접 테스트하고 구현 방법을 확인하세요.',
                    style: VibeTextStyles.bodySmall.copyWith(
                      color: VibeColors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 광고 상태 정보
            VibeCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '광고 상태',
                    style: VibeTextStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildStatusRow('AdMob 초기화', AdService.isInitialized),
                  const SizedBox(height: 8),
                  _buildStatusRow('테스트 모드', AdMobConfig.useTestIds),
                  const SizedBox(height: 8),
                  _buildStatusRow('보상형 광고 준비', AdService.isRewardedAdReady),
                  const SizedBox(height: 8),
                  _buildInfoRow('획득한 포인트', '$rewardPoints 포인트'),
                  const SizedBox(height: 8),
                  _buildInfoRow('전면 광고 표시 횟수', '$_interstitialCount 회'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 광고 테스트 섹션
            Text(
              '광고 형식별 테스트',
              style: VibeTextStyles.titleLarge.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // 배너 광고
            VibeCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '배너 광고',
                            style: VibeTextStyles.titleSmall.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '화면 하단에 고정 표시',
                            style: VibeTextStyles.bodySmall.copyWith(
                              color: VibeColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      Switch(
                        value: _showBanner,
                        onChanged: (value) {
                          setState(() => _showBanner = value);
                        },
                        activeColor: VibeColors.primary,
                      ),
                    ],
                  ),
                  if (_showBanner) ...[
                    const SizedBox(height: 16),
                    const BannerAdWidget(
                      adSize: AdSize.banner,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 전면 광고
            VibeCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '전면 광고',
                    style: VibeTextStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '전체 화면으로 표시되는 광고',
                    style: VibeTextStyles.bodySmall.copyWith(
                      color: VibeColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  VibeButton(
                    text: '전면 광고 표시',
                    icon: Icons.fullscreen_rounded,
                    fullWidth: true,
                    onPressed: _showInterstitialAd,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 보상형 광고
            VibeCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '보상형 광고',
                    style: VibeTextStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '시청 완료 시 보상을 제공하는 광고',
                    style: VibeTextStyles.bodySmall.copyWith(
                      color: VibeColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  RewardedAdButton(
                    text: '광고 보고 10 포인트 받기',
                    rewardText: '10 포인트',
                    icon: Icons.play_circle_outline,
                    onRewardEarned: () {
                      // Points are automatically added in adStateProvider
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(String label, bool status) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: VibeTextStyles.bodySmall.copyWith(
            color: VibeColors.textSecondary,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: status ? VibeColors.success.withValues(alpha: 0.1) : VibeColors.error.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            status ? '활성' : '비활성',
            style: VibeTextStyles.labelSmall.copyWith(
              color: status ? VibeColors.success : VibeColors.error,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: VibeTextStyles.bodySmall.copyWith(
            color: VibeColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: VibeTextStyles.bodySmall.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

}