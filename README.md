# 📝 Todo List with Local Storage

Цей проєкт є виконанням лабораторної роботи **LR09: Локальне зберігання даних**. Додаток дозволяє створювати, виконувати та видаляти завдання з автоматичним збереженням у `shared_preferences`. Підтримує перемикання теми (light/dark) з її збереженням між сесіями, категоризацію завдань та перегляд статистики.

🌐 **Live Demo:** [https://local-storage-3ae1a.web.app](https://local-storage-3ae1a.web.app)

---

## 🎯 Виконані завдання

Всі обов'язкові вимоги лабораторної роботи успішно реалізовані:

1. **TodoItem Model:**
   - Клас `TodoItem` містить поля `id`, `title`, `isCompleted`, `createdAt`, `completedAt`, `category`.
   - Реалізовано `factory TodoItem.fromJson(Map<String, dynamic> json)` для десеріалізації з JSON.
   - Реалізовано `Map<String, dynamic> toJson()` для серіалізації в JSON.
   - Реалізовано `TodoItem copyWith(...)` для іммутабельного оновлення полів.
   - Застосовано **Fail Fast Pattern**: вхідні дані валідуються в конструкторі через статичні методи `_validateId()` та `_validateTitle()`.
   - Усі поля моделі — `final`, реалізовано `==` та `hashCode` для коректного порівняння.

2. **StorageService — збереження:**
   - Реалізовано `StorageService` з Singleton Pattern для єдиного екземпляра.
   - Збереження списку завдань: `List<TodoItem>` → `toJson()` → `json.encode()` → `SharedPreferences.setString()`.
   - Збереження часу останнього збереження через `DateTime.toIso8601String()`.
   - Збереження статистики створення завдань (streak, total created, last active date).
   - Використано `Future.wait()` для паралельного запису кількох ключів.

3. **StorageService — завантаження:**
   - Завантаження завдань при старті: `SharedPreferences.getString()` → `json.decode()` → `TodoItem.fromJson()`.
   - Обробка помилок через `try/catch` для `FormatException`, `TypeError` та `ArgumentError`.
   - Серіалізація/десеріалізація винесена в окремий клас `TodoListCodec` з валідацією структури JSON.
   - Якщо дані пошкоджені — повертається порожній список, додаток не крашиться.

4. **Тема (light/dark):**
   - Перемикач теми в `AppBar` через `ThemeToggleButton`.
   - Тема зберігається через `SharedPreferences.setBool()` і відновлюється при наступному запуску.
   - `ThemeProvider` з `ChangeNotifier` забезпечує реактивне перемикання теми для всього додатку.
   - Тема побудована через `ThemeData(useMaterial3: true)` та `ColorScheme.fromSeed()`.
   - Реалізовано оптимістичне оновлення з відкатом: якщо збереження впаде — тема повернеться назад.

5. **UI + авто-збереження:**
   - Додавання, видалення та toggle завдань з **автоматичним збереженням** після кожної операції.
   - Empty State з іконкою та текстом при порожньому списку.
   - Footer з лічильником виконаних завдань та часом останнього збереження.
   - Кнопка «Clear All Completed» з'являється тільки при наявності виконаних завдань.
   - SnackBar-повідомлення про успішне збереження або помилку.
   - `ListView.builder` для ефективного рендерингу динамічного списку.

---

## 🌟 Реалізовані бонусні завдання

Окрім базового функціоналу, реалізовано обидва додаткові завдання:

- [x] **Варіант A: Категорії завдань.** Кожне завдання має категорію (Work, Personal, Shopping). Вибір через `ChoiceChip`. Категорія зберігається в JSON та відображається під назвою завдання.
- [x] **Варіант B: Статистика.** Окремий екран `StatisticsScreen` з картками: загальна кількість створених завдань, виконані сьогодні, streak (послідовні дні з новими завданнями).

---

## 🏗️ Додаткові архітектурні рішення

Реалізовано ряд покращень, що виходять за межі мінімальних вимог:

- **Repository Pattern:** `TodoRepository` та `ThemeRepository` — абстрактні інтерфейси. `SharedPreferencesTodoRepository` та `SharedPreferencesThemeRepository` — конкретні реалізації. Це дозволяє замінити `shared_preferences` на SQLite/Hive без зміни бізнес-логіки.
- **TodoStateManager:** Окремий клас для управління станом з **transactional rollback** — якщо збереження впаде, стан повернеться до попереднього через `TodoStateSnapshot`.
- **Sealed Classes (Dart 3):** `TodoOperationResult` з `TodoOperationSuccess` та `TodoOperationFailure` — типобезпечна обробка результатів через exhaustive `switch`.
- **TodoMutationService:** Чисті функції (pure functions) для мутації списку завдань. Не мутують оригінальний список — повертають новий.
- **TodoListCodec:** Окремий клас для серіалізації/десеріалізації з валідацією структури JSON-масиву.
- **TodoStatisticsService:** Обчислення streak з урахуванням дат, completed today, підтримка мінімального total count.
- **Provider State Management:** `TodoProvider` та `ThemeProvider` з `ChangeNotifier` замість `setState()` для спільного стану між екранами.
- **Widget Decomposition:** Кожен UI-компонент (TodoTile, TodoInputBar, TodoFooter, CategoryPicker тощо) — окремий `StatelessWidget` для кешування та оптимізації rebuild.
- **AppBootstrap:** Ініціалізація залежностей винесена з `main()` в окремий клас (Separation of Concerns).
- **Design Tokens:** Рядки (`AppStrings`), розміри (`AppDimensions`), тема (`AppTheme`) — централізовані в `constants/` та `theme/`.
- **Material Design 3:** Тема додатку через `ColorScheme.fromSeed`, жодних hardcoded кольорів у віджетах.

---

## 📁 Структура проєкту

```text
lib/
├── main.dart
├── app.dart
├── app_bootstrap.dart
├── constants/
│   ├── app_dimensions.dart
│   └── app_strings.dart
├── models/
│   ├── todo_item.dart
│   ├── todo_category.dart
│   ├── todo_creation_stats.dart
│   ├── todo_operation_result.dart
│   ├── todo_state_snapshot.dart
│   └── todo_statistics.dart
├── services/
│   ├── storage_service.dart
│   ├── todo_list_codec.dart
│   ├── todo_mutation_service.dart
│   ├── todo_state_manager.dart
│   └── todo_statistics_service.dart
├── providers/
│   ├── todo_provider.dart
│   └── theme_provider.dart
├── repositories/
│   ├── todo_repository.dart
│   ├── theme_repository.dart
│   ├── shared_preferences_todo_repository.dart
│   └── shared_preferences_theme_repository.dart
├── screens/
│   ├── todo_screen.dart
│   └── statistics_screen.dart
├── theme/
│   └── app_theme.dart
├── utils/
│   └── app_date_formatter.dart
└── widgets/
    ├── todo/
    │   ├── category_picker.dart
    │   ├── empty_todos_state.dart
    │   ├── statistics_button.dart
    │   ├── status_metric.dart
    │   ├── tasks_header.dart
    │   ├── theme_toggle_button.dart
    │   ├── todo_content.dart
    │   ├── todo_footer.dart
    │   ├── todo_input_bar.dart
    │   ├── todo_list.dart
    │   └── todo_tile.dart
    └── statistics/
        └── statistics_card.dart
```

---

## ✅ Перевірка якості

Проєкт успішно проходить основні перевірки:

```bash
dart format --output=none --set-exit-if-changed lib/
```

Результат:

```text
Formatted 38 files (0 changed)
```

```bash
flutter analyze
```

Результат:

```text
No issues found!
```

---

## 🚀 Як запустити

1. Переконайтеся, що встановлений [Flutter](https://flutter.dev/docs/get-started/install) версії **3.24.0+**.
2. Відкрийте папку проєкту в терміналі.
3. Оновіть залежності:
   ```bash
   flutter pub get
   ```
4. Запустіть додаток:
   ```bash
   flutter run
   ```
5. Перевірте якість коду:
   ```bash
   flutter analyze
   ```

---

## 👤 Автор

| Поле | Деталі |
| :--- | :--- |
| **Студент** | Войтюк Назарій |
| **Група** | КН-311 |
| **Лабораторна** | LR09 — Локальне зберігання даних |
| **Технологія** | shared_preferences + Provider |
| **Live Demo** | [local-storage-3ae1a.web.app](https://local-storage-3ae1a.web.app) |
