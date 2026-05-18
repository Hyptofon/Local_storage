import '../services/storage_service.dart';
import 'theme_repository.dart';

class SharedPreferencesThemeRepository implements ThemeRepository {
  final StorageService _storageService;

  const SharedPreferencesThemeRepository({
    required StorageService storageService,
  }) : _storageService = storageService;

  @override
  bool loadThemeMode() => _storageService.loadThemeMode();

  @override
  Future<void> saveThemeMode(bool isDarkMode) {
    return _storageService.saveThemeMode(isDarkMode);
  }
}
