# How the app is put together

This Flutter app is organized around one shared state owner, four screens, a
small habit model, and reusable presentation widgets. The screens display data
and report user actions; the app-level widget updates the data and rebuilds the
screens.

## Startup and app shell

1. `lib/main.dart` calls `runApp` with `HabitTrackerApp`.
2. `lib/app.dart` configures the `MaterialApp`, app-wide theme, and initial
   screen container, `HabitTrackerHome`.
3. `HabitTrackerHome` owns the current habits, selected navigation tab,
   reminder setting, and selected profile-photo bytes. It supplies each screen
   with the data and callbacks it needs.
4. The app shell displays the selected screen in an `IndexedStack`, with a
   bottom `NavigationBar`. The stack keeps screen state alive while switching
   tabs. An add button is shown on the Home and Habits tabs.

## The model

`lib/models/habit.dart` defines:

- `Habit`, the data for one habit: name, description, category, icon, color,
  goal, streak, and whether it is complete today.
- `HabitCategory`, the available categories.
- `HabitCategoryLabel`, which turns a category into display text.

The model does not own persistence or screen behavior. The list of `Habit`
objects is created and held by `HabitTrackerHome` in `lib/app.dart`.

## Screens and the data they receive

| Screen | File | Role |
|---|---|---|
| Home | `lib/screens/home_screen.dart` | Shows today's summary and up to three habits. "See all" asks the app shell to select the Habits tab. |
| Habits | `lib/screens/habits_screen.dart` | Shows all habits, their categories, and today's completion count. |
| Progress | `lib/screens/progress_screen.dart` | Derives today's completion percentage and total streak days from the supplied habits. |
| Profile | `lib/screens/profile_screen.dart` | Shows profile/preferences UI and reports reminder-switch changes. |

These screens are `StatelessWidget`s. They receive values through their
constructors and send actions back through callbacks instead of keeping a
separate copy of app data.

## Shared widgets

`lib/widgets/habit_widgets.dart` contains reusable building blocks used by the
screens:

- `TopBar` and `PageTitle` provide shared headings.
- `HabitTile` displays a habit and invokes its `onToggle` callback when its
  completion button is tapped.
- `DailyProgressCard`, `ProgressCard`, `SummaryStrip`, `StatCard`, and
  `StreakTile` present derived counts and progress.
- `SectionHeading`, `SettingsTile`, `EmptyHabitsCard`, and
  `EmptyProgressCard` provide common layout and empty states.
- `TipCard`, `WeekCard`, and `ProfileCard` provide supporting UI.
- `formatDateLabel()` formats the date shown on Home.

The widgets render the values they receive. For example, `HabitTile` does not
change the habit itself; it calls the callback passed by its screen.

## How changes travel through the app

### Completing a habit

1. A `HabitTile` calls its `onToggle` callback.
2. The screen's callback is `onToggleHabit`, passed down from
   `HabitTrackerHome`.
3. `_toggleHabit` in `lib/app.dart` flips `completedToday` and adjusts the
   streak, then calls `setState`.
4. Flutter rebuilds the app shell and its screens with the updated shared
   habit list. Home, Habits, and Progress therefore show the same update.

### Adding a habit

1. The floating action button or an empty-state/button callback invokes
   `_addHabit` in `lib/app.dart`.
2. `_AddHabitDialog` collects a name and returns it through `Navigator.pop`.
3. `_addHabit` adds a new `Habit` to the shared list in `setState`, then shows
   a confirmation message.
4. The screens rebuild from the updated list.

### Changing the reminder switch

`ProfileScreen` receives `remindersEnabled` and `onReminderChanged`. The switch
calls the callback; `HabitTrackerHome` updates the boolean with `setState` and
passes the new value back to Profile.

The Profile card also receives the selected photo bytes and an
`onPickProfilePhoto` callback. Its button asks `HabitTrackerHome` to open the
device photo picker. When a photo is selected, the app reads it as bytes,
updates `_profilePhoto`, and rebuilds the card to show the image. The photo is
held in memory and is cleared when the app process restarts.

In short, data flows down from `HabitTrackerHome` into screens and widgets;
events flow back up through callbacks:

```text
HabitTrackerHome (shared state and actions)
  ├── HomeScreen ───┐
  ├── HabitsScreen ─┼── HabitTile / progress and layout widgets
  ├── ProgressScreen┘
  └── ProfileScreen ─── SettingsTile / reminder switch

User action -> callback -> HabitTrackerHome.setState -> rebuilt UI
```

## Theme and current scope

`lib/app_theme.dart` holds shared colors; `HabitTrackerApp` applies them in
`ThemeData`.

This is currently an in-memory demo: habits and the reminder setting reset when
the app process restarts. The reminder switch only changes its displayed
setting; it does not schedule notifications. `WeekCard` uses fixed sample
values rather than stored history. These are current implementation limits,
not responsibilities of the screens or model.
