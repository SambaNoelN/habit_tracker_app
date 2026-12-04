import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import 'app_theme.dart';
import 'models/habit.dart';
import 'screens/habits_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/progress_screen.dart';

class HabitTrackerApp extends StatelessWidget {
  const HabitTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Little by Little',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: appPageBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: appGreen,
          primary: appGreen,
          surface: appPageBackground,
        ),
        fontFamily: 'Roboto',
      ),
      home: const HabitTrackerHome(),
    );
  }
}

class HabitTrackerHome extends StatefulWidget {
  const HabitTrackerHome({super.key});

  @override
  State<HabitTrackerHome> createState() => _HabitTrackerHomeState();
}

class _HabitTrackerHomeState extends State<HabitTrackerHome> {
  final List<Habit> _habits = [
    Habit(
      name: 'Drink water',
      description: 'Stay hydrated throughout the day.',
      category: HabitCategory.health,
      icon: Icons.water_drop_rounded,
      color: const Color(0xFF6E9BCB),
      goal: '10 glasses',
      streak: 7,
      completedToday: true,
    ),
    Habit(
      name: 'Read a book',
      description: 'Make a little time for reading.',
      category: HabitCategory.learning,
      icon: Icons.menu_book_rounded,
      color: const Color(0xFFBA8353),
      goal: '20 minutes',
      streak: 4,
    ),
    Habit(
      name: 'Morning stretch',
      description: 'Wake up your body with a gentle stretch.',
      category: HabitCategory.fitness,
      icon: Icons.self_improvement_rounded,
      color: const Color(0xFF8A78B4),
      goal: '10 minutes',
      streak: 2,
    ),
    Habit(
      name: 'Take a walk',
      description: 'Get outside and enjoy some fresh air.',
      category: HabitCategory.fitness,
      icon: Icons.directions_walk_rounded,
      color: const Color(0xFF6C9B72),
      goal: '15 minutes',
      streak: 5,
      completedToday: true,
    ),
    Habit(
      name: 'Meditate',
      description: 'Find your inner peace and clarity.',
      category: HabitCategory.mindfulness,
      icon: Icons.self_improvement_rounded,
      color: const Color(0xFF8A78B4),
      goal: '10 minutes',
      streak: 2,
    ),
  ];

  int _selectedTab = 0;
  bool _remindersEnabled = true;
  Uint8List? _profilePhoto;
  final ImagePicker _imagePicker = ImagePicker();

  int get _completedToday =>
      _habits.where((habit) => habit.completedToday).length;

  void _selectTab(int index) {
    setState(() => _selectedTab = index);
  }

  void _toggleHabit(Habit habit) {
    setState(() {
      habit.completedToday = !habit.completedToday;
      if (habit.completedToday) {
        habit.streak++;
      } else if (habit.streak > 0) {
        habit.streak--;
      }
    });
  }

  Future<void> _addHabit() async {
    final name = await showDialog<String>(
      context: context,
      builder: (context) => const _AddHabitDialog(),
    );

    if (!mounted || name == null || name.isEmpty) return;

    setState(() {
      _habits.add(
        Habit(
          name: name,
          description: 'A new habit, one day at a time.',
          category: HabitCategory.personal,
          icon: Icons.spa_rounded,
          color: const Color(0xFF70A18A),
          goal: 'Every day',
          streak: 0,
        ),
      );
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('“$name” added to your habits')));
  }

  Future<void> _pickProfilePhoto() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        imageQuality: 85,
      );
      if (!mounted || image == null) return;

      final photoBytes = await image.readAsBytes();
      if (!mounted) return;

      setState(() => _profilePhoto = photoBytes);
    } on PlatformException catch (error) {
      if (!mounted) return;
      _showPhotoPickerError(
        error.message ?? 'Please try selecting a photo again.',
      );
    } on Exception {
      if (!mounted) return;
      _showPhotoPickerError(
        'Could not load that photo. Please try selecting another one.',
      );
    }
  }

  void _showPhotoPickerError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        habits: _habits,
        completedToday: _completedToday,
        onToggleHabit: _toggleHabit,
        onAddHabit: _addHabit,
        onShowHabits: () => _selectTab(1),
      ),
      HabitsScreen(
        habits: _habits,
        onToggleHabit: _toggleHabit,
        onAddHabit: _addHabit,
      ),
      ProgressScreen(habits: _habits, completedToday: _completedToday),
      ProfileScreen(
        remindersEnabled: _remindersEnabled,
        profilePhoto: _profilePhoto,
        onPickProfilePhoto: _pickProfilePhoto,
        onReminderChanged: (value) {
          setState(() => _remindersEnabled = value);
        },
      ),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _selectedTab, children: pages),
      ),
      floatingActionButton: _selectedTab < 2
          ? FloatingActionButton(
              key: const ValueKey('add-habit-button'),
              onPressed: _addHabit,
              backgroundColor: appGreen,
              foregroundColor: Colors.white,
              tooltip: 'Add a habit',
              child: const Icon(Icons.add_rounded),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: _selectTab,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE5EEE6),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.checklist_rounded),
            selectedIcon: Icon(Icons.checklist_rounded),
            label: 'Habits',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_rounded),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _AddHabitDialog extends StatefulWidget {
  const _AddHabitDialog();

  @override
  State<_AddHabitDialog> createState() => _AddHabitDialogState();
}

class _AddHabitDialogState extends State<_AddHabitDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create a habit'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: const InputDecoration(
          labelText: 'Habit name',
          hintText: 'For example, go for a walk',
          border: OutlineInputBorder(),
        ),
        onSubmitted: (value) => Navigator.pop(context, value.trim()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text.trim()),
          child: const Text('Add habit'),
        ),
      ],
    );
  }
}
