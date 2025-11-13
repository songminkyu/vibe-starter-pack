import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo.freezed.dart';
part 'todo.g.dart';

/// 할일 모델
@freezed
class Todo with _$Todo {
  const factory Todo({
    required String id,
    required String userId,
    required String title,
    String? description,
    @Default(false) bool isCompleted,
    DateTime? completedAt,
    DateTime? dueDate,
    @Default('medium') String priority, // low, medium, high
    @Default([]) List<String> tags,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Todo;

  factory Todo.fromJson(Map<String, dynamic> json) => _$TodoFromJson(json);
}