import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../shared/services/analytics/analytics_service.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import 'home_screen.dart';

final currentIndexProvider = StateProvider<int>((ref) => 0);

/// 메인 화면
/// 
/// 하단 네비게이션을 포함한 메인 레이아웃
class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(currentIndexProvider);
    
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: const [
          HomeScreen(),
          ProfileScreen(),
          SettingsScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: VibeColors.shadowLight,
              offset: const Offset(0, -4),
              blurRadius: 16,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) async {
            ref.read(currentIndexProvider.notifier).state = index;
            
            // Analytics: 탭 전환 이벤트
            String tabName = '';
            switch (index) {
              case 0:
                tabName = 'home';
                break;
              case 1:
                tabName = 'profile';
                break;
              case 2:
                tabName = 'settings';
                break;
            }
            
            await AnalyticsService.logButtonClick(
              buttonName: 'bottom_nav_$tabName',
              screen: 'main',
              parameters: {
                'tab_index': index,
                'tab_name': tabName,
              },
            );
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: '홈',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person_rounded),
              label: '프로필',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings_rounded),
              label: '설정',
            ),
          ],
        ),
      ),
    );
  }
}