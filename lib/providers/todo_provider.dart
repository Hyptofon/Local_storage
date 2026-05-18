import 'package:flutter/foundation.dart';

import '../models/todo_category.dart';
import '../models/todo_item.dart';
import '../models/todo_operation_result.dart';
import '../models/todo_statistics.dart';
import '../repositories/todo_repository.dart';
import '../services/todo_mutation_service.dart';
import '../services/todo_state_manager.dart';
import '../services/todo_statistics_service.dart';

class TodoProvider extends ChangeNotifier {
  final TodoStateManager _stateManager;

  bool _isLoading = false;
  bool _isSaving = false;
  bool _hasLoaded = false;

  TodoProvider({
    required TodoRepository repository,
    TodoMutationService mutationService = const TodoMutationService(),
    TodoStatisticsService statisticsService = const TodoStatisticsService(),
  }) : _stateManager = TodoStateManager(
          repository: repository,
          mutationService: mutationService,
          statisticsService: statisticsService,
        );

  List<TodoItem> get todos => _stateManager.todos;

  bool get isLoading => _isLoading;

  bool get isSaving => _isSaving;

  bool get hasLoaded => _hasLoaded;

  int get totalCount => _stateManager.totalCount;

  int get completedCount => _stateManager.completedCount;

  int get completedTodayCount => _stateManager.completedTodayCount;

  bool get hasCompletedTodos => _stateManager.hasCompletedTodos;

  DateTime? get lastSaveDateTime => _stateManager.lastSaveDateTime;

  TodoStatistics get statistics => _stateManager.statistics;

  Future<void> loadTodos() async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      await _stateManager.loadTodos();
    } finally {
      _isLoading = false;
      _hasLoaded = true;
      notifyListeners();
    }
  }

  Future<TodoOperationResult> addTodo({
    required String title,
    required TodoCategory category,
  }) {
    return _runSaving(
      () => _stateManager.addTodo(title: title, category: category),
    );
  }

  Future<TodoOperationResult> toggleTodo(String id) {
    return _runSaving(() => _stateManager.toggleTodo(id));
  }

  Future<TodoOperationResult> deleteTodo(String id) {
    return _runSaving(() => _stateManager.deleteTodo(id));
  }

  Future<TodoOperationResult> clearCompleted() {
    return _runSaving(_stateManager.clearCompleted);
  }

  Future<TodoOperationResult> _runSaving(
    Future<TodoOperationResult> Function() operation,
  ) async {
    _isSaving = true;
    notifyListeners();

    try {
      return await operation();
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}
