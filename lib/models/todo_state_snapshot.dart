import 'todo_creation_stats.dart';
import 'todo_item.dart';

class TodoStateSnapshot {
  final List<TodoItem> todos;
  final DateTime? lastSaveDateTime;
  final TodoCreationStats creationStats;

  TodoStateSnapshot({
    required List<TodoItem> todos,
    required this.lastSaveDateTime,
    required this.creationStats,
  }) : todos = List.unmodifiable(todos);
}
