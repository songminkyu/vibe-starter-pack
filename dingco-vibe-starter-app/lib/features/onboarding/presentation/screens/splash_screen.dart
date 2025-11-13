import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/services/supabase/supabase_service.dart';
import '../../../home/presentation/screens/main_screen.dart';
import '../../../auth/presentation/screens/login_screen.dart';

/// 스플래시 스크린
/// 
/// 앱 시작 시 보여지는 화면
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // 앱 초기화 작업
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      // 인증 상태 확인
      final isAuthenticated = SupabaseService.isAuthenticated;
      
      // 인증 상태에 따라 다른 화면으로 이동
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => isAuthenticated 
              ? const MainScreen() 
              : const LoginScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VibeColors.primary,
      body: Container(
        decoration: const BoxDecoration(
          gradient: VibeColors.vibeGradient,
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 로고 아이콘
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: VibeColors.white.withValues(alpha:0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.rocket_launch_rounded,
                    size: 60,
                    color: VibeColors.white,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 600.ms)
                    .scale(delay: 300.ms),
                
                const SizedBox(height: 32),
                
                // 앱 이름
                Text(
                  '바이브코딩',
                  style: VibeTextStyles.displaySmall.copyWith(
                    color: VibeColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                )
                    .animate()
                    .fadeIn(delay: 600.ms, duration: 600.ms)
                    .slideY(begin: 0.3, end: 0),
                
                const SizedBox(height: 16),
                
                // 슬로건
                Text(
                  '4주 만에 앱 출시하기',
                  style: VibeTextStyles.titleMedium.copyWith(
                    color: VibeColors.white.withValues(alpha:0.9),
                  ),
                )
                    .animate()
                    .fadeIn(delay: 900.ms, duration: 600.ms)
                    .slideY(begin: 0.3, end: 0),
                
                const SizedBox(height: 80),
                
                // 로딩 인디케이터
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    VibeColors.white.withValues(alpha:0.8),
                  ),
                  strokeWidth: 3,
                )
                    .animate()
                    .fadeIn(delay: 1200.ms, duration: 600.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}