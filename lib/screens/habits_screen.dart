import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/habit.dart';
import '../widgets/habit_widgets.dart';

class HabitsScreen extends StatelessWidget {
  const HabitsScreen({
    required this.habits,
    required this.onToggleHabit,
    required this.onAddHabit,
    super.key,
  });

  final List<Habit> habits;
  final ValueChanged<Habit> onToggleHabit;
  final VoidCallback onAddHabit;

  @override
  Widget build(BuildContext context) {
    final completed = habits.where((habit) => habit.completedToday).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TopBar(),
          const SizedBox(height: 28),
          const PageTitle(
            eyebrow: 'YOUR ROUTINE',
            title: 'My habits',
            subtitle: 'Keep showing up. You’re doing great.',
          ),
          const SizedBox(height: 20),
          SummaryStrip(
            icon: Icons.check_circle_outline_rounded,
            text: '$completed of ${habits.length} completed today',
          ),
          const SizedBox(height: 22),
          if (habits.isEmpty)
            EmptyHabitsCard(onAddHabit: onAddHabit)
          else
            ...habits.map(
              (habit) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: HabitTile(
                  habit: habit,
                  onToggle: () => onToggleHabit(habit),
                  showCategory: true,
                ),
              ),
            ),
          OutlinedButton.icon(
            onPressed: onAddHabit,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Create a new habit'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              foregroundColor: appGreen,
              side: const BorderSide(color: Color(0xFFD8E1D9)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
