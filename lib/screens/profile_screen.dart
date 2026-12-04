import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../widgets/habit_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    required this.remindersEnabled,
    required this.profilePhoto,
    required this.onPickProfilePhoto,
    required this.onReminderChanged,
    super.key,
  });

  final bool remindersEnabled;
  final Uint8List? profilePhoto;
  final VoidCallback onPickProfilePhoto;
  final ValueChanged<bool> onReminderChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TopBar(),
          const SizedBox(height: 28),
          const PageTitle(
            eyebrow: 'YOUR SPACE',
            title: 'Profile',
            subtitle: 'Make this journey your own.',
          ),
          const SizedBox(height: 22),
          ProfileCard(
            profilePhoto: profilePhoto,
            onPickProfilePhoto: onPickProfilePhoto,
          ),
          const SizedBox(height: 26),
          const SectionHeading(title: 'Preferences'),
          const SizedBox(height: 10),
          SettingsTile(
            icon: Icons.notifications_none_rounded,
            title: 'Daily reminders',
            subtitle: 'A gentle nudge to stay on track',
            trailing: Switch.adaptive(
              value: remindersEnabled,
              activeTrackColor: appGreen,
              onChanged: onReminderChanged,
            ),
          ),
          const SettingsTile(
            icon: Icons.calendar_month_outlined,
            title: 'Your routine',
            subtitle: 'Build a rhythm that works for you',
            trailing: Icon(Icons.chevron_right_rounded, color: appMutedInk),
          ),
          const SettingsTile(
            icon: Icons.favorite_border_rounded,
            title: 'About Little by Little',
            subtitle: 'Progress, not perfection',
            trailing: Icon(Icons.chevron_right_rounded, color: appMutedInk),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Made for the little things that add up.',
              style: TextStyle(color: appMutedInk, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
