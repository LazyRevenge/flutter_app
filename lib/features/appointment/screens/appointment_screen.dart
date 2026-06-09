import 'package:flutter/material.dart';

import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/profile_switcher.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Запись'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: ProfileSwitcher(),
          ),
        ],
      ),
      body: const Center(
        child: Text(
          'Запись к врачу',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
