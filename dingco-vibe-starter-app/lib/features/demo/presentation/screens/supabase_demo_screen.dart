import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/buttons/vibe_button.dart';
import '../../../../shared/widgets/cards/vibe_card.dart';
import '../../../../shared/widgets/forms/vibe_text_field.dart';
import '../../../../shared/providers/todo_controller.dart';
import '../../../../shared/models/todo_model.dart';

/// Supabase 데모 화면
class SupabaseDemoScreen extends ConsumerStatefulWidget {
  const SupabaseDemoScreen({super.key});

  @override
  ConsumerState<SupabaseDemoScreen> createState() => _SupabaseDemoScreenState();
}

class _SupabaseDemoScreenState extends ConsumerState<SupabaseDemoScreen> {
  final _titleController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _addTodo() async {
    if (_titleController.text.trim().isEmpty) return;

    setState(() => _isLoading = true);
    try {
      await ref.read(todoControllerProvider.notifier).addTodo(
        _titleController.text.trim(),
      );
      _titleController.clear();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('할 일 추가 실패: $e'),
            backgroundColor: VibeColors.error,
          ),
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
    final todosAsync = ref.watch(todosStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Supabase 데모'),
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
              gradient: LinearGradient(
                colors: [VibeColors.success, VibeColors.success.withValues(alpha: 0.8)],
              ),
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
                          Icons.cloud_rounded,
                          color: VibeColors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Supabase 백엔드',
                              style: VibeTextStyles.titleMedium.copyWith(
                                color: VibeColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '실시간 데이터베이스 & 스토리지',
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
                    '실시간으로 동기화되는 Todo 리스트로 Supabase의 CRUD 작업과 실시간 기능을 체험해보세요.',
                    style: VibeTextStyles.bodySmall.copyWith(
                      color: VibeColors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Todo 입력 섹션
            Text(
              'Todo 리스트 (실시간 동기화)',
              style: VibeTextStyles.titleLarge.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: VibeColors.warning.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: VibeColors.warning.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: VibeColors.warning,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Database > Tables > todos > Realtime ON 설정 필요',
                      style: VibeTextStyles.bodySmall.copyWith(
                        color: VibeColors.warning,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: VibeTextField(
                    controller: _titleController,
                    hintText: '할 일을 입력하세요',
                    onSubmitted: (_) => _addTodo(),
                  ),
                ),
                const SizedBox(width: 12),
                VibeButton(
                  text: '추가',
                  icon: Icons.add_rounded,
                  onPressed: _addTodo,
                  isLoading: _isLoading,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Todo 리스트
            todosAsync.when(
              data: (todos) {
                if (todos.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      child: Column(
                        children: [
                          Icon(
                            Icons.checklist_rounded,
                            size: 64,
                            color: VibeColors.grey300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            '할 일이 없습니다',
                            style: VibeTextStyles.bodyMedium.copyWith(
                              color: VibeColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Column(
                  children: todos.map((todo) => _buildTodoItem(todo)).toList(),
                );
              },
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (error, stack) => Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Text(
                    '오류: $error',
                    style: VibeTextStyles.bodyMedium.copyWith(
                      color: VibeColors.error,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

          ],
        ),
      ),
    );
  }

  Widget _buildTodoItem(Todo todo) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: VibeCard(
        child: Row(
          children: [
            Checkbox(
              value: todo.isCompleted,
              onChanged: (value) async {
                if (value != null) {
                  await ref
                      .read(todoControllerProvider.notifier)
                      .toggleTodo(todo.id);
                }
              },
              activeColor: VibeColors.primary,
            ),
            Expanded(
              child: Text(
                todo.title,
                style: VibeTextStyles.bodyMedium.copyWith(
                  decoration: todo.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: todo.isCompleted
                      ? VibeColors.textSecondary
                      : VibeColors.textPrimary,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded),
              color: VibeColors.error,
              onPressed: () async {
                await ref
                    .read(todoControllerProvider.notifier)
                    .deleteTodo(todo.id);
              },
            ),
          ],
        ),
      ),
    );
  }

}