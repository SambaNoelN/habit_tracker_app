import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:habit_tracker_app/main.dart';
import 'package:habit_tracker_app/screens/profile_screen.dart';

void main() {
  testWidgets('navigates screens and completes a habit', (tester) async {
    await tester.pumpWidget(const HabitTrackerApp());

    expect(find.text('Atomic steps,\nGiant changes.'), findsOneWidget);

    await tester.tap(find.text('Habits'));
    await tester.pumpAndSettle();
    expect(find.text('My habits'), findsOneWidget);
    expect(find.text('2 of 4 completed today'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('toggle-Read a book')));
    await tester.pumpAndSettle();
    expect(find.text('3 of 4 completed today'), findsOneWidget);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Your progress'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Daily reminders'), findsOneWidget);
  });

  testWidgets('adds a new habit from the button', (tester) async {
    await tester.pumpWidget(const HabitTrackerApp());

    await tester.tap(find.byKey(const ValueKey('add-habit-button')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Practice Dart');
    await tester.tap(find.text('Add habit'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Habits'));
    await tester.pumpAndSettle();
    expect(find.text('Practice Dart'), findsOneWidget);
  });

  testWidgets('profile photo button requests a photo', (tester) async {
    var pickerRequested = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProfileScreen(
            remindersEnabled: true,
            profilePhoto: null,
            onPickProfilePhoto: () => pickerRequested = true,
            onReminderChanged: (_) {},
          ),
        ),
      ),
    );

    await tester.tap(find.text('Add profile photo'));
    expect(pickerRequested, isTrue);
  });
}
