import 'package:flutter/material.dart';

import '../../constants/app_strings.dart';

class StatisticsButton extends StatelessWidget {
  final VoidCallback onPressed;

  const StatisticsButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppStrings.statisticsTooltip,
      icon: const Icon(Icons.bar_chart_rounded),
      onPressed: onPressed,
    );
  }
}
