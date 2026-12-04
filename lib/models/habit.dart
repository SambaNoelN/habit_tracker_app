import 'package:flutter/material.dart';

enum HabitCategory { health, learning, fitness, mindfulness, personal }

extension HabitCategoryLabel on HabitCategory {
  String get label => switch (this) {
    HabitCategory.health => 'Health',
    HabitCategory.learning => 'Learning',
    HabitCategory.fitness => 'Fitness',
    HabitCategory.mindfulness => 'Mindfulness',
    HabitCategory.personal => 'Personal',
  };
}

class Habit {
  Habit({
    required this.name,
    required this.description,
    required this.category,
    required this.icon,
    required this.color,
    required this.goal,
    required this.streak,
    this.completedToday = false,
  });

  final String name;
  final String description;
  final HabitCategory category;
  final IconData icon;
  final Color color;
  final String goal;
  int streak;
  bool completedToday;
}
