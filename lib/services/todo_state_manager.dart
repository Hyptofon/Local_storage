import '../constants/app_strings.dart';
import '../models/todo_category.dart';
import '../models/todo_creation_stats.dart';
import '../models/todo_item.dart';
import '../models/todo_operation_result.dart';
import '../models/todo_state_snapshot.dart';
import '../models/todo_statistics.dart';
import '../repositories/todo_repository.dart';
import 'todo_mutation_service.dart';
import 'todo_statistics_service.dart';

class TodoStateManager {
  final TodoRepository _repository;
  final TodoMutationService _mutationService;
  final TodoStatisticsService _statisticsService;
  final List<TodoItem> _todos = [];

  DateTime? _lastSaveDateTime;
  TodoCreationStats _creationStats;

  TodoStateManager({
    required TodoRepository repository,
    TodoMutationService mutationService = const TodoMutationService(),
    TodoStatisticsService statisticsService = const TodoStatisticsService(),
  })  : _repository = repository,
        _mutationService = mutationService,
        _statisticsService = statisticsService,
        _creationStats = repository.loadCreationStats() {
    _lastSaveDateTime = _repository.getLastSaveDateTime();
  }

  List<TodoItem> get todos => List.unmodifiable(_todos);

  int get totalCount => _todos.length;

  int get completedCount => _todos.where((todo) => todo.isCompleted).length;

  int get completedTodayCount => statistics.completedToday;

  bool get hasCompletedTodos => completedCount > 0;

  DateTime? get lastSaveDateTime => _lastSaveDateTime;

  TodoStatistics get statistics {
    return _statisticsService.buildStatistics(
      todos: _todos,
      creationStats: _creationStats,
    );
  }

  Future<void> loadTodos() async {
    final loadedTodos = await _repository.loadTodos();
    _replaceTodos(loadedTodos);
    _creationStats = _statisticsService.ensureTotalAtLeast(
      creationStats: _creationStats,
      minimumTotal: _todos.length,
    );
    _lastSaveDateTime = _repository.getLastSaveDateTime();
  }

  Future<TodoOperationResult> addTodo({
    required String title,
    required TodoCategory category,
  }) {
    return _mutate(() {
      final todo = _mutationService.createTodo(
        title: title,
        category: category,
      );
      _todos.add(todo);
      _creationStats = _statisticsService.recordTaskCreated(
        creationStats: _creationStats,
        createdAt: todo.createdAt,
      );
    });
  }

  Future<TodoOperationResult> toggleTodo(String id) {
    return _mutate(() {
      _replaceTodos(
        _mutationService.toggleTodo(
          todos: _todos,
          id: id,
        ),
      );
    });
  }

  Future<TodoOperationResult> deleteTodo(String id) {
    return _mutate(() {
      _replaceTodos(
        _mutationService.deleteTodo(
          todos: _todos,
          id: id,
        ),
      );
    });
  }

  Future<TodoOperationResult> clearCompleted() {
    return _mutate(() {
      _replaceTodos(_mutationService.clearCompleted(_todos));
    });
  }

  Future<TodoOperationResult> _mutate(void Function() mutation) async {
    final snapshot = _takeSnapshot();

    try {
      mutation();
      await _persist();
      return const TodoOperationSuccess();
    } on ArgumentError catch (error) {
      _restoreSnapshot(snapshot);
      return TodoOperationFailure(error.message.toString());
    } on Object {
      _restoreSnapshot(snapshot);
      return const TodoOperationFailure(AppStrings.unableToSave);
    }
  }

  TodoStateSnapshot _takeSnapshot() {
    return TodoStateSnapshot(
      todos: _todos,
      lastSaveDateTime: _lastSaveDateTime,
      creationStats: _creationStats,
    );
  }

  void _restoreSnapshot(TodoStateSnapshot snapshot) {
    _replaceTodos(snapshot.todos);
    _lastSaveDateTime = snapshot.lastSaveDateTime;
    _creationStats = snapshot.creationStats;
  }

  Future<void> _persist() async {
    await Future.wait([
      _repository.saveTodos(List.unmodifiable(_todos)),
      _repository.saveCreationStats(_creationStats),
    ]);
    _lastSaveDateTime = _repository.getLastSaveDateTime();
  }

  void _replaceTodos(List<TodoItem> todos) {
    _todos
      ..clear()
      ..addAll(todos);
  }
}
