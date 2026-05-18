import '../models/todo_creation_stats.dart';
import '../models/todo_item.dart';

abstract interface class TodoRepository {
  Future<List<TodoItem>> loadTodos();

  Future<void> saveTodos(List<TodoItem> todos);

  DateTime? getLastSaveDateTime();

  TodoCreationStats loadCreationStats();

  Future<void> saveCreationStats(TodoCreationStats creationStats);

  Future<void> clearTodos();
}
