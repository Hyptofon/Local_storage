import 'package:flutter/material.dart';

import '../../constants/app_dimensions.dart';
import '../../constants/app_strings.dart';
import '../../models/todo_category.dart';
import 'category_picker.dart';

class TodoInputBar extends StatelessWidget {
  final TextEditingController controller;
  final TodoCategory selectedCategory;
  final bool isEnabled;
  final VoidCallback onAdd;
  final ValueChanged<TodoCategory> onCategoryChanged;

  const TodoInputBar({
    super.key,
    required this.controller,
    required this.selectedCategory,
    required this.isEnabled,
    required this.onAdd,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppDimensions.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  enabled: isEnabled,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    hintText: AppStrings.addTaskHint,
                  ),
                  onSubmitted: (_) {
                    if (isEnabled) onAdd();
                  },
                ),
              ),
              const SizedBox(width: AppDimensions.spacing8),
              IconButton.filled(
                tooltip: AppStrings.addTaskTooltip,
                onPressed: isEnabled ? onAdd : null,
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          CategoryPicker(
            selectedCategory: selectedCategory,
            isEnabled: isEnabled,
            onChanged: onCategoryChanged,
          ),
        ],
      ),
    );
  }
}
