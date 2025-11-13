import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/buttons/vibe_button.dart';
import '../../../../shared/widgets/inputs/vibe_text_field.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../../shared/services/analytics/analytics_service.dart';
import '../../../home/presentation/screens/main_screen.dart';
import 'signup_screen.dart';

/// 로그인 화면
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loginWithEmail() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final authService = ref.read(authServiceProvider);
      final success = await authService.signInWithEmail(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (success && mounted) {
        // Analytics: 로그인 성공 이벤트
        await AnalyticsService.logLogin(method: 'email');
        
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainScreen()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('로그인 실패: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _loginWithGoogle() async {
    setState(() => _isLoading = true);

    try {
      final authService = ref.read(authServiceProvider);
      final success = await authService.signInWithGoogle();

      if (success) {
        // Analytics: Google 로그인 시도 이벤트
        await AnalyticsService.logButtonClick(
          buttonName: 'google_login',
          screen: 'login',
        );
        
        // OAuth 로그인은 외부 브라우저로 이동하므로
        // 여기서는 로딩 상태만 유지합니다.
        // 실제 로그인 성공은 앱으로 돌아올 때 처리됩니다.
        return;
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('구글 로그인을 시작할 수 없습니다')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('구글 로그인 실패: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _loginWithKakao() async {
    setState(() => _isLoading = true);

    try {
      final authService = ref.read(authServiceProvider);
      final success = await authService.signInWithKakao();

      if (success) {
        // OAuth 로그인은 외부 브라우저로 이동하므로
        // 여기서는 로딩 상태만 유지합니다.
        // 실제 로그인 성공은 앱으로 돌아올 때 처리됩니다.
        return;
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('카카오 로그인을 시작할 수 없습니다')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('카카오 로그인 실패: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _loginWithApple() async {
    setState(() => _isLoading = true);

    try {
      final authService = ref.read(authServiceProvider);
      final success = await authService.signInWithApple();

      if (success) {
        // OAuth 로그인은 외부 브라우저로 이동하므로
        // 여기서는 로딩 상태만 유지합니다.
        // 실제 로그인 성공은 앱으로 돌아올 때 처리됩니다.
        return;
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('애플 로그인을 시작할 수 없습니다')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('애플 로그인 실패: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VibeColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 48),
                
                // 로고
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: VibeColors.primaryGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.rocket_launch_rounded,
                    size: 40,
                    color: VibeColors.white,
                  ),
                ).animate().fadeIn(duration: 600.ms).scale(),
                
                const SizedBox(height: 24),
                
                // 타이틀
                Text(
                  '다시 만나서 반가워요!',
                  style: VibeTextStyles.headlineMedium,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 200.ms),
                
                const SizedBox(height: 8),
                
                Text(
                  '계속해서 멋진 앱을 만들어보세요',
                  style: VibeTextStyles.bodyLarge.copyWith(
                    color: VibeColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 300.ms),
                
                const SizedBox(height: 48),
                
                // 이메일 입력
                VibeTextField(
                  controller: _emailController,
                  label: '이메일',
                  hint: 'your@email.com',
                  keyboardType: TextInputType.emailAddress,
                  validator: VibeValidators.email,
                  prefixIcon: const Icon(Icons.email_outlined, color: VibeColors.grey500),
                ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.2, end: 0),
                
                const SizedBox(height: 16),
                
                // 비밀번호 입력
                VibeTextField(
                  controller: _passwordController,
                  label: '비밀번호',
                  hint: '비밀번호를 입력하세요',
                  obscureText: _obscurePassword,
                  validator: VibeValidators.required('비밀번호'),
                  prefixIcon: const Icon(Icons.lock_outline, color: VibeColors.grey500),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      color: VibeColors.grey500,
                    ),
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                  ),
                ).animate().fadeIn(delay: 500.ms).slideX(begin: -0.2, end: 0),
                
                const SizedBox(height: 24),
                
                // 로그인 버튼
                VibeButton(
                  text: '로그인',
                  onPressed: _isLoading ? null : _loginWithEmail,
                  isLoading: _isLoading,
                  fullWidth: true,
                  size: VibeButtonSize.large,
                ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2, end: 0),
                
                const SizedBox(height: 16),
                
                // 비밀번호 찾기
                TextButton(
                  onPressed: () {
                    // TODO: 비밀번호 찾기 화면으로 이동
                  },
                  child: Text(
                    '비밀번호를 잊으셨나요?',
                    style: VibeTextStyles.bodyMedium.copyWith(
                      color: VibeColors.primary,
                    ),
                  ),
                ).animate().fadeIn(delay: 700.ms),
                
                const SizedBox(height: 32),
                
                // 구분선
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        '또는',
                        style: VibeTextStyles.bodySmall.copyWith(
                          color: VibeColors.textTertiary,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ).animate().fadeIn(delay: 800.ms),
                
                const SizedBox(height: 24),
                
                // 소셜 로그인 버튼들
                _SocialLoginButton(
                  onPressed: _isLoading ? null : _loginWithGoogle,
                  icon: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Text(
                        'G',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4285F4),
                        ),
                      ),
                    ),
                  ),
                  text: 'Google로 계속하기',
                  backgroundColor: VibeColors.white,
                  textColor: VibeColors.textPrimary,
                ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.2, end: 0),
                
                const SizedBox(height: 12),
                
                _SocialLoginButton(
                  onPressed: _isLoading ? null : _loginWithKakao,
                  icon: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF3C1E1E),
                    ),
                    child: Icon(
                      Icons.chat_bubble_rounded,
                      size: 16,
                      color: Color(0xFFFEE500),
                    ),
                  ),
                  text: '카카오로 계속하기',
                  backgroundColor: const Color(0xFFFEE500),
                  textColor: VibeColors.black,
                ).animate().fadeIn(delay: 1000.ms).slideY(begin: 0.2, end: 0),
                
                if (Theme.of(context).platform == TargetPlatform.iOS) ...[
                  const SizedBox(height: 12),
                  _SocialLoginButton(
                    onPressed: _isLoading ? null : _loginWithApple,
                    icon: Icon(
                      Icons.apple,
                      size: 24,
                      color: VibeColors.white,
                    ),
                    text: 'Apple로 계속하기',
                    backgroundColor: VibeColors.black,
                    textColor: VibeColors.white,
                  ).animate().fadeIn(delay: 1100.ms).slideY(begin: 0.2, end: 0),
                ],
                
                const SizedBox(height: 24),
                
                // 개발용 테스트 버튼
                TextButton(
                  onPressed: () {
                    // 바로 홈 화면으로 이동 (개발용)
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const MainScreen()),
                    );
                  },
                  child: Text(
                    '개발용: 홈 화면으로 바로 이동',
                    style: VibeTextStyles.bodySmall.copyWith(
                      color: VibeColors.grey500,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ).animate().fadeIn(delay: 1150.ms),
                
                const SizedBox(height: 16),
                
                // 회원가입 링크
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '아직 계정이 없으신가요?',
                      style: VibeTextStyles.bodyMedium.copyWith(
                        color: VibeColors.textSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const SignupScreen()),
                        );
                      },
                      child: Text(
                        '회원가입',
                        style: VibeTextStyles.bodyMedium.copyWith(
                          color: VibeColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 1200.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 소셜 로그인 버튼
class _SocialLoginButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget? icon;
  final String text;
  final Color backgroundColor;
  final Color textColor;

  const _SocialLoginButton({
    required this.onPressed,
    this.icon,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            border: Border.all(color: VibeColors.grey200),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                icon!,
                const SizedBox(width: 12),
              ],
              Text(
                text,
                style: VibeTextStyles.buttonMedium.copyWith(
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}