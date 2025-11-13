import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/buttons/vibe_button.dart';
import '../../../../shared/widgets/inputs/vibe_text_field.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../home/presentation/screens/main_screen.dart';

/// 회원가입 화면
class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _usernameController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _usernameController.dispose();
    _fullNameController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('이용약관에 동의해주세요')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final authService = ref.read(authServiceProvider);
      final success = await authService.signUpWithEmail(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        username: _usernameController.text.trim().isEmpty 
            ? null 
            : _usernameController.text.trim(),
        fullName: _fullNameController.text.trim().isEmpty 
            ? null 
            : _fullNameController.text.trim(),
      );

      if (success && mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainScreen()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('회원가입 실패: ${e.toString()}')),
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
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: VibeColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 타이틀
                Text(
                  '환영합니다! 👋',
                  style: VibeTextStyles.headlineMedium,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 600.ms),
                
                const SizedBox(height: 8),
                
                Text(
                  '바이브코딩과 함께 앱을 만들어보세요',
                  style: VibeTextStyles.bodyLarge.copyWith(
                    color: VibeColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 200.ms),
                
                const SizedBox(height: 48),
                
                // 이메일 입력
                VibeTextField(
                  controller: _emailController,
                  label: '이메일 *',
                  hint: 'your@email.com',
                  keyboardType: TextInputType.emailAddress,
                  validator: VibeValidators.email,
                  prefixIcon: const Icon(Icons.email_outlined, color: VibeColors.grey500),
                ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.2, end: 0),
                
                const SizedBox(height: 16),
                
                // 비밀번호 입력
                VibeTextField(
                  controller: _passwordController,
                  label: '비밀번호 *',
                  hint: '8자 이상, 영문+숫자',
                  obscureText: _obscurePassword,
                  validator: VibeValidators.password,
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
                ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.2, end: 0),
                
                const SizedBox(height: 16),
                
                // 비밀번호 확인
                VibeTextField(
                  controller: _confirmPasswordController,
                  label: '비밀번호 확인 *',
                  hint: '비밀번호를 다시 입력하세요',
                  obscureText: _obscureConfirmPassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '비밀번호 확인을 입력해주세요';
                    }
                    if (value != _passwordController.text) {
                      return '비밀번호가 일치하지 않습니다';
                    }
                    return null;
                  },
                  prefixIcon: const Icon(Icons.lock_outline, color: VibeColors.grey500),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                      color: VibeColors.grey500,
                    ),
                    onPressed: () {
                      setState(() => _obscureConfirmPassword = !_obscureConfirmPassword);
                    },
                  ),
                ).animate().fadeIn(delay: 500.ms).slideX(begin: -0.2, end: 0),
                
                const SizedBox(height: 16),
                
                // 사용자명 입력 (선택)
                VibeTextField(
                  controller: _usernameController,
                  label: '사용자명 (선택)',
                  hint: '@username',
                  prefixIcon: const Icon(Icons.alternate_email, color: VibeColors.grey500),
                ).animate().fadeIn(delay: 600.ms).slideX(begin: -0.2, end: 0),
                
                const SizedBox(height: 16),
                
                // 이름 입력 (선택)
                VibeTextField(
                  controller: _fullNameController,
                  label: '이름 (선택)',
                  hint: '홍길동',
                  prefixIcon: const Icon(Icons.person_outline, color: VibeColors.grey500),
                ).animate().fadeIn(delay: 700.ms).slideX(begin: -0.2, end: 0),
                
                const SizedBox(height: 24),
                
                // 이용약관 동의
                Row(
                  children: [
                    Checkbox(
                      value: _agreedToTerms,
                      onChanged: (value) {
                        setState(() => _agreedToTerms = value ?? false);
                      },
                      activeColor: VibeColors.primary,
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() => _agreedToTerms = !_agreedToTerms);
                        },
                        child: RichText(
                          text: TextSpan(
                            style: VibeTextStyles.bodySmall.copyWith(
                              color: VibeColors.textSecondary,
                            ),
                            children: [
                              const TextSpan(text: '서비스 '),
                              TextSpan(
                                text: '이용약관',
                                style: TextStyle(
                                  color: VibeColors.primary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              const TextSpan(text: ' 및 '),
                              TextSpan(
                                text: '개인정보처리방침',
                                style: TextStyle(
                                  color: VibeColors.primary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              const TextSpan(text: '에 동의합니다'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 800.ms),
                
                const SizedBox(height: 32),
                
                // 회원가입 버튼
                VibeButton(
                  text: '회원가입',
                  onPressed: _isLoading ? null : _signUp,
                  isLoading: _isLoading,
                  fullWidth: true,
                  size: VibeButtonSize.large,
                ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.2, end: 0),
                
                const SizedBox(height: 24),
                
                // 로그인 링크
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '이미 계정이 있으신가요?',
                      style: VibeTextStyles.bodyMedium.copyWith(
                        color: VibeColors.textSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        '로그인',
                        style: VibeTextStyles.bodyMedium.copyWith(
                          color: VibeColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 1000.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}