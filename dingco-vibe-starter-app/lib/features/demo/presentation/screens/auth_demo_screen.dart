import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/buttons/vibe_button.dart';
import '../../../../shared/widgets/cards/vibe_card.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../auth/presentation/screens/login_screen.dart';

/// 소셜 로그인 데모 화면
class AuthDemoScreen extends ConsumerWidget {
  const AuthDemoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('소셜 로그인 데모'),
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
              gradient: VibeColors.primaryGradient,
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
                          Icons.login_rounded,
                          color: VibeColors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '소셜 로그인 구현',
                              style: VibeTextStyles.titleMedium.copyWith(
                                color: VibeColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'OAuth 2.0 기반 소셜 로그인',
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
                    '이 데모에서는 카카오, 구글, 애플 로그인을 직접 테스트할 수 있습니다.',
                    style: VibeTextStyles.bodySmall.copyWith(
                      color: VibeColors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            if (user == null) ...[
              // 로그인 상태가 아닐 때
              Text(
                '로그인 테스트',
                style: VibeTextStyles.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              
              VibeButton(
                text: '로그인 화면으로 이동',
                icon: Icons.login_rounded,
                fullWidth: true,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
              ),
            ] else ...[
              // 로그인 상태일 때
              Text(
                '로그인 정보',
                style: VibeTextStyles.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // 사용자 정보 카드
              VibeCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow('이메일', user?.email ?? '없음'),
                    const Divider(height: 24),
                    _buildInfoRow('사용자 ID', user?.id ?? '없음'),
                    const Divider(height: 24),
                    _buildInfoRow('로그인 제공자', _getProvider(user)),
                    const Divider(height: 24),
                    _buildInfoRow('가입일', user?.createdAt != null ? _formatDate(user!.createdAt) : '알 수 없음'),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 메타데이터 정보
              VibeCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '사용자 메타데이터',
                      style: VibeTextStyles.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: VibeColors.grey100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _formatMetadata(user?.userMetadata),
                        style: VibeTextStyles.bodySmall.copyWith(
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 로그아웃 버튼
              VibeButton(
                text: '로그아웃',
                style: VibeButtonStyle.outline,
                icon: Icons.logout_rounded,
                fullWidth: true,
                onPressed: () async {
                  await ref.read(authServiceProvider).signOut();
                },
              ),
            ],
            const SizedBox(height: 32),

          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: VibeTextStyles.bodySmall.copyWith(
              color: VibeColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: VibeTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }


  String _getProvider(dynamic user) {
    final provider = user.appMetadata?['provider'] ?? '';
    switch (provider) {
      case 'kakao':
        return '카카오';
      case 'google':
        return '구글';
      case 'apple':
        return '애플';
      default:
        return provider;
    }
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateStr;
    }
  }

  String _formatMetadata(Map<String, dynamic>? metadata) {
    if (metadata == null) return '{}';
    final buffer = StringBuffer();
    _formatMap(metadata, buffer, 0);
    return buffer.toString();
  }

  void _formatMap(Map<String, dynamic> map, StringBuffer buffer, int indent) {
    buffer.writeln('{');
    final entries = map.entries.toList();
    for (int i = 0; i < entries.length; i++) {
      final entry = entries[i];
      buffer.write('  ' * (indent + 1));
      buffer.write('"${entry.key}": ');
      if (entry.value is Map) {
        _formatMap(entry.value as Map<String, dynamic>, buffer, indent + 1);
      } else if (entry.value is List) {
        buffer.write(entry.value);
      } else if (entry.value is String) {
        buffer.write('"${entry.value}"');
      } else {
        buffer.write(entry.value);
      }
      if (i < entries.length - 1) buffer.write(',');
      buffer.writeln();
    }
    buffer.write('  ' * indent);
    buffer.write('}');
  }
}