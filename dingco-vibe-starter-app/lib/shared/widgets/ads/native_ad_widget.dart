import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../../core/theme/vibe_colors.dart';
import '../../../core/config/admob_config.dart';
import '../../services/analytics/analytics_service.dart';
import 'dart:io';

/// 네이티브 광고 위젯
/// 
/// 콘텐츠와 자연스럽게 어우러지는 네이티브 광고
class NativeAdWidget extends StatefulWidget {
  final double height;
  final EdgeInsets margin;
  final BorderRadius? borderRadius;
  
  const NativeAdWidget({
    super.key,
    this.height = 120,
    this.margin = const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    this.borderRadius,
  });

  @override
  State<NativeAdWidget> createState() => _NativeAdWidgetState();
}

class _NativeAdWidgetState extends State<NativeAdWidget> {
  NativeAd? _nativeAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadAd();
  }

  void _loadAd() {
    _nativeAd = NativeAd(
      adUnitId: Platform.isAndroid 
          ? AdMobConfig.androidNativeAdId 
          : AdMobConfig.iosNativeAdId,
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() {
              _isAdLoaded = true;
            });
          }
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          debugPrint('네이티브 광고 로드 실패: ${error.message}');
        },
        onAdClicked: (ad) {
          debugPrint('네이티브 광고 클릭');
          // Analytics: 네이티브 광고 클릭 이벤트
          AnalyticsService.logAdClick(
            adType: 'native',
            adUnitId: Platform.isAndroid 
                ? AdMobConfig.androidNativeAdId 
                : AdMobConfig.iosNativeAdId,
          );
        },
      ),
      request: const AdRequest(),
      nativeTemplateStyle: NativeTemplateStyle(
        templateType: TemplateType.small,
        mainBackgroundColor: Colors.white,
        cornerRadius: widget.borderRadius?.topLeft.x ?? 12,
        callToActionTextStyle: NativeTemplateTextStyle(
          textColor: Colors.white,
          backgroundColor: VibeColors.primary,
          style: NativeTemplateFontStyle.bold,
          size: 14,
        ),
        primaryTextStyle: NativeTemplateTextStyle(
          textColor: VibeColors.textPrimary,
          style: NativeTemplateFontStyle.bold,
          size: 16,
        ),
        secondaryTextStyle: NativeTemplateTextStyle(
          textColor: VibeColors.textSecondary,
          style: NativeTemplateFontStyle.normal,
          size: 14,
        ),
        tertiaryTextStyle: NativeTemplateTextStyle(
          textColor: VibeColors.textTertiary,
          style: NativeTemplateFontStyle.normal,
          size: 12,
        ),
      ),
    );

    _nativeAd!.load();
  }

  @override
  void dispose() {
    _nativeAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAdLoaded || _nativeAd == null) {
      // 광고 로딩 중 플레이스홀더
      return Container(
        height: widget.height,
        margin: widget.margin,
        decoration: BoxDecoration(
          color: VibeColors.surface,
          borderRadius: widget.borderRadius ?? BorderRadius.circular(12),
          border: Border.all(color: VibeColors.border),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              SizedBox(height: 8),
              Text(
                '광고 로딩 중...',
                style: TextStyle(
                  fontSize: 12,
                  color: VibeColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      height: widget.height,
      margin: widget.margin,
      decoration: BoxDecoration(
        borderRadius: widget.borderRadius ?? BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: VibeColors.shadow.withValues(alpha:0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: widget.borderRadius ?? BorderRadius.circular(12),
        child: AdWidget(ad: _nativeAd!),
      ),
    );
  }
}