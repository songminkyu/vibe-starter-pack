import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/supabase/supabase_service.dart';
import '../models/todo.dart';
import 'auth_provider.dart';
import '../../core/utils/logger.dart';
import 'package:uuid/uuid.dart';

/// Todo 목록 Provider
final todosProvider = StreamProvider<List<Todo>>((ref) async* {
  final user = ref.watch(currentUserProvider);
  if (user == null) {
    yield [];
    return;
  }

  // 스트림 생성
  final stream = SupabaseService.client
      .from('todos')
      .stream(primaryKey: ['id'])
      .eq('user_id', user.id)
      .order('created_at', ascending: false);

  // 데이터 스트림 처리
  await for (final data in stream) {
    try {
      yield data.map((json) => Todo.fromJson(json)).toList();
    } catch (e) {
      Logger.error('Todo 목록 처리 실패', error: e);
      yield [];
    }
  }
});

/// Todo 서비스 Provider
final todoServiceProvider = Provider((ref) => TodoService(ref));

/// Todo 서비스
class TodoService {
  final Ref _ref;
  final _uuid = const Uuid();
  
  TodoService(this._ref);

  /// Todo 생성
  Future<Todo> createTodo({
    required String title,
    String? description,
    DateTime? dueDate,
    String priority = 'medium',
    List<String>? tags,
  }) async {
    try {
      final user = _ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('로그인이 필요합니다');
      }

      final todo = Todo(
        id: _uuid.v4(),
        userId: user.id,
        title: title,
        description: description,
        dueDate: dueDate,
        priority: priority,
        tags: tags ?? [],
        createdAt: DateTime.now(),
      );

      final response = await SupabaseService.insert(
        table: 'todos',
        data: todo.toJson(),
      );

      Logger.info('Todo 생성 성공: $title');
      return Todo.fromJson(response);
    } catch (e) {
      Logger.error('Todo 생성 실패', error: e);
      rethrow;
    }
  }

  /// Todo 업데이트
  Future<Todo> updateTodo({
    required String id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? dueDate,
    String? priority,
    List<String>? tags,
  }) async {
    try {
      final updateData = <String, dynamic>{
        if (title != null) 'title': title,
        if (description != null) 'description': description,
        if (isCompleted != null) 'is_completed': isCompleted,
        if (isCompleted == true) 'completed_at': DateTime.now().toIso8601String(),
        if (isCompleted == false) 'completed_at': null,
        if (dueDate != null) 'due_date': dueDate.toIso8601String(),
        if (priority != null) 'priority': priority,
        if (tags != null) 'tags': tags,
        'updated_at': DateTime.now().toIso8601String(),
      };

      final response = await SupabaseService.update(
        table: 'todos',
        id: id,
        data: updateData,
      );

      Logger.info('Todo 업데이트 성공: $id');
      return Todo.fromJson(response);
    } catch (e) {
      Logger.error('Todo 업데이트 실패', error: e);
      rethrow;
    }
  }

  /// Todo 삭제
  Future<void> deleteTodo(String id) async {
    try {
      await SupabaseService.delete(
        table: 'todos',
        id: id,
      );

      Logger.info('Todo 삭제 성공: $id');
    } catch (e) {
      Logger.error('Todo 삭제 실패', error: e);
      rethrow;
    }
  }

  /// Todo 완료 토글
  Future<Todo> toggleTodoComplete(String id, bool currentStatus) async {
    try {
      return await updateTodo(
        id: id,
        isCompleted: !currentStatus,
      );
    } catch (e) {
      Logger.error('Todo 완료 상태 변경 실패', error: e);
      rethrow;
    }
  }

  /// 완료된 Todo 모두 삭제
  Future<void> deleteCompletedTodos() async {
    try {
      final user = _ref.read(currentUserProvider);
      if (user == null) {
        throw Exception('로그인이 필요합니다');
      }

      await SupabaseService.client
          .from('todos')
          .delete()
          .eq('user_id', user.id)
          .eq('is_completed', true);

      Logger.info('완료된 Todo 모두 삭제 성공');
    } catch (e) {
      Logger.error('완료된 Todo 삭제 실패', error: e);
      rethrow;
    }
  }
}