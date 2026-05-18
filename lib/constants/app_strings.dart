abstract final class AppStrings {
  static const appTitle = 'My Todo List';
  static const addTaskHint = 'Add new task...';
  static const tasksLabel = 'Tasks';
  static const noTasksYet = 'No tasks yet!';
  static const addFirstTask = 'Add your first task above';
  static const completed = 'Completed';
  static const lastSaved = 'Last saved';
  static const dataLoaded = 'Data loaded successfully';
  static const savedSuccessfully = 'Saved successfully';
  static const clearCompleted = 'Clear All Completed';
  static const taskNotFound = 'Task not found';
  static const unableToSave = 'Unable to save changes';
  static const addTaskTooltip = 'Add task';
  static const deleteTaskTooltip = 'Delete task';
  static const toggleThemeTooltip = 'Toggle theme';
  static const statistics = 'Statistics';
  static const statisticsTooltip = 'Open statistics';
  static const totalTasksCreated = 'Total created';
  static const totalTasksCreatedSubtitle = 'All tasks added on this device';
  static const completedToday = 'Completed today';
  static const completedTodaySubtitle = 'Tasks marked as done today';
  static const currentStreak = 'Current streak';
  static const currentStreakSubtitle = 'Consecutive days with new tasks';

  static String tasksCount(int count) => '$tasksLabel ($count)';

  static String completedCount({
    required int completedTasks,
    required int total,
  }) =>
      '$completed: $completedTasks/$total';

  static String lastSavedAt(String time) => '$lastSaved: $time';

  static String categoryTooltip(String category) => 'Category: $category';

  static String streakDays(int days) => '$days d';
}
