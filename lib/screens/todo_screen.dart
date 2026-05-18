import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_strings.dart';
import '../models/todo_category.dart';
import '../models/todo_item.dart';
import '../models/todo_operation_result.dart';
import '../providers/theme_provider.dart';
import '../providers/todo_provider.dart';
import '../screens/statistics_screen.dart';
import '../widgets/todo/statistics_button.dart';
import '../widgets/todo/theme_toggle_button.dart';
import '../widgets/todo/todo_content.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  late final TextEditingController _textController;
  TodoCategory _selectedCategory = TodoCategory.personal;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
  }

  Future<void> _addTodo(BuildContext context) async {
    final result = await context.read<TodoProvider>().addTodo(
          title: _textController.text,
          category: _selectedCategory,
        );
    if (!context.mounted) return;

    switch (result) {
      case TodoOperationSuccess():
        _textController.clear();
        _showSnackBar(context, AppStrings.savedSuccessfully);
      case TodoOperationFailure(:final message):
        _showSnackBar(context, message);
    }
  }

  void _selectCategory(TodoCategory category) {
    if (_selectedCategory == category) return;

    setState(() {
      _selectedCategory = category;
    });
  }

  Future<void> _toggleTodo(BuildContext context, TodoItem todo) async {
    final result = await context.read<TodoProvider>().toggleTodo(todo.id);
    if (!context.mounted) return;

    _showResultSnackBar(context, result);
  }

  Future<void> _deleteTodo(BuildContext context, TodoItem todo) async {
    final result = await context.read<TodoProvider>().deleteTodo(todo.id);
    if (!context.mounted) return;

    _showResultSnackBar(context, result);
  }

  Future<void> _clearCompleted(BuildContext context) async {
    final result = await context.read<TodoProvider>().clearCompleted();
    if (!context.mounted) return;

    _showResultSnackBar(context, result);
  }

  void _openStatistics(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const StatisticsScreen(),
      ),
    );
  }

  void _showResultSnackBar(
    BuildContext context,
    TodoOperationResult result,
  ) {
    switch (result) {
      case TodoOperationSuccess():
        _showSnackBar(context, AppStrings.savedSuccessfully);
      case TodoOperationFailure(:final message):
        _showSnackBar(context, message);
    }
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todoProvider = context.watch<TodoProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appTitle),
        actions: [
          StatisticsButton(
            onPressed: () => _openStatistics(context),
          ),
          ThemeToggleButton(
            isDarkMode: themeProvider.isDarkMode,
            onPressed: () => context.read<ThemeProvider>().toggleTheme(),
          ),
        ],
      ),
      body: todoProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : TodoContent(
              textController: _textController,
              todos: todoProvider.todos,
              selectedCategory: _selectedCategory,
              completedCount: todoProvider.completedCount,
              hasLoaded: todoProvider.hasLoaded,
              isSaving: todoProvider.isSaving,
              lastSaveDateTime: todoProvider.lastSaveDateTime,
              onAdd: () => _addTodo(context),
              onCategoryChanged: _selectCategory,
              onToggle: (todo) => _toggleTodo(context, todo),
              onDelete: (todo) => _deleteTodo(context, todo),
              onClearCompleted: todoProvider.hasCompletedTodos
                  ? () => _clearCompleted(context)
                  : null,
            ),
    );
  }
}
