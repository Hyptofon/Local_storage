import '../models/todo_creation_stats.dart';
import '../models/todo_item.dart';
import '../models/todo_statistics.dart';

class TodoStatisticsService {
  const TodoStatisticsService();

  TodoStatistics buildStatistics({
    required List<TodoItem> todos,
    required TodoCreationStats creationStats,
    DateTime? now,
  }) {
    final currentDate = now ?? DateTime.now();

    return TodoStatistics(
      totalTasksCreated: creationStats.totalTasksCreated,
      completedToday: completedToday(
        todos: todos,
        currentDate: currentDate,
      ),
      currentStreak: currentStreak(
        creationStats: creationStats,
        currentDate: currentDate,
      ),
    );
  }

  int completedToday({
    required List<TodoItem> todos,
    required DateTime currentDate,
  }) {
    return todos.where((todo) {
      final completedAt = todo.completedAt;
      return completedAt != null && _isSameDate(completedAt, currentDate);
    }).length;
  }

  TodoCreationStats ensureTotalAtLeast({
    required TodoCreationStats creationStats,
    required int minimumTotal,
  }) {
    if (creationStats.totalTasksCreated >= minimumTotal) {
      return creationStats;
    }

    return TodoCreationStats(
      totalTasksCreated: minimumTotal,
      taskCreationStreak: creationStats.taskCreationStreak,
      lastActiveDate: creationStats.lastActiveDate,
    );
  }

  TodoCreationStats recordTaskCreated({
    required TodoCreationStats creationStats,
    required DateTime createdAt,
  }) {
    final lastActiveDate = creationStats.lastActiveDate;
    final totalTasksCreated = creationStats.totalTasksCreated + 1;

    if (lastActiveDate != null && _isSameDate(lastActiveDate, createdAt)) {
      return TodoCreationStats(
        totalTasksCreated: totalTasksCreated,
        taskCreationStreak: creationStats.taskCreationStreak == 0
            ? 1
            : creationStats.taskCreationStreak,
        lastActiveDate: createdAt,
      );
    }

    return TodoCreationStats(
      totalTasksCreated: totalTasksCreated,
      taskCreationStreak: _isYesterday(lastActiveDate, createdAt)
          ? creationStats.taskCreationStreak + 1
          : 1,
      lastActiveDate: createdAt,
    );
  }

  int currentStreak({
    required TodoCreationStats creationStats,
    required DateTime currentDate,
  }) {
    final lastActiveDate = creationStats.lastActiveDate;
    if (lastActiveDate == null) return 0;

    if (_isSameDate(lastActiveDate, currentDate) ||
        _isYesterday(lastActiveDate, currentDate)) {
      return creationStats.taskCreationStreak;
    }

    return 0;
  }

  bool _isSameDate(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  bool _isYesterday(DateTime? previous, DateTime current) {
    if (previous == null) return false;

    final previousDate = DateTime(previous.year, previous.month, previous.day);
    final currentDate = DateTime(current.year, current.month, current.day);

    return currentDate.difference(previousDate).inDays == 1;
  }
}
