import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/todo_creation_stats.dart';
import '../models/todo_item.dart';
import 'todo_list_codec.dart';

class StorageService {
  static const String _todosKey = 'todos';
  static const String _isDarkModeKey = 'isDarkMode';
  static const String _lastSaveTimeKey = 'lastSaveTime';
  static const String _totalTasksCreatedKey = 'totalTasksCreated';
  static const String _taskCreationStreakKey = 'taskCreationStreak';
  static const String _lastActiveDateKey = 'lastActiveDate';

  static final StorageService _instance = StorageService._internal();

  SharedPreferences? _prefs;

  factory StorageService() => _instance;

  StorageService._internal();

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveTodos(List<TodoItem> todos) async {
    final jsonString = TodoListCodec.encode(todos);
    final nowString = DateTime.now().toIso8601String();

    await Future.wait([
      _preferences.setString(_todosKey, jsonString),
      _preferences.setString(_lastSaveTimeKey, nowString),
    ]);
  }

  Future<List<TodoItem>> loadTodos() async {
    try {
      final jsonString = _preferences.getString(_todosKey);
      if (jsonString == null) return [];

      return TodoListCodec.decode(jsonString);
    } on FormatException catch (error) {
      debugPrint('Error loading todos: $error');
      return [];
    } on TypeError catch (error) {
      debugPrint('Error loading todos: $error');
      return [];
    } on ArgumentError catch (error) {
      debugPrint('Error loading todos: $error');
      return [];
    }
  }

  Future<void> saveThemeMode(bool isDarkMode) async {
    await _preferences.setBool(_isDarkModeKey, isDarkMode);
  }

  bool loadThemeMode() => _preferences.getBool(_isDarkModeKey) ?? false;

  DateTime? getLastSaveDateTime() {
    final timeString = _preferences.getString(_lastSaveTimeKey);
    if (timeString == null) return null;

    return DateTime.tryParse(timeString);
  }

  TodoCreationStats loadCreationStats() {
    final dateString = _preferences.getString(_lastActiveDateKey);

    return TodoCreationStats(
      totalTasksCreated: _preferences.getInt(_totalTasksCreatedKey) ?? 0,
      taskCreationStreak: _preferences.getInt(_taskCreationStreakKey) ?? 0,
      lastActiveDate: dateString == null ? null : DateTime.tryParse(dateString),
    );
  }

  Future<void> saveCreationStats(TodoCreationStats creationStats) async {
    final lastActiveDate = creationStats.lastActiveDate;

    await Future.wait([
      _preferences.setInt(
        _totalTasksCreatedKey,
        creationStats.totalTasksCreated,
      ),
      _preferences.setInt(
        _taskCreationStreakKey,
        creationStats.taskCreationStreak,
      ),
      if (lastActiveDate == null)
        _preferences.remove(_lastActiveDateKey)
      else
        _preferences.setString(
          _lastActiveDateKey,
          lastActiveDate.toIso8601String(),
        ),
    ]);
  }

  Future<void> clearTodos() async {
    await Future.wait([
      _preferences.remove(_todosKey),
      _preferences.remove(_lastSaveTimeKey),
    ]);
  }

  Future<void> clearAll() async {
    await Future.wait([
      _preferences.remove(_todosKey),
      _preferences.remove(_isDarkModeKey),
      _preferences.remove(_lastSaveTimeKey),
      _preferences.remove(_totalTasksCreatedKey),
      _preferences.remove(_taskCreationStreakKey),
      _preferences.remove(_lastActiveDateKey),
    ]);
  }

  SharedPreferences get _preferences {
    final prefs = _prefs;
    if (prefs == null) {
      throw StateError('StorageService.init() must be called before use');
    }
    return prefs;
  }
}
