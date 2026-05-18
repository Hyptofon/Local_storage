import 'package:flutter/material.dart';

import '../repositories/theme_repository.dart';

class ThemeProvider extends ChangeNotifier {
  final ThemeRepository _repository;
  bool _isDarkMode;

  ThemeProvider({
    required ThemeRepository repository,
  })  : _repository = repository,
        _isDarkMode = repository.loadThemeMode();

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  Future<void> toggleTheme() async {
    final previousValue = _isDarkMode;

    _isDarkMode = !_isDarkMode;
    notifyListeners();

    try {
      await _repository.saveThemeMode(_isDarkMode);
    } on Object {
      _isDarkMode = previousValue;
      notifyListeners();
    }
  }
}
