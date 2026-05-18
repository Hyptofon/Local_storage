import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'constants/app_strings.dart';
import 'providers/theme_provider.dart';
import 'providers/todo_provider.dart';
import 'repositories/theme_repository.dart';
import 'repositories/todo_repository.dart';
import 'screens/todo_screen.dart';
import 'theme/app_theme.dart';

class MyApp extends StatelessWidget {
  final TodoRepository todoRepository;
  final ThemeRepository themeRepository;

  const MyApp({
    super.key,
    required this.todoRepository,
    required this.themeRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<TodoRepository>.value(value: todoRepository),
        Provider<ThemeRepository>.value(value: themeRepository),
        ChangeNotifierProvider<TodoProvider>(
          create: (_) => TodoProvider(repository: todoRepository)..loadTodos(),
        ),
        ChangeNotifierProvider<ThemeProvider>(
          create: (_) => ThemeProvider(repository: themeRepository),
        ),
      ],
      child: const _MaterialApp(),
    );
  }
}

class _MaterialApp extends StatelessWidget {
  const _MaterialApp();

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeProvider.themeMode,
      home: const TodoScreen(),
    );
  }
}
