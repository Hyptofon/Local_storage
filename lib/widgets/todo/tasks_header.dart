import 'package:flutter/material.dart';

import '../../constants/app_dimensions.dart';
import '../../constants/app_strings.dart';

class TasksHeader extends StatelessWidget {
  final int totalCount;

  const TasksHeader({
    super.key,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacing16,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          AppStrings.tasksCount(totalCount),
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
