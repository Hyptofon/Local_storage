import '../constants/app_strings.dart';
import '../models/todo_category.dart';
import '../models/todo_item.dart';

class TodoMutationService {
  const TodoMutationService();

  TodoItem createTodo({
    required String title,
    required TodoCategory category,
    DateTime? createdAt,
  }) {
    final creationTime = createdAt ?? DateTime.now();

    return TodoItem(
      id: creationTime.microsecondsSinceEpoch.toString(),
      title: title,
      isCompleted: false,
      createdAt: creationTime,
      category: category,
    );
  }

  List<TodoItem> toggleTodo({
    required List<TodoItem> todos,
    required String id,
    DateTime? completedAt,
  }) {
    var didUpdate = false;
    final completionTime = completedAt ?? DateTime.now();

    final updatedTodos = todos.map((todo) {
      if (todo.id != id) return todo;

      didUpdate = true;
      final isCompleted = !todo.isCompleted;
      return todo.copyWith(
        isCompleted: isCompleted,
        completedAt: isCompleted ? completionTime : null,
        clearCompletedAt: !isCompleted,
      );
    }).toList();

    if (!didUpdate) {
      throw ArgumentError(AppStrings.taskNotFound);
    }

    return updatedTodos;
  }

  List<TodoItem> deleteTodo({
    required List<TodoItem> todos,
    required String id,
  }) {
    final updatedTodos = todos.where((todo) => todo.id != id).toList();

    if (updatedTodos.length == todos.length) {
      throw ArgumentError(AppStrings.taskNotFound);
    }

    return updatedTodos;
  }

  List<TodoItem> clearCompleted(List<TodoItem> todos) {
    return todos.where((todo) => !todo.isCompleted).toList();
  }
}
