import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';
import '../providers/todo_provider.dart';
import '../widgets/statistics/statistics_card.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final statistics = context.watch<TodoProvider>().statistics;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.statistics),
      ),
      body: ListView(
        padding: AppDimensions.screenPadding,
        children: [
          StatisticsCard(
            icon: Icons.playlist_add_check_rounded,
            title: AppStrings.totalTasksCreated,
            value: statistics.totalTasksCreated.toString(),
            subtitle: AppStrings.totalTasksCreatedSubtitle,
          ),
          const SizedBox(height: AppDimensions.spacing8),
          StatisticsCard(
            icon: Icons.today_rounded,
            title: AppStrings.completedToday,
            value: statistics.completedToday.toString(),
            subtitle: AppStrings.completedTodaySubtitle,
          ),
          const SizedBox(height: AppDimensions.spacing8),
          StatisticsCard(
            icon: Icons.local_fire_department_rounded,
            title: AppStrings.currentStreak,
            value: AppStrings.streakDays(statistics.currentStreak),
            subtitle: AppStrings.currentStreakSubtitle,
          ),
        ],
      ),
    );
  }
}
