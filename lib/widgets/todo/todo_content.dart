import 'package:flutter/material.dart';

import '../../constants/app_dimensions.dart';
import '../../models/todo_category.dart';
import '../../models/todo_item.dart';
import 'empty_todos_state.dart';
import 'tasks_header.dart';
import 'todo_footer.dart';
import 'todo_input_bar.dart';
import 'todo_list.dart';

class TodoContent extends StatelessWidget {
  final TextEditingController textController;
  final List<TodoItem> todos;
  final TodoCategory selectedCategory;
  final int completedCount;
  final bool hasLoaded;
  final bool isSaving;
  final DateTime? lastSaveDateTime;
  final VoidCallback onAdd;
  final ValueChanged<TodoCategory> onCategoryChanged;
  final ValueChanged<TodoItem> onToggle;
  final ValueChanged<TodoItem> onDelete;
  final VoidCallback? onClearCompleted;

  const TodoContent({
    super.key,
    required this.textController,
    required this.todos,
    required this.selectedCategory,
    required this.completedCount,
    required this.hasLoaded,
    required this.isSaving,
    required this.lastSaveDateTime,
    required this.onAdd,
    required this.onCategoryChanged,
    required this.onToggle,
    required this.onDelete,
    required this.onClearCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TodoInputBar(
          controller: textController,
          selectedCategory: selectedCategory,
          isEnabled: !isSaving,
          onAdd: onAdd,
          onCategoryChanged: onCategoryChanged,
        ),
        TasksHeader(totalCount: todos.length),
        const SizedBox(height: AppDimensions.spacing8),
        Expanded(
          child: todos.isEmpty
              ? EmptyTodosState(hasLoaded: hasLoaded)
              : TodoList(
                  todos: todos,
                  onToggle: onToggle,
                  onDelete: onDelete,
                ),
        ),
        TodoFooter(
          completedCount: completedCount,
          totalCount: todos.length,
          isSaving: isSaving,
          lastSaveDateTime: lastSaveDateTime,
          onClearCompleted: onClearCompleted,
        ),
      ],
    );
  }
}
