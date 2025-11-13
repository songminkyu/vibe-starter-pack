import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/cards/vibe_card.dart';
import '../../../../shared/services/analytics/analytics_service.dart';
import '../../../demo/presentation/screens/auth_demo_screen.dart';
import '../../../demo/presentation/screens/supabase_demo_screen.dart';
import '../../../demo/presentation/screens/admob_demo_screen.dart';
import '../../../demo/presentation/screens/design_system_screen.dart';
import '../../../demo/presentation/screens/native_features_screen.dart';

/// 홈 화면 - 바이브코딩 스타터킷 쇼케이스
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 앱바
            SliverAppBar(
              floating: true,
              backgroundColor: VibeColors.white,
              elevation: 0,
              expandedHeight: 200,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: VibeColors.primaryGradient,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.rocket_launch_rounded,
                        color: VibeColors.white,
                        size: 48,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '바이브코딩 스타터킷',
                        style: VibeTextStyles.headlineMedium.copyWith(
                          color: VibeColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '비전 코더들을 위한 스타터킷 데모',
                        style: VibeTextStyles.bodyMedium.copyWith(
                          color: VibeColors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // 메인 기능 데모 리스트
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Text(
                    '기능 데모',
                    style: VibeTextStyles.titleLarge.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '각 기능이 정상 작동하는지 확인해보세요',
                    style: VibeTextStyles.bodyMedium.copyWith(
                      color: VibeColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // 기능 데모 카드들
                  ..._buildDemoCards(context),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  List<Widget> _buildDemoCards(BuildContext context) {
    final demos = [
      {
        'icon': Icons.login_rounded,
        'title': '소셜 로그인',
        'subtitle': '카카오, 구글, 애플 로그인 구현',
        'description': '• OAuth 2.0 인증 플로우\n• 사용자 정보 가져오기\n• 토큰 관리 및 갱신',
        'color': VibeColors.kakao,
        'screen': const AuthDemoScreen(),
      },
      {
        'icon': Icons.cloud_rounded,
        'title': 'Supabase 백엔드',
        'subtitle': '실시간 데이터베이스 & 인증',
        'description': '• CRUD 작업 예제\n• 실시간 데이터 동기화\n• 파일 업로드/다운로드',
        'color': VibeColors.success,
        'screen': const SupabaseDemoScreen(),
      },
      {
        'icon': Icons.monetization_on_rounded,
        'title': 'AdMob 광고',
        'subtitle': '수익화를 위한 광고 통합',
        'description': '• 배너, 전면, 보상형 광고\n• 광고 빈도 조절\n• 수익 추적',
        'color': VibeColors.accent,
        'screen': const AdMobDemoScreen(),
      },
      {
        'icon': Icons.palette_rounded,
        'title': '디자인 시스템',
        'subtitle': 'Material Design 3 컴포넌트',
        'description': '• 모든 UI 컴포넌트\n• 테마 커스터마이징\n• 애니메이션 효과',
        'color': VibeColors.primary,
        'screen': const DesignSystemScreen(),
      },
      {
        'icon': Icons.phone_android_rounded,
        'title': '네이티브 기능',
        'subtitle': '디바이스 기능 활용',
        'description': '• 카메라 & 갤러리\n• 푸시 알림\n• 위치 정보',
        'color': VibeColors.secondary,
        'screen': const NativeFeaturesScreen(),
      },
    ];
    
    return demos.map((demo) {
      final index = demos.indexOf(demo);
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: VibeCard(
          style: VibeCardStyle.elevated,
          onTap: () async {
            // Analytics: 데모 카드 클릭 이벤트
            await AnalyticsService.logButtonClick(
              buttonName: 'demo_card_${demo['title']}'.toLowerCase().replaceAll(' ', '_'),
              screen: 'home',
              parameters: {
                'demo_title': demo['title'] as String,
              },
            );
            
            if (context.mounted) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => demo['screen'] as Widget,
                ),
              );
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          (demo['color'] as Color),
                          (demo['color'] as Color).withValues(alpha: 0.7),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      demo['icon'] as IconData,
                      color: VibeColors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          demo['title'] as String,
                          style: VibeTextStyles.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          demo['subtitle'] as String,
                          style: VibeTextStyles.bodySmall.copyWith(
                            color: VibeColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: VibeColors.grey400,
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: VibeColors.grey50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  demo['description'] as String,
                  style: VibeTextStyles.bodySmall.copyWith(
                    color: VibeColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ).animate()
          .fadeIn(delay: (100 * index).ms, duration: 600.ms)
          .slideY(begin: 0.2, end: 0);
    }).toList();
  }
}