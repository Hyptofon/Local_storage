class TodoCreationStats {
  final int totalTasksCreated;
  final int taskCreationStreak;
  final DateTime? lastActiveDate;

  const TodoCreationStats({
    required this.totalTasksCreated,
    required this.taskCreationStreak,
    required this.lastActiveDate,
  });

  static const empty = TodoCreationStats(
    totalTasksCreated: 0,
    taskCreationStreak: 0,
    lastActiveDate: null,
  );
}
