abstract interface class ThemeRepository {
  bool loadThemeMode();

  Future<void> saveThemeMode(bool isDarkMode);
}
