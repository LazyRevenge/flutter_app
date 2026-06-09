import 'package:flutter/material.dart';

import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/profile_switcher.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Календарь'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: ProfileSwitcher(),
          ),
        ],
      ),
      body: const Center(
        child: Text(
          'Календарь событий и напоминаний',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
