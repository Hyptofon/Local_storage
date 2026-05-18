import '../models/todo_creation_stats.dart';
import '../models/todo_item.dart';
import '../services/storage_service.dart';
import 'todo_repository.dart';

class SharedPreferencesTodoRepository implements TodoRepository {
  final StorageService _storageService;

  const SharedPreferencesTodoRepository({
    required StorageService storageService,
  }) : _storageService = storageService;

  @override
  Future<List<TodoItem>> loadTodos() => _storageService.loadTodos();

  @override
  Future<void> saveTodos(List<TodoItem> todos) {
    return _storageService.saveTodos(todos);
  }

  @override
  DateTime? getLastSaveDateTime() => _storageService.getLastSaveDateTime();

  @override
  TodoCreationStats loadCreationStats() => _storageService.loadCreationStats();

  @override
  Future<void> saveCreationStats(TodoCreationStats creationStats) {
    return _storageService.saveCreationStats(creationStats);
  }

  @override
  Future<void> clearTodos() => _storageService.clearTodos();
}
