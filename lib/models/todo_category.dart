enum TodoCategory {
  work,
  personal,
  shopping;

  static TodoCategory fromJson(String? value) {
    return switch (value) {
      'work' => TodoCategory.work,
      'shopping' => TodoCategory.shopping,
      _ => TodoCategory.personal,
    };
  }
}

extension TodoCategoryTitle on TodoCategory {
  String get title {
    return switch (this) {
      TodoCategory.work => 'Work',
      TodoCategory.personal => 'Personal',
      TodoCategory.shopping => 'Shopping',
    };
  }
}
