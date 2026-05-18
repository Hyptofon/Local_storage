import 'package:flutter/widgets.dart';

import 'app.dart';
import 'repositories/shared_preferences_theme_repository.dart';
import 'repositories/shared_preferences_todo_repository.dart';
import 'services/storage_service.dart';

class AppBootstrap {
  AppBootstrap._();

  static Future<Widget> build() async {
    WidgetsFlutterBinding.ensureInitialized();

    final storageService = StorageService();
    await storageService.init();

    return MyApp(
      todoRepository: SharedPreferencesTodoRepository(
        storageService: storageService,
      ),
      themeRepository: SharedPreferencesThemeRepository(
        storageService: storageService,
      ),
    );
  }
}
