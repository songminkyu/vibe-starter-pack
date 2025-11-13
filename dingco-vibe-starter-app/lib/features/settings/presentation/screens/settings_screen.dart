import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/cards/vibe_card.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../auth/presentation/screens/login_screen.dart';

/// 설정 화면
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('설정'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 계정 섹션
            _buildSection(
              title: '계정',
              items: [
                _SettingItem(
                  icon: Icons.logout_rounded,
                  title: '로그아웃',
                  onTap: () async {
                    // 로그아웃 확인 다이얼로그
                    final shouldLogout = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('로그아웃'),
                        content: const Text('정말 로그아웃 하시겠습니까?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: const Text('취소'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: const Text(
                              '로그아웃',
                              style: TextStyle(color: VibeColors.error),
                            ),
                          ),
                        ],
                      ),
                    );
                    
                    if (shouldLogout == true) {
                      // 로그아웃 수행
                      final authService = ref.read(authServiceProvider);
                      await authService.signOut();
                      
                      // 로그인 화면으로 이동
                      if (context.mounted) {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => const LoginScreen()),
                          (route) => false,
                        );
                      }
                    }
                  },
                  isDestructive: true,
                ),
              ],
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSection({
    required String title,
    required List<_SettingItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            title,
            style: VibeTextStyles.titleSmall.copyWith(
              color: VibeColors.textSecondary,
            ),
          ),
        ),
        VibeCard(
          style: VibeCardStyle.flat,
          padding: VibePadding.none,
          child: Column(
            children: items.map((item) {
              final isLast = items.last == item;
              return Column(
                children: [
                  ListTile(
                    leading: Icon(
                      item.icon,
                      color: item.isDestructive
                          ? VibeColors.error
                          : VibeColors.textSecondary,
                    ),
                    title: Text(
                      item.title,
                      style: VibeTextStyles.bodyLarge.copyWith(
                        color: item.isDestructive
                            ? VibeColors.error
                            : VibeColors.textPrimary,
                      ),
                    ),
                    trailing: item.onTap != null
                        ? const Icon(
                            Icons.chevron_right_rounded,
                            color: VibeColors.grey400,
                          )
                        : null,
                    onTap: item.onTap,
                  ),
                  if (!isLast)
                    const Divider(
                      height: 1,
                      indent: 56,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SettingItem {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final bool isDestructive;
  
  const _SettingItem({
    required this.icon,
    required this.title,
    this.onTap,
    this.isDestructive = false,
  });
}