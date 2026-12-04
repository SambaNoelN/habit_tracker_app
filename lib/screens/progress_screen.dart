import 'package:flutter/material.dart';

import '../models/habit.dart';
import '../widgets/habit_widgets.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    required this.habits,
    required this.completedToday,
    super.key,
  });

  final List<Habit> habits;
  final int completedToday;

  @override
  Widget build(BuildContext context) {
    final totalStreakDays = habits.fold<int>(
      0,
      (total, habit) => total + habit.streak,
    );
    final percent = habits.isEmpty ? 0.0 : completedToday / habits.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TopBar(),
          const SizedBox(height: 28),
          const PageTitle(
            eyebrow: 'LOOK HOW FAR YOU’VE COME',
            title: 'Your progress',
            subtitle: 'Every little effort counts.',
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  icon: Icons.local_fire_department_rounded,
                  value: '$totalStreakDays',
                  label: 'total streak days',
                  color: const Color(0xFFE89A55),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  icon: Icons.task_alt_rounded,
                  value: '$completedToday/${habits.length}',
                  label: 'done today',
                  color: const Color(0xFF659A70),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ProgressCard(
            completedToday: completedToday,
            total: habits.length,
            percent: percent,
          ),
          const SizedBox(height: 22),
          const SectionHeading(title: 'Habit streaks'),
          const SizedBox(height: 12),
          if (habits.isEmpty)
            const EmptyProgressCard()
          else
            ...habits.map(
              (habit) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: StreakTile(habit: habit),
              ),
            ),
          const SizedBox(height: 16),
          const WeekCard(),
        ],
      ),
    );
  }
}
