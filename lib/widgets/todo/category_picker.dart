import 'package:flutter/material.dart';

import '../../constants/app_dimensions.dart';
import '../../constants/app_strings.dart';
import '../../models/todo_category.dart';

class CategoryPicker extends StatelessWidget {
  final TodoCategory selectedCategory;
  final bool isEnabled;
  final ValueChanged<TodoCategory> onChanged;

  const CategoryPicker({
    super.key,
    required this.selectedCategory,
    required this.isEnabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Wrap(
        spacing: AppDimensions.spacing8,
        runSpacing: AppDimensions.spacing8,
        children: TodoCategory.values.map((category) {
          return ChoiceChip(
            label: Text(category.title),
            selected: selectedCategory == category,
            tooltip: AppStrings.categoryTooltip(category.title),
            onSelected: isEnabled ? (_) => onChanged(category) : null,
          );
        }).toList(),
      ),
    );
  }
}
