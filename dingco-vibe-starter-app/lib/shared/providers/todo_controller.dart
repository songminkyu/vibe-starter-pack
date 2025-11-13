import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/supabase/supabase_service.dart';
import '../models/todo_model.dart';
import '../../core/utils/logger.dart';
import 'auth_provider.dart';

/// Todos Stream Provider
final todosStreamProvider = StreamProvider<List<Todo>>((ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) {
    Logger.info('User is null, returning empty stream');
    return Stream.value([]);
  }
  
  Logger.info('Setting up todos stream for user: ${user.id}');
  
  return SupabaseService.client
      .from('todos')
      .stream(primaryKey: ['id'])
      .eq('user_id', user.id)
      .order('created_at', ascending: false)
      .map((data) {
        Logger.info('Received ${data.length} todos from stream');
        return data.map((item) => Todo.fromJson(item)).toList();
      });
});

/// Todo Controller Provider
final todoControllerProvider = StateNotifierProvider<TodoController, AsyncValue<void>>((ref) {
  return TodoController();
});

/// Todo Controller
class TodoController extends StateNotifier<AsyncValue<void>> {
  TodoController() : super(const AsyncValue.data(null));

  /// Todo 추가
  Future<void> addTodo(String title) async {
    state = const AsyncValue.loading();
    
    try {
      final user = SupabaseService.client.auth.currentUser;
      if (user == null) throw Exception('로그인이 필요합니다');

      await SupabaseService.client.from('todos').insert({
        'title': title,
        'user_id': user.id,
        'is_completed': false,
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      });
      
      state = const AsyncValue.data(null);
      Logger.info('Todo 추가 완료: $title');
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      Logger.error('Todo 추가 실패', error: e);
      rethrow;
    }
  }

  /// Todo 완료 상태 토글
  Future<void> toggleTodo(String id) async {
    try {
      // 현재 상태 가져오기
      final response = await SupabaseService.client
          .from('todos')
          .select('is_completed')
          .eq('id', id)
          .single();
      
      final currentStatus = response['is_completed'] as bool;
      
      // 상태 업데이트
      await SupabaseService.client
          .from('todos')
          .update({
            'is_completed': !currentStatus,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', id);
          
      Logger.info('Todo 상태 업데이트 완료: $id');
    } catch (e) {
      Logger.error('Todo 상태 업데이트 실패', error: e);
      rethrow;
    }
  }

  /// Todo 삭제
  Future<void> deleteTodo(String id) async {
    try {
      await SupabaseService.client
          .from('todos')
          .delete()
          .eq('id', id);
          
      Logger.info('Todo 삭제 완료: $id');
    } catch (e) {
      Logger.error('Todo 삭제 실패', error: e);
      rethrow;
    }
  }
}