import 'package:flutter/material.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/cards/vibe_card.dart';

/// 개발자 가이드 화면
class DeveloperGuideScreen extends StatelessWidget {
  const DeveloperGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('개발자 가이드'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            VibeCard(
              style: VibeCardStyle.gradient,
              gradient: LinearGradient(
                colors: [VibeColors.grey600, VibeColors.grey700],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.code_rounded,
                    color: VibeColors.white,
                    size: 48,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '개발자 가이드',
                    style: VibeTextStyles.titleLarge.copyWith(
                      color: VibeColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '설정 방법, 코드 예제, 트러블슈팅 가이드',
                    style: VibeTextStyles.bodyMedium.copyWith(
                      color: VibeColors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            Center(
              child: Text(
                '준비 중입니다',
                style: VibeTextStyles.headlineSmall.copyWith(
                  color: VibeColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}