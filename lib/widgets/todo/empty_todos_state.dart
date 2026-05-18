import 'package:flutter/material.dart';

import '../../constants/app_dimensions.dart';
import '../../constants/app_strings.dart';
import 'status_metric.dart';

class EmptyTodosState extends StatelessWidget {
  final bool hasLoaded;

  const EmptyTodosState({
    super.key,
    required this.hasLoaded,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: AppDimensions.screenPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.task_alt_rounded,
              size: AppDimensions.emptyStateIconSize,
              color: colorScheme.outline,
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Text(
              AppStrings.noTasksYet,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.spacing8),
            Text(
              AppStrings.addFirstTask,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (hasLoaded) ...[
              const SizedBox(height: AppDimensions.spacing24),
              const StatusMetric(
                icon: Icons.cloud_done_rounded,
                text: AppStrings.dataLoaded,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
