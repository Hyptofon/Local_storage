import 'package:flutter/material.dart';

import '../../constants/app_dimensions.dart';
import '../../constants/app_strings.dart';
import '../../utils/app_date_formatter.dart';
import 'status_metric.dart';

class TodoFooter extends StatelessWidget {
  final int completedCount;
  final int totalCount;
  final bool isSaving;
  final DateTime? lastSaveDateTime;
  final VoidCallback? onClearCompleted;

  const TodoFooter({
    super.key,
    required this.completedCount,
    required this.totalCount,
    required this.isSaving,
    required this.lastSaveDateTime,
    required this.onClearCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final lastSavedText = _lastSavedText;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      child: Padding(
        padding: AppDimensions.footerPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: AppDimensions.spacing16,
              runSpacing: AppDimensions.spacing8,
              alignment: WrapAlignment.spaceBetween,
              children: [
                StatusMetric(
                  icon: Icons.check_circle_outline_rounded,
                  text: AppStrings.completedCount(
                    completedTasks: completedCount,
                    total: totalCount,
                  ),
                ),
                if (lastSavedText != null)
                  StatusMetric(
                    icon:
                        isSaving ? Icons.sync_rounded : Icons.save_alt_rounded,
                    text: lastSavedText,
                  ),
              ],
            ),
            if (onClearCompleted != null) ...[
              const SizedBox(height: AppDimensions.spacing12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: isSaving ? null : onClearCompleted,
                  icon: const Icon(Icons.cleaning_services_rounded),
                  label: const Text(AppStrings.clearCompleted),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String? get _lastSavedText {
    final dateTime = lastSaveDateTime;
    if (dateTime == null) return null;

    return AppStrings.lastSavedAt(AppDateFormatter.formatTime(dateTime));
  }
}
