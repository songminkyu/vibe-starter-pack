import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/buttons/vibe_button.dart';
import '../../../../shared/widgets/forms/vibe_text_field.dart';
import '../../../../shared/widgets/dialogs/vibe_dialog.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../../shared/services/supabase/supabase_service.dart';
import '../../../../core/utils/logger.dart';

/// 프로필 편집 화면
class ProfileEditScreen extends ConsumerStatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(currentUserProvider);
    if (user != null) {
      // 사용자 메타데이터에서 이름 가져오기
      final metadata = user.userMetadata;
      _nameController.text = metadata?['full_name'] ?? 
                            metadata?['name'] ?? 
                            user.email?.split('@').first ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final user = SupabaseService.client.auth.currentUser;
      if (user == null) throw Exception('사용자 정보를 찾을 수 없습니다');

      // 프로필 업데이트
      await SupabaseService.client.auth.updateUser(
        UserAttributes(
          data: {
            'full_name': _nameController.text.trim(),
            'name': _nameController.text.trim(),
          },
        ),
      );

      if (mounted) {
        // 성공 메시지 표시
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('프로필이 업데이트되었습니다'),
            backgroundColor: VibeColors.success,
          ),
        );
        
        // 이전 화면으로 돌아가기
        Navigator.of(context).pop();
      }
    } catch (e) {
      Logger.error('프로필 업데이트 실패', error: e);
      if (mounted) {
        VibeDialog.showError(
          context: context,
          title: '프로필 업데이트 실패',
          message: '프로필을 업데이트하는 중 오류가 발생했습니다.\n다시 시도해주세요.',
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
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('프로필 편집'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 프로필 이미지 (현재는 아이콘)
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: VibeColors.primaryGradient,
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        size: 60,
                        color: VibeColors.white,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: VibeColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: VibeColors.white,
                            width: 2,
                          ),
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.camera_alt_rounded,
                            size: 18,
                            color: VibeColors.white,
                          ),
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            // TODO: 이미지 선택 기능 구현
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('프로필 이미지 변경 기능은 준비 중입니다'),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // 이름 입력
              VibeTextField(
                controller: _nameController,
                label: '이름',
                hintText: '이름을 입력하세요',
                prefixIcon: Icons.person_outline_rounded,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return '이름을 입력해주세요';
                  }
                  if (value.trim().length < 2) {
                    return '이름은 2자 이상이어야 합니다';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 이메일 (읽기 전용)
              VibeTextField(
                controller: TextEditingController(text: user?.email ?? ''),
                label: '이메일',
                prefixIcon: Icons.email_outlined,
                enabled: false,
              ),
              const SizedBox(height: 8),
              Text(
                '이메일은 변경할 수 없습니다',
                style: VibeTextStyles.bodySmall.copyWith(
                  color: VibeColors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),

              // 저장 버튼
              VibeButton(
                text: '저장',
                onPressed: _updateProfile,
                isLoading: _isLoading,
                fullWidth: true,
              ),
              const SizedBox(height: 16),

              // 취소 버튼
              VibeButton(
                text: '취소',
                style: VibeButtonStyle.text,
                onPressed: () => Navigator.of(context).pop(),
                fullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}