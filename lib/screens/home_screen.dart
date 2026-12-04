import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/habit.dart';
import '../widgets/habit_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.habits,
    required this.completedToday,
    required this.onToggleHabit,
    required this.onAddHabit,
    required this.onShowHabits,
    super.key,
  });

  final List<Habit> habits;
  final int completedToday;
  final ValueChanged<Habit> onToggleHabit;
  final VoidCallback onAddHabit;
  final VoidCallback onShowHabits;

  @override
  Widget build(BuildContext context) {
    final percent = habits.isEmpty ? 0.0 : completedToday / habits.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TopBar(),
          const SizedBox(height: 28),
          Text(
            formatDateLabel(),
            style: const TextStyle(
              color: appMutedInk,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Atomic steps,\nGiant changes.',
            style: TextStyle(
              color: appInk,
              fontSize: 34,
              height: 1.12,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 22),
          DailyProgressCard(
            completedToday: completedToday,
            total: habits.length,
            percent: percent,
          ),
          const SizedBox(height: 28),
          SectionHeading(
            title: 'Today’s habits',
            action: 'See all',
            onAction: onShowHabits,
          ),
          const SizedBox(height: 12),
          if (habits.isEmpty)
            EmptyHabitsCard(onAddHabit: onAddHabit)
          else
            ...habits
                .take(3)
                .map(
                  (habit) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: HabitTile(
                      habit: habit,
                      onToggle: () => onToggleHabit(habit),
                    ),
                  ),
                ),
          const SizedBox(height: 12),
          const TipCard(),
        ],
      ),
    );
  }
}
