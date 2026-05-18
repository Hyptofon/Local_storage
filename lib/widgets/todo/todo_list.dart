import 'package:flutter/material.dart';

import '../../constants/app_dimensions.dart';
import '../../models/todo_item.dart';
import 'todo_tile.dart';

class TodoList extends StatelessWidget {
  final List<TodoItem> todos;
  final ValueChanged<TodoItem> onToggle;
  final ValueChanged<TodoItem> onDelete;

  const TodoList({
    super.key,
    required this.todos,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacing8),
      itemCount: todos.length,
      itemBuilder: (context, index) {
        final todo = todos[index];

        return TodoTile(
          todo: todo,
          onToggle: () => onToggle(todo),
          onDelete: () => onDelete(todo),
        );
      },
    );
  }
}
