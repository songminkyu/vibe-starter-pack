import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/buttons/vibe_button.dart';
import '../../../../shared/widgets/cards/vibe_card.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../../shared/providers/ad_provider.dart';
import '../../../auth/presentation/screens/login_screen.dart';
import 'profile_edit_screen.dart';

/// 프로필 화면
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final rewardPoints = ref.watch(rewardPointsProvider);

    if (user == null) {
      // 로그인하지 않은 경우
      return Scaffold(
        appBar: AppBar(
          title: const Text('프로필'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.person_off_rounded,
                size: 80,
                color: VibeColors.grey400,
              ),
              const SizedBox(height: 16),
              Text(
                '로그인이 필요합니다',
                style: VibeTextStyles.titleMedium.copyWith(
                  color: VibeColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              VibeButton(
                text: '로그인하기',
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      );
    }

    // 사용자 정보 추출
    final metadata = user.userMetadata;
    final displayName = metadata?['full_name'] ?? 
                       metadata?['name'] ?? 
                       user.email?.split('@').first ?? 
                       '사용자';

    return Scaffold(
      appBar: AppBar(
        title: const Text('프로필'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 프로필 이미지
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: VibeColors.primaryGradient,
              ),
              child: Center(
                child: Text(
                  displayName[0].toUpperCase(),
                  style: VibeTextStyles.displaySmall.copyWith(
                    color: VibeColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // 사용자 이름
            Text(
              displayName,
              style: VibeTextStyles.headlineSmall,
            ),
            const SizedBox(height: 8),
            
            // 이메일
            Text(
              user.email ?? '',
              style: VibeTextStyles.bodyMedium.copyWith(
                color: VibeColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            
            // 프로필 편집 버튼
            VibeButton(
              text: '프로필 편집',
              style: VibeButtonStyle.outline,
              icon: Icons.edit_rounded,
              fullWidth: true,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const ProfileEditScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            
            // 통계 카드들
            Row(
              children: [
                Expanded(
                  child: VibeCard(
                    style: VibeCardStyle.elevated,
                    child: Column(
                      children: [
                        Text(
                          '포인트',
                          style: VibeTextStyles.bodySmall.copyWith(
                            color: VibeColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$rewardPoints',
                          style: VibeTextStyles.headlineMedium.copyWith(
                            color: VibeColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: VibeCard(
                    style: VibeCardStyle.elevated,
                    child: Column(
                      children: [
                        Text(
                          '가입일',
                          style: VibeTextStyles.bodySmall.copyWith(
                            color: VibeColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _formatDate(user.createdAt),
                          style: VibeTextStyles.labelLarge.copyWith(
                            color: VibeColors.success,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: VibeCard(
                    style: VibeCardStyle.elevated,
                    child: Column(
                      children: [
                        Text(
                          '로그인',
                          style: VibeTextStyles.bodySmall.copyWith(
                            color: VibeColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _getLoginProvider(user),
                          style: VibeTextStyles.labelLarge.copyWith(
                            color: VibeColors.accent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  String _formatDate(String createdAt) {
    try {
      final date = DateTime.parse(createdAt);
      return '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
    } catch (e) {
      return '알 수 없음';
    }
  }

  String _getLoginProvider(dynamic user) {
    final provider = user.appMetadata?['provider'] ?? '';
    switch (provider) {
      case 'kakao':
        return '카카오';
      case 'google':
        return '구글';
      case 'apple':
        return '애플';
      case 'email':
        return '이메일';
      default:
        return '기타';
    }
  }

}