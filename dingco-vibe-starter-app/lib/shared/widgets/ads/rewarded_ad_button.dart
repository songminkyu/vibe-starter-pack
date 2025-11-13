import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../../core/theme/vibe_colors.dart';
import '../../services/ads/ad_service.dart';
import '../buttons/vibe_button.dart';

/// 보상형 광고 버튼
/// 
/// 클릭 시 보상형 광고를 표시하고 보상을 제공하는 버튼
class RewardedAdButton extends StatefulWidget {
  final String text;
  final String rewardText;
  final VoidCallback? onRewardEarned;
  final IconData? icon;
  final bool showRewardAmount;
  
  const RewardedAdButton({
    super.key,
    required this.text,
    required this.rewardText,
    this.onRewardEarned,
    this.icon,
    this.showRewardAmount = true,
  });

  @override
  State<RewardedAdButton> createState() => _RewardedAdButtonState();
}

class _RewardedAdButtonState extends State<RewardedAdButton> {
  bool _isAdReady = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    debugPrint('[RewardedAdButton] initState - 광고 로드 시작');
    _loadAd();
  }

  Future<void> _loadAd() async {
    if (_isLoading) {
      debugPrint('[RewardedAdButton] 이미 로딩 중...');
      return;
    }
    
    debugPrint('[RewardedAdButton] 광고 로드 시작...');
    setState(() {
      _isLoading = true;
    });

    await AdService.loadRewardedAd(
      onAdLoaded: (ad) {
        debugPrint('[RewardedAdButton] 광고 로드 성공!');
        if (mounted) {
          setState(() {
            _isAdReady = true;
            _isLoading = false;
          });
        }
      },
      onAdFailedToLoad: (error) {
        debugPrint('[RewardedAdButton] 광고 로드 실패 - 코드: ${error.code}, 메시지: ${error.message}');
        if (mounted) {
          setState(() {
            _isAdReady = false;
            _isLoading = false;
          });
        }
      },
    );
  }

  Future<void> _showAd() async {
    debugPrint('[RewardedAdButton] 광고 표시 버튼 클릭 - 준비 상태: $_isAdReady');
    
    if (!_isAdReady) {
      debugPrint('[RewardedAdButton] 광고가 준비되지 않음. 다시 로드 시도...');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('광고가 아직 준비되지 않았습니다. 잠시 후 다시 시도해주세요.'),
          duration: Duration(seconds: 2),
        ),
      );
      _loadAd(); // 다시 로드 시도
      return;
    }

    await AdService.showRewardedAd(
      onUserEarnedReward: (RewardItem reward) {
        // 보상 처리
        widget.onRewardEarned?.call();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.showRewardAmount
                    ? '${widget.rewardText} ${reward.amount}개를 획득했습니다!'
                    : widget.rewardText,
              ),
              backgroundColor: VibeColors.success,
              duration: const Duration(seconds: 3),
            ),
          );
          
          setState(() {
            _isAdReady = false;
          });
        }
      },
      onAdDismissed: () {
        // 광고가 닫혔을 때
        _loadAd(); // 다음 광고 미리 로드
      },
      onAdFailedToShow: (error) {
        debugPrint('보상형 광고 표시 실패: ${error.message}');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('광고를 표시할 수 없습니다. 다시 시도해주세요.'),
              backgroundColor: VibeColors.error,
              duration: Duration(seconds: 2),
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return VibeButton(
      onPressed: _isAdReady ? _showAd : null,
      text: widget.text,
      icon: widget.icon ?? Icons.play_circle_outline,
      style: VibeButtonStyle.accent,
      isLoading: _isLoading,
    );
  }
}