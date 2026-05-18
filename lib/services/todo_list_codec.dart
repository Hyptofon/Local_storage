import 'dart:convert';

import '../models/todo_item.dart';

abstract final class TodoListCodec {
  static String encode(List<TodoItem> todos) {
    final jsonList = todos.map((todo) => todo.toJson()).toList();

    return jsonEncode(jsonList);
  }

  static List<TodoItem> decode(String source) {
    final decoded = jsonDecode(source);
    if (decoded is! List<dynamic>) {
      throw const FormatException('Todos payload must be a JSON list');
    }

    return decoded.map(_decodeItem).toList();
  }

  static TodoItem _decodeItem(Object? value) {
    if (value is! Map) {
      throw const FormatException('Todo payload must be a JSON object');
    }

    return TodoItem.fromJson(Map<String, dynamic>.from(value));
  }
}
