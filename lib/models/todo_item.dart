import 'todo_category.dart';

class TodoItem {
  final String id;
  final String title;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? completedAt;
  final TodoCategory category;

  TodoItem({
    required String id,
    required String title,
    required this.isCompleted,
    required this.createdAt,
    this.completedAt,
    this.category = TodoCategory.personal,
  })  : id = _validateId(id),
        title = _validateTitle(title);

  factory TodoItem.fromJson(Map<String, dynamic> json) {
    return TodoItem(
      id: _readString(json, 'id'),
      title: _readString(json, 'title'),
      isCompleted: (json['isCompleted'] as bool?) ?? false,
      createdAt: DateTime.parse(_readString(json, 'createdAt')),
      completedAt: _readDateTime(json['completedAt']),
      category: TodoCategory.fromJson(json['category'] as String?),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'isCompleted': isCompleted,
        'createdAt': createdAt.toIso8601String(),
        'completedAt': completedAt?.toIso8601String(),
        'category': category.name,
      };

  TodoItem copyWith({
    String? id,
    String? title,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt,
    TodoCategory? category,
    bool clearCompletedAt = false,
  }) {
    return TodoItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      completedAt: clearCompletedAt ? null : completedAt ?? this.completedAt,
      category: category ?? this.category,
    );
  }

  static String _validateId(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Todo id cannot be empty');
    }
    return trimmed;
  }

  static String _validateTitle(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Todo title cannot be empty');
    }
    if (trimmed.length > 120) {
      throw ArgumentError('Todo title must be at most 120 characters');
    }
    return trimmed;
  }

  static String _readString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is! String || value.trim().isEmpty) {
      throw FormatException('Invalid TodoItem.$key');
    }
    return value;
  }

  static DateTime? _readDateTime(Object? value) {
    if (value == null) return null;
    if (value is! String || value.trim().isEmpty) {
      throw const FormatException('Invalid TodoItem.completedAt');
    }

    return DateTime.parse(value);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TodoItem &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          isCompleted == other.isCompleted &&
          createdAt == other.createdAt &&
          completedAt == other.completedAt &&
          category == other.category;

  @override
  int get hashCode {
    return Object.hash(
        id, title, isCompleted, createdAt, completedAt, category);
  }
}
